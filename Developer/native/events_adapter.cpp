#include <Mod/CppUserModBase.hpp>
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <trollheim/events.hpp>
#include <cstdint>
#include <memory>
#include <mutex>
#include <stdexcept>

namespace {
using namespace trollheim::events;
using Lua = RC::LuaMadeSimple::Lua;
std::recursive_mutex gate;
const Subscriptions* owner{};
std::shared_ptr<const Callbacks> callbacks;
const Lua* runtime_main{};
std::int64_t sequence{}, active_generation{};

std::optional<bool> quest_flag(const Lua& lua) {
    if (!lua.is_integer()) throw std::invalid_argument("Missing quest status");
    switch (lua.get_integer()) {
        case -1: return {};
        case 0: return false;
        case 1: return true;
        default: throw std::invalid_argument("Invalid quest status");
    }
}

trollheim::gameplay::QuestSnapshot read_quest(const Lua& lua) {
    if (!lua.is_string()) throw std::invalid_argument("Missing quest tag");
    trollheim::gameplay::TrackedQuest quest{std::string(lua.get_string())};
    if (!lua.is_string()) throw std::invalid_argument("Missing quest title");
    std::string title(lua.get_string());
    if (!title.empty()) quest.title = std::move(title);
    quest.active = quest_flag(lua);
    quest.completed = quest_flag(lua);
    quest.ready_for_turn_in = quest_flag(lua);
    if (quest.tag.empty()) return {};
    return {std::move(quest)};
}
}

namespace trollheim::events {
Subscriptions::Subscriptions(std::string id, Callbacks handlers) : id_(std::move(id)) {
    if (id_.empty() || id_.size() > 64 || id_.find_first_of("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz") != 0 ||
        id_.find_first_not_of("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-") != std::string::npos)
        throw std::invalid_argument("Expected installed mod folder ID");
    if (!handlers.crafted && !handlers.inventory_changed && !handlers.tracked_quest_changed && !handlers.life_changed)
        throw std::invalid_argument("Expected an event callback");
    std::lock_guard lock(gate);
    if (owner) throw std::logic_error("Event callbacks already registered for this DLL");
    callbacks = std::make_shared<const Callbacks>(std::move(handlers));
    owner = this;
}
Subscriptions::~Subscriptions() { stop(); }
void Subscriptions::stop() {
    std::lock_guard lock(gate);
    if (owner == this) {
        owner = nullptr;
        runtime_main = nullptr;
        active_generation = 0;
        callbacks.reset();
    }
}
void Subscriptions::attach(RC::CStringView name, Lua& main) const {
    if (RC::StringViewType(name.data, name.size) != STR("TrollheimRuntime")) return;
    std::lock_guard lock(gate);
    if (owner != this) return;
    const auto next = ++sequence;
    runtime_main = &main;
    active_generation = next;
    try {
        main.execute_string("TrollheimNativeEvents = TrollheimNativeEvents or {}; TrollheimNativeEvents['"
            + id_ + "'] = " + std::to_string(next)
            + "; if TrollheimRegisterEventsV1 then TrollheimRegisterEventsV1('" + id_
            + "', " + std::to_string(next) + ") end");
    } catch (...) {
        if (owner == this && active_generation == next) { runtime_main = nullptr; active_generation = 0; }
        throw;
    }
}
void Subscriptions::detach(RC::CStringView name, Lua& main) const {
    if (RC::StringViewType(name.data, name.size) != STR("TrollheimRuntime")) return;
    std::lock_guard lock(gate);
    if (owner == this && runtime_main == &main) {
        runtime_main = nullptr;
        active_generation = 0;
    }
}
}

extern "C" __declspec(dllexport) int TrollheimEventOptionsV1(lua_State* state) {
    Lua lua(state);
    std::lock_guard lock(gate);
    const bool active = owner && lua.is_integer() && lua.get_integer() == active_generation && active_generation != 0;
    lua.set_bool(active && callbacks->crafted);
    lua.set_bool(active && callbacks->inventory_changed);
    lua.set_bool(active && callbacks->tracked_quest_changed);
    lua.set_bool(active && callbacks->life_changed);
    return 4;
}
extern "C" __declspec(dllexport) int TrollheimEventDeliverV1(lua_State* state) {
    Lua lua(state);
    std::lock_guard lock(gate);
    try {
        if (!lua.is_integer()) throw std::invalid_argument("Missing gameplay event owner generation");
        const auto generation = lua.get_integer();
        if (!owner || generation != active_generation || !generation) { lua.set_bool(false); return 1; }
        // A callback can stop these subscriptions and install another set while running.
        const auto handlers = callbacks;
        if (!lua.is_string()) throw std::invalid_argument("Missing gameplay event name");
        const auto kind = lua.get_string();
        if (kind == "trackedQuestChanged") {
            if (!handlers->tracked_quest_changed || lua.get_stack_size() != 10)
                throw std::invalid_argument("Unexpected tracked quest change");
            const auto previous = read_quest(lua);
            const auto current = read_quest(lua);
            handlers->tracked_quest_changed(previous, current);
        } else if (kind == "lifeChanged") {
            if (!handlers->life_changed || lua.get_stack_size() != 3 ||
                !lua.is_integer(1) || !lua.is_bool(2) || !lua.is_bool(3))
                throw std::invalid_argument("Invalid local gnome life change");
            auto* pawn = reinterpret_cast<RC::Unreal::UObject*>(static_cast<std::uintptr_t>(lua.get_integer()));
            const bool was_alive = lua.get_bool(), is_alive = lua.get_bool();
            if (!pawn || was_alive == is_alive) throw std::invalid_argument("Invalid local gnome life transition");
            handlers->life_changed(pawn, was_alive, is_alive);
        } else {
            const auto* callback = kind == "crafted" ? &handlers->crafted :
                kind == "inventoryChanged" ? &handlers->inventory_changed : nullptr;
            if (!callback || !*callback) throw std::logic_error("Unexpected gameplay event");
            auto* actor = reinterpret_cast<RC::Unreal::UObject*>(static_cast<std::uintptr_t>(lua.get_integer()));
            auto* component = reinterpret_cast<RC::Unreal::UObject*>(static_cast<std::uintptr_t>(lua.get_integer()));
            if (!actor || !component) throw std::invalid_argument("Missing event context");
            (*callback)(actor, component);
        }
        lua.set_bool(owner && generation == active_generation);
        return 1;
    } catch (const std::exception& e) {
        lua.set_nil(); lua.set_string(e.what());
    } catch (...) {
        lua.set_nil(); lua.set_string("Gameplay event callback failed");
    }
    return 2;
}
