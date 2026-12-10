#include <trollheim/settings.hpp>
#include <trollheim/settings_start.hpp>
#include <mutex>
#include <type_traits>
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <stdexcept>

namespace {
using namespace trollheim::settings;
using Lua = RC::LuaMadeSimple::Lua;

// UE4SS can stop a C++ mod before the menu's Lua state releases its DLL.
std::mutex lifetime;
bool active = false;

template<class Action>
int with_stack(lua_State* state, Action action) {
    Lua lua(state);
    try {
        return action(lua);
    } catch (const std::exception& error) {
        lua.set_nil();
        lua.set_string(error.what());
    } catch (...) {
        lua.set_nil();
        lua.set_string("Unknown exception in native settings provider");
    }
    return 2;
}

int describe(const Lua& lua) {
    std::lock_guard lock(lifetime);
    if (!active) throw std::runtime_error("Native mod is stopped");
    const auto index = lua.get_integer();
    const auto& p = page();
    if (index == 0) {
        lua.set_string(p.title);
        lua.set_string(p.file);
        lua.set_integer(static_cast<std::int64_t>(p.rows.size()));
        return 3;
    }
    const auto& row = p.rows.at(static_cast<std::size_t>(index - 1));
    lua.set_string(row.key);
    lua.set_string(row.label);
    lua.set_string(row.suffix);
    return std::visit([&](const auto& c) {
        using T = std::decay_t<decltype(c)>;
        if constexpr (std::is_same_v<T, Toggle>) {
            lua.set_string("boolean");
            lua.set_bool(c.initial);
            return 5;
        } else if constexpr (std::is_same_v<T, Choice>) {
            lua.set_string("choice");
            lua.set_string(c.initial);
            std::string options;
            for (const auto& item : c.options) {
                if (item.empty() || item.find_first_of(" \t\r\n\v\f") != std::string::npos)
                    throw std::invalid_argument("Choice options must be single IDs");
                if (!options.empty()) options += ' ';
                options += item;
            }
            lua.set_string(options);
            return 6;
        } else {
            if constexpr (std::is_same_v<T, Integer>) {
                lua.set_string("integer");
                for (auto v : {c.initial, c.min, c.max, c.step}) lua.set_integer(v);
            } else {
                lua.set_string("float");
                for (auto v : {c.initial, c.min, c.max, c.step}) lua.set_number(v);
            }
            return 8;
        }
    }, row.control);
}

int apply(const Lua& lua) {
    std::lock_guard lock(lifetime);
    if (!active) { lua.set_bool(false); return 1; }
    const std::string key(lua.get_string());
    const auto& p = page();
    if (p.apply) {
        Value value;
        if (lua.is_bool()) value = lua.get_bool();
        else if (lua.is_integer()) value = lua.get_integer();
        else if (lua.is_number()) value = lua.get_number();
        else if (lua.is_string()) value = std::string(lua.get_string());
        else throw std::invalid_argument("Unsupported native setting value");
        p.apply(key, value);
    }
    lua.set_bool(true);
    return 1;
}
}

namespace trollheim::settings {
SettingsMod::SettingsMod(std::string mod_id) : mod_id_(std::move(mod_id)) {
    const auto first = mod_id_.empty() ? ' ' : mod_id_.front();
    if (!((first >= 'A' && first <= 'Z') || (first >= 'a' && first <= 'z')) ||
        mod_id_.find_first_not_of("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-") != std::string::npos)
        throw std::invalid_argument("Invalid Trollheim settings mod ID");
    register_on_lua_start([](RC::CppUserModBase* mod, RC::CStringView name, Lua&, Lua& main, Lua&, Lua*) {
        if (RC::StringViewType(name.data, name.size) == STR("TrollheimModSettings")) {
            const auto& id = static_cast<SettingsMod*>(mod)->mod_id_;
            main.execute_string("TrollheimNativePages = TrollheimNativePages or {}; TrollheimNativePages['" + id + "'] = true");
        }
    });
    std::lock_guard lock(lifetime);
    active = true;
}

SettingsMod::~SettingsMod() {
    std::lock_guard lock(lifetime);
    active = false;
}

void SettingsMod::uninstall(RC::CppUserModBase* mod) {
    {
        std::lock_guard lock(lifetime);
        active = false;
    }
    delete mod;
}
}

extern "C" __declspec(dllexport) int TrollheimDescribeV1(lua_State* state) {
    return with_stack(state, describe);
}
extern "C" __declspec(dllexport) int TrollheimApplyV1(lua_State* state) {
    return with_stack(state, apply);
}
