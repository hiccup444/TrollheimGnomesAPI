#pragma once

#include <cstdint>
#include <functional>
#include <optional>
#include <string>
#include <map>
#include <trollheim/quests.hpp>
#include <vector>

namespace RC { struct CStringView; namespace LuaMadeSimple { class Lua; } namespace Unreal { class UObject; } }

namespace trollheim::gameplay {
enum class Phase { awaiting_world, awaiting_controller, awaiting_player, ready };

// Pointers are borrowed for this callback only. Read the new context on every frame.
struct Context {
    RC::Unreal::UObject *world, *controller, *pawn;
    std::map<std::string, RC::Unreal::UObject*> components;
};

struct Inventory { std::int64_t count, weight; bool full; };
struct Position { double x, y, z; };
struct MapPoint { double x, y; };
struct TimeOfDay { double fraction; std::int64_t days_passed; double day_length_seconds; };
struct Player {
    std::string name;
    std::optional<Position> position;
    std::optional<MapPoint> uv;
    std::optional<std::int32_t> id;
    std::optional<bool> is_local;
};
struct PartyMember {
    std::string name;
    std::optional<std::int32_t> id;
    std::optional<bool> is_local;
};
struct PartyDeltas {
    std::vector<PartyMember> joined, left;
};

struct Frame {
    Phase phase;
    bool world_changed, player_changed;
    std::optional<bool> authority;
    std::optional<Inventory> inventory;
    std::vector<Player> players;
    std::optional<bool> alive;
    std::optional<TimeOfDay> time_of_day;
    std::optional<bool> party_changed;
    std::optional<QuestSnapshot> quests;
    std::optional<PartyDeltas> party_deltas;
};

struct Options {
    std::int32_t interval_ms = 500;
    bool inventory = false;
    bool party = false;
    bool map = false;
    std::vector<std::string> components;
    bool alive = false;
    bool time_of_day = false;
    bool party_changes = false;
    bool quests = false;
    bool party_deltas = false;
};

using Sample = std::function<void(const Context&, const Frame&)>;

// One observer per DLL. Context pointers are borrowed for the current game-thread call.
class Observer {
public:
    Observer(std::string mod_id, Options options, Sample sample);
    ~Observer();
    Observer(const Observer&) = delete;
    Observer& operator=(const Observer&) = delete;
    void attach(RC::CStringView name, RC::LuaMadeSimple::Lua& main) const;
    void detach(RC::CStringView name, RC::LuaMadeSimple::Lua& main) const;
    void stop();
private:
    std::string id_;
};
}
