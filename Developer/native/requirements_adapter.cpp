#include <Mod/CppUserModBase.hpp>
#include <trollheim/requirements.hpp>
#include "game_thread_lua.hpp"

namespace trollheim::requirements {
using Lua = RC::LuaMadeSimple::Lua;
namespace {
bool runtime(RC::CStringView name) {
    return RC::StringViewType(name.data, name.size) == STR("TrollheimRuntime");
}

void push_paths(const Lua& lua, const std::vector<std::string>& paths) {
    auto table = lua.prepare_new_table();
    std::int64_t index = 0;
    for (const auto& path : paths) {
        lua.set_integer(++index);
        lua.set_string(path);
        table.fuse_pair();
    }
    table.make_local();
}
}

void Client::attach(RC::CStringView name, Lua& main) {
    if (!runtime(name)) return;
    std::lock_guard lock(mutex_);
    main_ = &main;
}

void Client::detach(RC::CStringView name, Lua& main) {
    if (!runtime(name)) return;
    std::lock_guard lock(mutex_);
    if (main_ == &main) main_ = nullptr;
}

bool Client::check(std::string_view minimum, const std::vector<std::string>& functions,
                   const std::vector<std::string>& properties, std::string& error) const {
    try {
        detail::require_game_thread("Runtime compatibility check");
        std::lock_guard lock(mutex_);
        if (!main_) { error = "Install and enable the Trollheim API Runtime"; return false; }
        auto& lua = *main_;
        const detail::LuaStack guard(lua);
        try {
            lua.prepare_function_call("TrollheimCheckRequirementsV1");
        } catch (const std::runtime_error&) {
            error = "Install the Trollheim API Runtime with requirement checks";
            return false;
        }
        lua.set_string(minimum);
        push_paths(lua, functions);
        push_paths(lua, properties);
        lua.call_function(3, 2);
        detail::check_lua_error(lua);
        if (!lua.is_bool(-1) || !lua.get_bool(-1)) {
            error = "Unexpected compatibility result"; return false;
        }
        error.clear();
        return true;
    } catch (const std::exception& e) {
        error = e.what();
    } catch (...) {
        error = "Trollheim API compatibility check unavailable";
    }
    return false;
}
}
