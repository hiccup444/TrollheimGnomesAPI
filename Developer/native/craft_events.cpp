#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <Unreal/Hooks.hpp>
#include <Unreal/UObject.hpp>
#include <Unreal/UObjectArray.hpp>
#include <Helpers/String.hpp>
#include <String/StringType.hpp>
#include <windows.h>
#include <cstdint>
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
    std::shared_ptr<Stream> stream;
    std::uint64_t cursor;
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

int subscribe(Lua& lua, UFunction* function) {
    if (!function) throw std::invalid_argument("Missing notification function");
    // UE4SS can retire the callback after the subscribing Lua state closes.
    HMODULE module{};
    if (!GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_PIN,
            reinterpret_cast<LPCWSTR>(&subscribe), &module)) throw std::runtime_error("Cannot retain gameplay event listener");
    std::lock_guard lock(subscriptions_mutex);
    std::shared_ptr<Stream> stream;
    for (const auto& [id, sub] : subscriptions) {
        if (sub.function == function) { stream = sub.stream; break; }
    }
    const bool first = !stream;
    if (first) stream = std::make_shared<Stream>();
    const auto id = next_id++;
    const auto start = stream->produced();
    subscriptions.emplace(id, Subscription{function, stream, start});
    try {
        if (first) {
            stream->hook = Hook::RegisterProcessEventPreCallback(
                [function, stream](auto&, UObject* context, UFunction* called, void*) {
                    if (called != function || !context || stream->failed()) return;
                    try {
                        const auto index = context->GetInternalIndex();
                        if (index < 0) return;
                        const auto item = FUObjectArray::IndexToObject(index);
                        if (!item || item->GetUObject() != context) return;
                        auto serial = item->GetSerialNumber();
                        if (serial == 0) serial = FUObjectArray::AllocateSerialNumber(index);
                        if (serial == 0 || item->GetSerialNumber() != serial) return;
                        stream->publish({to_string(context->GetPathName()), reinterpret_cast<std::uintptr_t>(context),
                                         index, serial});
                    } catch (...) {
                        // Report capture failure through Lua, outside ProcessEvent.
                        stream->fail_capture();
                    }
                }, {false, true, STR("TrollheimAPI"), STR("CraftCompleted")});
            if (!stream->hook || stream->hook == UINT64_MAX) throw std::runtime_error("Cannot install gameplay event listener");
        }
    } catch (...) {
        subscriptions.erase(id);
        throw;
    }
    ++stream->subscribers;
    lua.set_integer(id);
    lua.set_integer(start);
    return 2;
}
}

extern "C" __declspec(dllexport) int Subscribe(lua_State* state) {
    return call(state, [](Lua& lua) {
        return subscribe(lua, reinterpret_cast<UFunction*>(lua.get_integer()));
    });
}

extern "C" __declspec(dllexport) int NextEvent(lua_State* state) {
    return call(state, [](Lua& lua) {
        const auto id = static_cast<std::uint64_t>(lua.get_integer());
        std::shared_ptr<const trollheim::craft::Event> event;
        {
            std::lock_guard lock(subscriptions_mutex);
            auto it = subscriptions.find(id);
            if (it == subscriptions.end()) return 0;
            event = it->second.stream->next(it->second.cursor);
        }
        if (!event) return 0;
        // UE4SS uses the same object-array check for deferred object callbacks.
        const auto item = FUObjectArray::IndexToObject(event->index);
        if (!item || reinterpret_cast<std::uintptr_t>(item->GetUObject()) != event->identity
            || item->GetSerialNumber() != event->serial) {
            lua.set_bool(false);
            return 1;
        }
        lua.set_string(event->component_path);
        lua.set_integer(event->identity);
        return 2;
    });
}

extern "C" __declspec(dllexport) int Produced(lua_State* state) {
    return call(state, [](Lua& lua) {
        std::lock_guard lock(subscriptions_mutex);
        auto it = subscriptions.find(static_cast<std::uint64_t>(lua.get_integer()));
        if (it == subscriptions.end()) throw std::runtime_error("Unknown crafting subscription");
        lua.set_integer(it->second.stream->produced());
        return 1;
    });
}

extern "C" __declspec(dllexport) int Unsubscribe(lua_State* state) {
    return call(state, [](Lua& lua) {
        auto id = static_cast<std::uint64_t>(lua.get_integer());
        std::shared_ptr<Stream> retired;
        {
            std::lock_guard lock(subscriptions_mutex);
            auto it = subscriptions.find(id);
            if (it == subscriptions.end()) return 0;
            auto stream = it->second.stream;
            subscriptions.erase(it);
            if (--stream->subscribers == 0) retired = std::move(stream);
        }
        if (retired) Hook::UnregisterCallback(retired->hook);
        return 0;
    });
}
