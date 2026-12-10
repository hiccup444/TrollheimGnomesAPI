#include <trollheim/settings_start.hpp>
#include <LuaMadeSimple/LuaMadeSimple.hpp>

namespace {
using Lua = RC::LuaMadeSimple::Lua;
constexpr auto register_command = R"lua(
local path = debug.getinfo(require("TrollheimAPI.settings").register, "S").source:gsub("\\", "/")
local mods = assert(path:match("^@(.*/)[^/]+/TrollheimAPI/settings%.lua$"))
local run = assert(package.loadlib(mods .. "NativeTrailMarkers/dlls/main.dll", "TrollheimTrailPresetV1"))
RegisterConsoleCommandHandler("tg.trailpreset", function(_, args, output)
    if #args ~= 1 then output:Log("Usage: tg.trailpreset show|compact|wide"); return true end
    local message, reason = run(args[1])
    output:Log(message or reason)
    return true
end)
)lua";

class NativeTrailMarkers final : public RC::CppUserModBase {
public:
    trollheim::settings::Registration settings{"NativeTrailMarkers"};
    NativeTrailMarkers() {
        ModName = STR("NativeTrailMarkers");
        ModAuthors = STR("Sniccup");
        ModVersion = STR("1.0.0");
        register_on_lua_start([](RC::CppUserModBase* mod, RC::CStringView name, Lua&, Lua& main, Lua&, Lua*) {
            static_cast<NativeTrailMarkers*>(mod)->settings.attach(name, main);
            if (RC::StringViewType(name.data, name.size) == STR("TrollheimModSettings")) main.execute_string(register_command);
        });
        register_on_lua_stop([](RC::CppUserModBase* mod, RC::CStringView name, Lua&, Lua& main, Lua&, Lua*) {
            static_cast<NativeTrailMarkers*>(mod)->settings.detach(name, main);
        });
    }
};
}

extern "C" __declspec(dllexport) RC::CppUserModBase* start_mod() { return new NativeTrailMarkers(); }
extern "C" __declspec(dllexport) void uninstall_mod(RC::CppUserModBase* mod) {
    static_cast<NativeTrailMarkers*>(mod)->settings.stop();
    delete mod;
}
