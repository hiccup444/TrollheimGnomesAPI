#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <Unreal/Hooks.hpp>
#include <Unreal/UObject.hpp>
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
}

extern "C" __declspec(dllexport) int Subscribe(lua_State* state) {
    return call(state, [](Lua& lua) {
        auto* completion = reinterpret_cast<UFunction*>(lua.get_integer());
        if (!completion) throw std::invalid_argument("Missing craft completion function");
        // UE4SS can retire the callback after the subscribing Lua state closes.
        HMODULE module{};
        if (!GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_PIN,
                reinterpret_cast<LPCWSTR>(&Subscribe), &module)) throw std::runtime_error("Cannot retain craft listener");
        std::lock_guard lock(subscriptions_mutex);
        std::shared_ptr<Stream> stream;
        for (const auto& [id, sub] : subscriptions) {
            if (sub.function == completion) { stream = sub.stream; break; }
        }
        const bool first = !stream;
        if (first) stream = std::make_shared<Stream>();
        const auto id = next_id++;
        subscriptions.emplace(id, Subscription{completion, stream});
        try {
            {
                std::lock_guard queue_lock(stream->mutex);
                stream->listeners.try_emplace(id);
            }
            if (first) {
                stream->hook = Hook::RegisterProcessEventPreCallback(
                    [completion, stream](auto&, UObject* context, UFunction* function, void*) {
                        if (function == completion && context)
                            stream->publish({to_string(context->GetPathName()), reinterpret_cast<std::uintptr_t>(context)});
                    }, {false, true, STR("TrollheimAPI"), STR("CraftCompletion")});
                if (!stream->hook || stream->hook == UINT64_MAX) throw std::runtime_error("Cannot subscribe to craft completion");
            }
        } catch (...) {
            std::lock_guard queue_lock(stream->mutex);
            stream->listeners.erase(id);
            subscriptions.erase(id);
            throw;
        }
        lua.set_integer(id);
        return 1;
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
        if (inbox.overflow) throw std::runtime_error("Craft subscriber exceeded 1024 pending events");
        if (inbox.events.empty()) return 0;
        auto& event = inbox.events.front();
        lua.set_string(event->component_path);
        lua.set_integer(event->identity);
        inbox.events.pop_front();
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
