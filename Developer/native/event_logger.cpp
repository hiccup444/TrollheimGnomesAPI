#include <Mod/CppUserModBase.hpp>
#include <DynamicOutput/Output.hpp>
#include <trollheim/events.hpp>
#include <trollheim/hud.hpp>

namespace {
trollheim::hud::Client hud;
void crafted(RC::Unreal::UObject*, RC::Unreal::UObject*) {
    RC::Output::send(STR("[NativeEventLogger] Craft completed\n"));
    std::string reason;
    if (!hud.notify("Event Logger", "A craft has finished.", reason)) {
        RC::Output::send(std::wstring_view(L"[NativeEventLogger] " + std::wstring(reason.begin(), reason.end()) + L"\n"));
    }
}
void changed(RC::Unreal::UObject*, RC::Unreal::UObject*) {
    RC::Output::send(STR("[NativeEventLogger] Local backpack changed\n"));
}
class EventLogger final : public RC::CppUserModBase {
public:
    trollheim::events::Subscriptions events{"NativeEventLogger", {crafted, changed}};
    EventLogger() {
        ModName = STR("NativeEventLogger");
        ModAuthors = STR("Sniccup");
        ModVersion = STR("1.0.0");
        register_on_lua_start([](RC::CppUserModBase* mod, RC::CStringView name, auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
            hud.attach(name, main);
            static_cast<EventLogger*>(mod)->events.attach(name, main);
        });
        register_on_lua_stop([](RC::CppUserModBase* mod, RC::CStringView name, auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
            static_cast<EventLogger*>(mod)->events.detach(name, main);
            hud.detach(name, main);
        });
    }
};
}
extern "C" __declspec(dllexport) RC::CppUserModBase* start_mod() { return new EventLogger(); }
extern "C" __declspec(dllexport) void uninstall_mod(RC::CppUserModBase* mod) {
    static_cast<EventLogger*>(mod)->events.stop();
    delete mod;
}
