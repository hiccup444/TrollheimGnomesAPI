#pragma once

#include <string>

namespace RC { struct CStringView; namespace LuaMadeSimple { class Lua; } namespace Unreal { class UObject; } }

namespace trollheim::events {
using Callback = void (*)(RC::Unreal::UObject* actor, RC::Unreal::UObject* component);

struct Callbacks {
    Callback crafted{};
    Callback inventory_changed{};
};

// Pointers belong to the game and may only be used during the callback.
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
