#include <Mod/CppUserModBase.hpp>
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <trollheim/events.hpp>
#include <cstdint>
#include <mutex>
#include <stdexcept>

namespace {
using namespace trollheim::events;
using Lua = RC::LuaMadeSimple::Lua;
std::recursive_mutex gate;
const Subscriptions* owner{};
Callbacks callbacks{};
}

namespace trollheim::events {
Subscriptions::Subscriptions(std::string id, Callbacks handlers) : id_(std::move(id)) {
    if (id_.empty() || id_.find_first_of("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz") != 0 ||
        id_.find_first_not_of("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-") != std::string::npos)
        throw std::invalid_argument("Expected installed mod folder ID");
    if (!handlers.crafted && !handlers.inventory_changed) throw std::invalid_argument("Expected an event callback");
    std::lock_guard lock(gate);
    if (owner) throw std::logic_error("Event callbacks already registered for this DLL");
    callbacks = handlers;
    owner = this;
}
Subscriptions::~Subscriptions() { stop(); }
void Subscriptions::stop() {
    std::lock_guard lock(gate);
    if (owner == this) { owner = nullptr; callbacks = {}; }
}
void Subscriptions::attach(RC::CStringView name, Lua& main) const {
    if (RC::StringViewType(name.data, name.size) == STR("TrollheimRuntime"))
        main.execute_string("TrollheimNativeEvents = TrollheimNativeEvents or {}; TrollheimNativeEvents['" + id_ + "'] = true");
}
}

extern "C" __declspec(dllexport) int TrollheimEventOptionsV1(lua_State* state) {
    Lua lua(state);
    std::lock_guard lock(gate);
    lua.set_bool(callbacks.crafted != nullptr);
    lua.set_bool(callbacks.inventory_changed != nullptr);
    return 2;
}
extern "C" __declspec(dllexport) int TrollheimEventDeliverV1(lua_State* state) {
    Lua lua(state);
    std::lock_guard lock(gate);
    try {
        if (!owner) { lua.set_bool(false); return 1; }
        const auto kind = lua.get_string();
        const auto callback = kind == "crafted" ? callbacks.crafted :
            kind == "inventoryChanged" ? callbacks.inventory_changed : nullptr;
        if (!callback) throw std::logic_error("Unexpected gameplay event");
        auto* actor = reinterpret_cast<RC::Unreal::UObject*>(static_cast<std::uintptr_t>(lua.get_integer()));
        auto* component = reinterpret_cast<RC::Unreal::UObject*>(static_cast<std::uintptr_t>(lua.get_integer()));
        if (!actor || !component) throw std::invalid_argument("Missing event context");
        callback(actor, component);
        lua.set_bool(owner != nullptr);
        return 1;
    } catch (const std::exception& e) {
        lua.set_nil(); lua.set_string(e.what());
    } catch (...) {
        lua.set_nil(); lua.set_string("Gameplay event callback failed");
    }
    return 2;
}
