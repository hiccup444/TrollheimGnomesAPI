#include <Mod/CppUserModBase.hpp>
#include <DynamicOutput/Output.hpp>
#include <Helpers/String.hpp>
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
void quest_changed(const trollheim::gameplay::QuestSnapshot&, const trollheim::gameplay::QuestSnapshot& current) {
    if (!current.tracked) {
        RC::Output::send(STR("[NativeEventLogger] Journal selection cleared\n"));
        return;
    }
    const auto& quest = *current.tracked;
    std::wstring line = L"[NativeEventLogger] Tracking " + RC::to_wstring(quest.title.value_or(quest.tag));
    if (quest.completed == true) line += L" (completed)";
    else if (quest.ready_for_turn_in == true) line += L" (ready to turn in)";
    RC::Output::send(std::wstring_view(line + L"\n"));
}
class EventLogger final : public RC::CppUserModBase {
public:
    trollheim::events::Subscriptions events{"NativeEventLogger", {crafted, changed, quest_changed}};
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
