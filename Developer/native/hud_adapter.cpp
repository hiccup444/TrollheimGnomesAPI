#include <Mod/CppUserModBase.hpp>
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <trollheim/hud.hpp>
#include <thread>

namespace RC::Unreal {
__declspec(dllimport) std::thread::id GetGameThreadId();
}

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
    if (std::this_thread::get_id() != RC::Unreal::GetGameThreadId()) {
        error = "HUD notifications require the game thread";
        return false;
    }
    if (title.size() > 4096 || message.size() > 4096 || title.size() + message.size() > 4096) {
        error = "HUD notification exceeds 4096 UTF-8 bytes";
        return false;
    }
    std::lock_guard lock(mutex_);
    if (!main_) { error = "TrollheimRuntime is unavailable"; return false; }
    auto& lua = *main_;
    struct StackGuard {
        Lua& lua;
        int bottom;
        ~StackGuard() { while (lua.get_stack_size() > bottom) lua.discard_value(-1); }
    } guard{lua, lua.get_stack_size()};
    try {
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
    }
    return false;
}
}
