#include <Mod/CppUserModBase.hpp>
#include <DynamicOutput/Output.hpp>
#include <Helpers/String.hpp>
#include <trollheim/observe.hpp>

namespace {
using namespace trollheim::gameplay;
class NativePartyReport final : public RC::CppUserModBase {
    std::optional<bool> previously_alive;
    std::optional<QuestSnapshot> previous_quests;
    void report(const Context& ctx, const Frame& frame);
public:
    Observer observer{"NativePartyReport", Options{.interval_ms=500, .inventory=true, .party=true, .map=true,
        .components={"movement"}, .alive=true, .time_of_day=true, .quests=true, .party_deltas=true},
        [this](const Context& ctx, const Frame& frame) { report(ctx, frame); }};
    NativePartyReport();
};

void NativePartyReport::report(const Context& ctx, const Frame& frame) {
    const bool members_changed = frame.party_changed.value_or(false);
    const bool has_deltas = frame.party_deltas && (!frame.party_deltas->joined.empty() || !frame.party_deltas->left.empty());
    if (!frame.player_changed && previously_alive == frame.alive && !members_changed && !has_deltas && previous_quests == frame.quests) return;
    previously_alive = frame.alive;
    previous_quests = frame.quests;
    std::wstring line = L"[NativePartyReport] ";
    if (frame.phase == Phase::ready) {
        line += L"Player ready, party size " + std::to_wstring(frame.players.size());
        if (frame.alive) line += *frame.alive ? L", alive" : L", dead";
        if (frame.inventory) line += L", inventory weight " + std::to_wstring(frame.inventory->weight);
        if (frame.time_of_day)
            line += L", day " + std::to_wstring(frame.time_of_day->days_passed + 1);
        if (frame.quests) {
            const auto& quest = frame.quests->tracked;
            if (quest) {
                line += L", tracking " + RC::to_wstring(quest->title.value_or(quest->tag));
                if (quest->ready_for_turn_in == true) line += L" (ready to turn in)";
            } else line += L", no tracked quest";
        }
        if (ctx.components.count("movement")) line += L", movement available";
        for (const auto& player : frame.players) {
            if (player.is_local == true && player.id)
                line += L", local player #" + std::to_wstring(*player.id);
        }
        if (!frame.players.empty() && frame.players.front().uv) line += L", map projected";
        if (frame.authority) line += *frame.authority ? L", host" : L", client";
    } else line += L"Waiting for the playable gnome";
    if (members_changed) line += L", roster changed (" + std::to_wstring(frame.players.size()) + L")";
    if (frame.party_deltas) {
        const bool host = frame.authority.value_or(false);
        for (const auto& member : frame.party_deltas->joined) line += (host ? L", joined: " : L", roster added: ") + RC::to_wstring(member.name);
        for (const auto& member : frame.party_deltas->left) line += (host ? L", left: " : L", roster removed: ") + RC::to_wstring(member.name);
    }
    RC::Output::send(std::wstring_view(line + L"\n"));
}

NativePartyReport::NativePartyReport() {
    ModName = STR("NativePartyReport");
    ModAuthors = STR("Sniccup");
    register_on_lua_start([](RC::CppUserModBase* mod, RC::CStringView name, auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
        static_cast<NativePartyReport*>(mod)->observer.attach(name, main);
    });
    register_on_lua_stop([](RC::CppUserModBase* mod, RC::CStringView name, auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
        static_cast<NativePartyReport*>(mod)->observer.detach(name, main);
    });
}
}
extern "C" __declspec(dllexport) RC::CppUserModBase* start_mod() { return new NativePartyReport(); }
extern "C" __declspec(dllexport) void uninstall_mod(RC::CppUserModBase* mod) {
    static_cast<NativePartyReport*>(mod)->observer.stop();
    delete mod;
}
