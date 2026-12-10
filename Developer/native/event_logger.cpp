#include <Mod/CppUserModBase.hpp>
#include <DynamicOutput/Output.hpp>
#include <Helpers/String.hpp>
#include <trollheim/events.hpp>
#include <trollheim/hud.hpp>

namespace {
void changed(RC::Unreal::UObject*, RC::Unreal::UObject*) {
    RC::Output::send(STR("[NativeEventLogger] Local backpack changed\n"));
}
void life_changed(RC::Unreal::UObject*, bool, bool alive) {
    if (alive) RC::Output::send(STR("[NativeEventLogger] Local gnome revived\n"));
    else RC::Output::send(STR("[NativeEventLogger] Local gnome died\n"));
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
    trollheim::hud::Client hud;

    void crafted() {
        RC::Output::send(STR("[NativeEventLogger] Craft completed\n"));
        std::string reason;
        if (!hud.notify("Event Logger", "A craft has finished.", reason)) {
            RC::Output::send(std::wstring_view(L"[NativeEventLogger] " + RC::to_wstring(reason) + L"\n"));
        }
    }
public:
    trollheim::events::Subscriptions events{"NativeEventLogger", {
        [this](auto*, auto*) { crafted(); }, changed, quest_changed, life_changed}};
    EventLogger() {
        ModName = STR("NativeEventLogger");
        ModAuthors = STR("Sniccup");
        ModVersion = STR("1.0.0");
        register_on_lua_start([](RC::CppUserModBase* mod, RC::CStringView name, auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
            auto& self = *static_cast<EventLogger*>(mod);
            self.hud.attach(name, main);
            self.events.attach(name, main);
        });
        register_on_lua_stop([](RC::CppUserModBase* mod, RC::CStringView name, auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
            auto& self = *static_cast<EventLogger*>(mod);
            self.events.detach(name, main);
            self.hud.detach(name, main);
        });
    }
};
}
extern "C" __declspec(dllexport) RC::CppUserModBase* start_mod() { return new EventLogger(); }
extern "C" __declspec(dllexport) void uninstall_mod(RC::CppUserModBase* mod) {
    static_cast<EventLogger*>(mod)->events.stop();
    delete mod;
}
