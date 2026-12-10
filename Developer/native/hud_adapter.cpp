#include <Mod/CppUserModBase.hpp>
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <trollheim/hud.hpp>
#include "game_thread_lua.hpp"

namespace trollheim::hud {
using Lua = RC::LuaMadeSimple::Lua;
namespace {
bool runtime(RC::CStringView name) {
    return RC::StringViewType(name.data, name.size) == STR("TrollheimRuntime");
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

bool Client::notify(std::string_view title, std::string_view message, std::string& error) const {
    try {
        detail::require_game_thread("HUD notification");
        if (title.size() > 4096 || message.size() > 4096 || title.size() + message.size() > 4096) {
            error = "HUD notification exceeds 4096 UTF-8 bytes";
            return false;
        }
        std::lock_guard lock(mutex_);
        if (!main_) { error = "TrollheimRuntime is unavailable"; return false; }
        auto& lua = *main_;
        const detail::LuaStack guard(lua);
        lua.prepare_function_call("TrollheimHudNotifyV1");
        lua.set_string(title);
        lua.set_string(message);
        lua.call_function(2, 2);
        if (lua.is_string(-1)) { error = lua.get_string(-1); return false; }
        lua.discard_value(-1);
        if (lua.is_bool(-1) && lua.get_bool(-1)) { error.clear(); return true; }
        error = "Unexpected HUD notification result";
    } catch (const std::exception& e) {
        error = e.what();
    } catch (...) {
        error = "HUD notification unavailable";
    }
    return false;
}
}
