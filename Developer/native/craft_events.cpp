#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <Unreal/Hooks.hpp>
#include <Unreal/UObject.hpp>
#include <Unreal/CoreUObject/UObject/Class.hpp>
#include <Unreal/CoreUObject/UObject/UnrealType.hpp>
#include <Helpers/String.hpp>
#include <String/StringType.hpp>
#include <windows.h>
#include <cstdint>
#include <cstddef>
#include "craft_queue.hpp"
#include <map>
#include <memory>
#include <mutex>

namespace {
using namespace RC;
using namespace RC::Unreal;
using Lua = LuaMadeSimple::Lua;

using trollheim::craft::Stream;
struct Subscription {
    UFunction* function;
    const FObjectPropertyBase* parameter;
    std::shared_ptr<Stream> stream;
};
std::mutex subscriptions_mutex;
std::map<std::uint64_t, Subscription> subscriptions;
std::uint64_t next_id = 1;

template<class Function>
int call(lua_State* state, Function fn) {
    Lua lua(state);
    try {
        return fn(lua);
    } catch (const std::exception& error) {
        lua.set_nil();
        lua.set_string(error.what());
        return 2;
    }
}

int subscribe(Lua& lua, UFunction* function, const FObjectPropertyBase* parameter) {
    if (!function) throw std::invalid_argument("Missing notification function");
    const int offset = parameter ? parameter->GetOffset_Internal() : 0;
    if (parameter && (offset < 0 || parameter->GetElementSize() != sizeof(void*) ||
        offset > static_cast<int>(function->GetParmsSize()) - static_cast<int>(sizeof(void*)))) {
        throw std::runtime_error("Inventory notification parameter is outside the reflected argument buffer");
    }
    // UE4SS can retire the callback after the subscribing Lua state closes.
    HMODULE module{};
    if (!GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_PIN,
            reinterpret_cast<LPCWSTR>(&subscribe), &module)) throw std::runtime_error("Cannot retain gameplay event listener");
    std::lock_guard lock(subscriptions_mutex);
    std::shared_ptr<Stream> stream;
    for (const auto& [id, sub] : subscriptions) {
        if (sub.function == function && sub.parameter == parameter) { stream = sub.stream; break; }
    }
    const bool first = !stream;
    if (first) stream = std::make_shared<Stream>(parameter != nullptr);
    const auto id = next_id++;
    subscriptions.emplace(id, Subscription{function, parameter, stream});
    try {
        {
            std::lock_guard queue_lock(stream->mutex);
            stream->listeners.try_emplace(id);
        }
        if (first) {
            stream->hook = Hook::RegisterProcessEventPreCallback(
                [function, parameter, offset, stream](auto&, UObject* context, UFunction* called, void* values) {
                    if (called != function) return;
                    auto* subject = context;
                    if (parameter) {
                        if (!values) return;
                        subject = parameter->GetObjectPropertyValue(static_cast<const std::byte*>(values) + offset);
                    }
                    if (subject) stream->publish({to_string(subject->GetPathName()), reinterpret_cast<std::uintptr_t>(subject)});
                }, {false, true, STR("TrollheimAPI"), parameter ? STR("InventoryChanged") : STR("CraftCompleted")});
            if (!stream->hook || stream->hook == UINT64_MAX) throw std::runtime_error("Cannot install gameplay event listener");
        }
    } catch (...) {
        std::lock_guard queue_lock(stream->mutex);
        stream->listeners.erase(id);
        subscriptions.erase(id);
        throw;
    }
    lua.set_integer(id);
    return 1;
}
}

extern "C" __declspec(dllexport) int Subscribe(lua_State* state) {
    return call(state, [](Lua& lua) {
        return subscribe(lua, reinterpret_cast<UFunction*>(lua.get_integer()), nullptr);
    });
}

extern "C" __declspec(dllexport) int SubscribeInventory(lua_State* state) {
    return call(state, [](Lua& lua) {
        auto* function = reinterpret_cast<UFunction*>(lua.get_integer());
        auto* property = reinterpret_cast<const FObjectPropertyBase*>(lua.get_integer());
        if (!property) throw std::invalid_argument("Missing inventory parameter");
        return subscribe(lua, function, property);
    });
}

extern "C" __declspec(dllexport) int NextEvent(lua_State* state) {
    return call(state, [](Lua& lua) {
        std::lock_guard lock(subscriptions_mutex);
        const auto id = static_cast<std::uint64_t>(lua.get_integer());
        auto it = subscriptions.find(id);
        if (it == subscriptions.end()) return 0;
        auto& stream = *it->second.stream;
        std::lock_guard queue_lock(stream.mutex);
        auto& inbox = stream.listeners.at(id);
        if (inbox.overflow) throw std::runtime_error("Gameplay event subscriber exceeded 1024 pending events");
        if (inbox.events.empty()) return 0;
        auto& event = inbox.events.front();
        lua.set_string(event->component_path);
        lua.set_integer(event->identity);
        inbox.discard_front();
        return 2;
    });
}

extern "C" __declspec(dllexport) int Unsubscribe(lua_State* state) {
    return call(state, [](Lua& lua) {
        auto id = static_cast<std::uint64_t>(lua.get_integer());
        std::lock_guard lock(subscriptions_mutex);
        auto it = subscriptions.find(id);
        if (it == subscriptions.end()) return 0;
        auto stream = it->second.stream;
        subscriptions.erase(it);
        bool last;
        {
            std::lock_guard queue_lock(stream->mutex);
            stream->listeners.erase(id);
            last = stream->listeners.empty();
        }
        if (last) Hook::UnregisterCallback(stream->hook);
        return 0;
    });
}
