#include <Mod/CppUserModBase.hpp>
#include <DynamicOutput/Output.hpp>
#include <trollheim/observe.hpp>

namespace {
using namespace trollheim::gameplay;
void report(const Context& ctx, const Frame& frame) {
    static std::optional<bool> previously_alive;
    const bool members_changed = frame.party_changed.value_or(false);
    if (!frame.player_changed && previously_alive == frame.alive && !members_changed) return;
    previously_alive = frame.alive;
    std::wstring line = L"[NativePartyReport] ";
    if (frame.phase == Phase::ready) {
        line += L"Player ready, party size " + std::to_wstring(frame.players.size());
        if (frame.alive) line += *frame.alive ? L", alive" : L", dead";
        if (frame.inventory) line += L", inventory weight " + std::to_wstring(frame.inventory->weight);
        if (frame.time_of_day)
            line += L", day " + std::to_wstring(frame.time_of_day->days_passed + 1);
        if (ctx.components.count("movement")) line += L", movement available";
        for (const auto& player : frame.players) {
            if (player.is_local == true && player.id)
                line += L", local player #" + std::to_wstring(*player.id);
        }
        if (!frame.players.empty() && frame.players.front().uv) line += L", map projected";
        if (frame.authority) line += *frame.authority ? L", host" : L", client";
    } else line += L"Waiting for the playable gnome";
    if (members_changed) line += L", roster changed (" + std::to_wstring(frame.players.size()) + L")";
    RC::Output::send(std::wstring_view(line + L"\n"));
}

class NativePartyReport final : public RC::CppUserModBase {
public:
    Observer observer{"NativePartyReport", Options{500, true, true, true, {"movement"}, true, true, true}, report};
    NativePartyReport() {
        ModName = STR("NativePartyReport");
        ModAuthors = STR("Sniccup");
        register_on_lua_start([](RC::CppUserModBase* mod, RC::CStringView name, auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
            static_cast<NativePartyReport*>(mod)->observer.attach(name, main);
        });
    }
};
}
extern "C" __declspec(dllexport) RC::CppUserModBase* start_mod() { return new NativePartyReport(); }
extern "C" __declspec(dllexport) void uninstall_mod(RC::CppUserModBase* mod) {
    static_cast<NativePartyReport*>(mod)->observer.stop();
    delete mod;
}
