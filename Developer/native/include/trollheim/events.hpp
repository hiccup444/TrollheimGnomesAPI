#pragma once

#include <functional>
#include <string>
#include <trollheim/quests.hpp>

namespace RC { struct CStringView; namespace LuaMadeSimple { class Lua; } namespace Unreal { class UObject; } }

namespace trollheim::events {
// The game owns both objects. Use them during the callback.
using Callback = std::function<void(RC::Unreal::UObject* actor, RC::Unreal::UObject* component)>;
// Copy either snapshot to keep it after the callback.
using QuestCallback = std::function<void(const gameplay::QuestSnapshot& previous, const gameplay::QuestSnapshot& current)>;
using LifeCallback = std::function<void(RC::Unreal::UObject* pawn, bool was_alive, bool is_alive)>;

struct Callbacks {
    Callback crafted{};
    Callback inventory_changed{};
    QuestCallback tracked_quest_changed{};
    LifeCallback life_changed{};
};

class Subscriptions {
public:
    Subscriptions(std::string mod_id, Callbacks handlers);
    ~Subscriptions();
    Subscriptions(const Subscriptions&) = delete;
    Subscriptions& operator=(const Subscriptions&) = delete;
    void attach(RC::CStringView name, RC::LuaMadeSimple::Lua& main) const;
    void detach(RC::CStringView name, RC::LuaMadeSimple::Lua& main) const;
    void stop();
private:
    std::string id_;
};
}
