#include "world_files.hpp"
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <stdexcept>

namespace {
using Lua = RC::LuaMadeSimple::Lua;
template<class Fn>
int run(lua_State* state, Fn fn) {
    Lua lua(state);
    try {
        if (!lua.is_string()) throw std::invalid_argument("Missing save directory");
        const auto root = std::filesystem::u8path(lua.get_string());
        if (!lua.is_string()) throw std::invalid_argument("Missing mod ID");
        const std::string id(lua.get_string());
        fn(lua, root, id);
        return 1;
    } catch (const std::exception& error) {
        lua.set_nil(); lua.set_string(error.what());
        return 2;
    }
}
}

extern "C" __declspec(dllexport) int ReadWorldDataV1(lua_State* state) {
    return run(state, [](Lua& lua, const auto& root, const auto& id) {
        const auto bytes = trollheim::world_files::read(root, id);
        if (bytes) lua.set_string(*bytes); else lua.set_nil();
    });
}
extern "C" __declspec(dllexport) int CommitWorldDataV1(lua_State* state) {
    return run(state, [](Lua& lua, const auto& root, const auto& id) {
        std::optional<std::string> expected;
        if (lua.is_string()) expected = std::string(lua.get_string());
        else if (lua.is_nil()) lua.discard_value();
        else throw std::invalid_argument("Invalid prior world data");
        if (!lua.is_string()) throw std::invalid_argument("Missing world data");
        const std::string bytes(lua.get_string());
        trollheim::world_files::commit(root, id, expected, bytes);
        lua.set_bool(true);
    });
}
