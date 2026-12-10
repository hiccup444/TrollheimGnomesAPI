#include <Mod/CppUserModBase.hpp>
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <trollheim/observe.hpp>
#include <memory>
#include <mutex>
#include <stdexcept>

namespace {
using namespace trollheim::gameplay;
using Lua = RC::LuaMadeSimple::Lua;
std::recursive_mutex gate;
const Observer* owner{};
struct Listener {
    Options options;
    Sample sample;
};
std::shared_ptr<const Listener> listener;
const lua_State* runtime_state{};
std::int64_t sequence{}, active_generation{};

bool runtime(RC::CStringView name) {
    return RC::StringViewType(name.data, name.size) == STR("TrollheimRuntime");
}

bool active(std::int64_t generation) {
    return owner && runtime_state && generation != 0 && active_generation == generation;
}

Phase phase_of(std::string_view s) {
    if (s == "ready") return Phase::ready;
    if (s == "awaiting_player") return Phase::awaiting_player;
    if (s == "awaiting_controller") return Phase::awaiting_controller;
    if (s == "awaiting_world") return Phase::awaiting_world;
    throw std::invalid_argument("Unknown Trollheim player phase");
}

auto object(const Lua& lua) {
    return reinterpret_cast<RC::Unreal::UObject*>(static_cast<std::uintptr_t>(lua.get_integer()));
}
std::optional<double> coordinate(const Lua& lua) {
    if (lua.is_bool()) { (void)lua.get_bool(); return {}; }
    return lua.get_number();
}
std::optional<bool> optional_flag(const Lua& lua) {
    const auto value = lua.get_integer();
    if (value < 0) return {};
    return value != 0;
}
void read_members(const Lua& lua, std::vector<PartyMember>& members, std::int64_t count) {
    members.reserve(static_cast<std::size_t>(count));
    for (std::int64_t i = 0; i < count; ++i) {
        if (!lua.is_string()) throw std::invalid_argument("Missing party member name");
        PartyMember member{std::string(lua.get_string())};
        if (!lua.is_integer()) throw std::invalid_argument("Missing party member ID");
        const auto id = lua.get_integer();
        if (id >= 0) member.id = static_cast<std::int32_t>(id);
        if (!lua.is_integer()) throw std::invalid_argument("Missing party member local flag");
        member.is_local = optional_flag(lua);
        members.push_back(std::move(member));
    }
}
}

namespace trollheim::gameplay {
Observer::Observer(std::string id, Options opts, Sample sample) : id_(std::move(id)) {
    if (id_.empty() || id_.size() > 64 || id_.find_first_of("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz") != 0 ||
        id_.find_first_not_of("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-") != std::string::npos)
        throw std::invalid_argument("Expected installed mod folder ID");
    if (opts.interval_ms <= 0 || !sample) throw std::invalid_argument("Expected positive interval and sample function");
    std::lock_guard lock(gate);
    if (owner) throw std::logic_error("Observer already registered for this DLL");
    for (const auto& key : opts.components) {
        if (key.empty() || key.find_first_not_of("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ") != std::string::npos)
            throw std::invalid_argument("Invalid player component name");
    }
    if (opts.party_deltas) opts.party_changes = true;
    listener = std::make_shared<const Listener>(Listener{std::move(opts), std::move(sample)});
    owner = this;
}
Observer::~Observer() { stop(); }
void Observer::stop() {
    std::lock_guard lock(gate);
    if (owner != this) return;
    owner = nullptr;
    runtime_state = nullptr;
    active_generation = 0;
    listener.reset();
}
void Observer::attach(RC::CStringView name, Lua& main) const {
    if (!runtime(name)) return;
    std::lock_guard lock(gate);
    if (owner != this) return;
    const auto generation = ++sequence;
    active_generation = generation;
    runtime_state = main.get_lua_state();
    try {
        main.execute_string("TrollheimNativeObservers = TrollheimNativeObservers or {}; TrollheimNativeObservers['"
            + id_ + "'] = " + std::to_string(generation)
            + "; if TrollheimRegisterObserverV1 then TrollheimRegisterObserverV1('" + id_
            + "', " + std::to_string(generation) + ") end");
    } catch (...) {
        if (active(generation)) { runtime_state = nullptr; active_generation = 0; }
        throw;
    }
}
void Observer::detach(RC::CStringView name, Lua& main) const {
    if (!runtime(name)) return;
    std::lock_guard lock(gate);
    if (owner == this && runtime_state == main.get_lua_state()) {
        runtime_state = nullptr;
        active_generation = 0;
    }
}
}

