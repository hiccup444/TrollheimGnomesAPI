#include <trollheim/settings_start.hpp>

namespace {
class NativeTrailMarkers final : public trollheim::settings::SettingsMod {
public:
    NativeTrailMarkers() : SettingsMod("NativeTrailMarkers") {
        ModName = STR("NativeTrailMarkers");
        ModAuthors = STR("Sniccup");
        ModVersion = STR("1.0");
    }
};
}

extern "C" __declspec(dllexport) RC::CppUserModBase* start_mod() {
    return new NativeTrailMarkers();
}
extern "C" __declspec(dllexport) void uninstall_mod(RC::CppUserModBase* mod) {
    trollheim::settings::SettingsMod::uninstall(mod);
}
