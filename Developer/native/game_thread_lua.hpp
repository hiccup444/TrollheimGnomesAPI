#pragma once
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <stdexcept>
#include <string>
#include <thread>

namespace RC::Unreal {
// UE4SS uses this thread identity for Lua's IsInGameThread().
__declspec(dllimport) std::thread::id GetGameThreadId();
}
namespace trollheim::detail {
inline void require_game_thread(const char* service) {
    if (std::this_thread::get_id() != RC::Unreal::GetGameThreadId())
        throw std::runtime_error(std::string(service) + " requires the game thread");
}
struct LuaStack {
    const RC::LuaMadeSimple::Lua& lua;
    const int bottom;
    explicit LuaStack(const RC::LuaMadeSimple::Lua& state) : lua(state), bottom(state.get_stack_size()) {}
    ~LuaStack() { while (lua.get_stack_size() > bottom) lua.discard_value(-1); }
};
// Bridges return a value and an optional error. Keep the value on the stack.
inline void check_lua_error(const RC::LuaMadeSimple::Lua& lua) {
    if (lua.is_string(-1)) throw std::runtime_error(std::string(lua.get_string(-1)));
    if (!lua.is_nil(-1)) throw std::runtime_error("Unexpected Trollheim API error result");
    lua.discard_value(-1);
}
}