extern "C" __declspec(dllexport) int TrollheimObserveOptionsV1(lua_State* state) {
    Lua lua(state);
    std::lock_guard lock(gate);
    if (!lua.is_integer() || !active(lua.get_integer())) { lua.set_bool(false); return 1; }
    const auto current = listener;
    const auto& options = current->options;
    lua.set_integer(options.interval_ms);
    lua.set_bool(options.inventory);
    lua.set_bool(options.party);
    lua.set_bool(options.map);
    std::string names;
    for (const auto& name : options.components) {
        if (!names.empty()) names += ' ';
        names += name;
    }
    lua.set_string(names);
    lua.set_bool(options.alive);
    lua.set_bool(true); // Include session ID and local ownership in roster rows.
    lua.set_bool(options.time_of_day);
    lua.set_bool(options.party_changes);
    lua.set_bool(options.quests);
    if (options.party_deltas) { lua.set_bool(true); return 11; }
    return 10;
}

extern "C" __declspec(dllexport) int TrollheimObserveFrameV1(lua_State* state) {
    Lua lua(state);
    std::lock_guard lock(gate);
    try {
        if (!lua.is_integer()) { lua.set_bool(false); return 1; }
        const auto generation = lua.get_integer();
        if (!active(generation)) { lua.set_bool(false); return 1; }
        // The observer can stop or replace itself during the sample.
        const auto current = listener;
        const auto& options = current->options;
        const auto count = lua.get_stack_size();
        auto base = 11 + static_cast<int>(options.components.size())
            + (options.alive ? 1 : 0) + (options.time_of_day ? 3 : 0) + (options.party_changes ? 1 : 0)
            + (options.quests ? 6 : 0) + (options.party_deltas ? 2 : 0);
        constexpr int player_fields = 8;
        if (count < base) throw std::invalid_argument("Invalid gameplay frame");
        Frame f{};
        f.phase = phase_of(lua.get_string());
        f.world_changed = lua.get_bool();
        f.player_changed = lua.get_bool();
        Context context{object(lua), object(lua), object(lua)};
        const auto authority = lua.get_integer();
        if (authority >= 0) f.authority = authority != 0;
        const bool has_pack = lua.get_bool();
        Inventory pack{lua.get_integer(), lua.get_integer(), lua.get_bool()};
        if (has_pack) f.inventory = pack;
        if (options.alive) {
            const auto alive = lua.get_integer();
            if (alive >= 0) f.alive = alive != 0;
        }
        if (options.time_of_day) {
            TimeOfDay t{lua.get_number(), lua.get_integer(), lua.get_number()};
            if (t.fraction >= 0) f.time_of_day = t;
        }
        if (options.party_changes) {
            const auto changed = lua.get_integer();
            if (changed >= 0) f.party_changed = changed != 0;
        }
        if (options.quests) {
            const bool available = lua.get_bool();
            TrackedQuest tracked{std::string(lua.get_string())};
            std::string title(lua.get_string());
            if (!title.empty()) tracked.title = std::move(title);
            tracked.active = optional_flag(lua);
            tracked.completed = optional_flag(lua);
            tracked.ready_for_turn_in = optional_flag(lua);
            if (available) {
                f.quests.emplace();
                if (!tracked.tag.empty()) f.quests->tracked = std::move(tracked);
            }
        }
        if (options.party_deltas) {
            if (!lua.is_integer(1) || !lua.is_integer(2)) throw std::invalid_argument("Missing party delta counts");
            const auto joined = lua.get_integer(), left = lua.get_integer();
            const auto limit = (count - base) / 3;
            if (joined < -1 || left < 0 || left > limit || joined > limit - left || (joined == -1 && left != 0))
                throw std::invalid_argument("Invalid party delta counts");
            if (joined >= 0) {
                base += static_cast<int>(3 * (joined + left));
                auto& delta = f.party_deltas.emplace();
                read_members(lua, delta.joined, joined);
                read_members(lua, delta.left, left);
            }
        }
        if ((count-base)%player_fields != 0) throw std::invalid_argument("Invalid gameplay frame");
        for (const auto& name : options.components) {
            if (auto* component = object(lua)) context.components.emplace(name, component);
        }
        for (int i=base; i<count; i+=player_fields) {
            Player p{std::string(lua.get_string())};
            const auto x=coordinate(lua), y=coordinate(lua), z=coordinate(lua);
            const auto u=coordinate(lua), v=coordinate(lua);
            const auto id = lua.get_integer(), local_flag = lua.get_integer();
            if (x && y && z) p.position = Position{*x,*y,*z};
            if (u && v) p.uv = MapPoint{*u,*v};
            if (id >= 0) p.id = static_cast<std::int32_t>(id);
            if (local_flag >= 0) p.is_local = local_flag != 0;
            f.players.push_back(std::move(p));
        }
        current->sample(context, f);
        lua.set_bool(active(generation));
        return 1;
    } catch (const std::exception& e) {
        lua.set_nil(); lua.set_string(e.what());
    } catch (...) {
        lua.set_nil(); lua.set_string("Gameplay observer failed");
    }
    return 2;
}
