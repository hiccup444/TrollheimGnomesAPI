#include <trollheim/settings.hpp>
#include <trollheim/settings_start.hpp>
#include "game_thread_lua.hpp"
#include <limits>
#include <mutex>
#include <type_traits>
#include <unordered_set>
#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <stdexcept>

namespace {
using namespace trollheim::settings;
using Lua = RC::LuaMadeSimple::Lua;

// UE4SS can stop a C++ mod before the menu's Lua state releases its DLL.
std::recursive_mutex lifetime;
const Registration* owner{};
std::string mod_id;
Lua* service{};
std::int64_t sequence{}, generation{};
thread_local const Lua* applying{};

bool matches(const Lua& lua) {
    return owner && service && lua.is_integer(-1) && lua.get_integer(-1) == generation;
}
bool menu(RC::CStringView name) {
    return RC::StringViewType(name.data, name.size) == STR("TrollheimModSettings");
}
Value value_at(const Lua& lua, int index) {
    if (lua.is_bool(index)) return lua.get_bool(index);
    if (lua.is_integer(index)) return lua.get_integer(index);
    if (lua.is_string(index)) return std::string(lua.get_string(index));
    if (lua.is_number(index)) return lua.get_number(index);
    throw std::runtime_error("Unexpected native setting value");
}
void push(const Lua& lua, const Value& value) {
    std::visit([&](const auto& v) {
        using T = std::decay_t<decltype(v)>;
        if constexpr (std::is_same_v<T,bool>) lua.set_bool(v);
        else if constexpr (std::is_same_v<T,std::int64_t>) lua.set_integer(v);
        else if constexpr (std::is_same_v<T,double>) lua.set_number(v);
        else lua.set_string(v);
    }, value);
}
template<class Put, class Read>
auto access(const char* op, Put put, Read read) {
    trollheim::detail::require_game_thread("Native settings");
    std::lock_guard lock(lifetime);
    if (!owner || !service) throw std::runtime_error("Native settings page is unavailable");
    const auto& lua = applying ? *applying : *service;
    const trollheim::detail::LuaStack stack(lua);
    lua.prepare_function_call("TrollheimNativeSettingsV1");
    lua.set_string(mod_id);
    lua.set_integer(generation);
    lua.set_string(op);
    put(lua);
    lua.call_function(4, 2);
    trollheim::detail::check_lua_error(lua);
    return read(lua);
}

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
    if (!matches(lua)) throw std::runtime_error("Native settings registration has expired");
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
            auto labels = lua.prepare_new_table(0, static_cast<int>(c.labels.size()));
            for (const auto& [id, label] : c.labels) {
                lua.set_string(id);
                lua.set_string(label);
                labels.fuse_pair();
            }
            return 7;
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
    if (!matches(lua)) { lua.set_bool(false); return 1; }
    const std::string key(lua.get_string());
    const auto& p = page();
    if (p.apply) {
        const auto value = value_at(lua, 1);
        struct CurrentCall {
            const Lua* previous;
            explicit CurrentCall(const Lua& current) : previous(applying) { applying = &current; }
            ~CurrentCall() { applying = previous; }
        } call(lua);
        p.apply(key, value);
    }
    lua.set_bool(true);
    return 1;
}
}

namespace trollheim::settings {
Value get(std::string_view key) {
    return access("get", [&](const Lua& lua) { lua.set_string(key); },
        [](const Lua& lua) { return value_at(lua, -1); });
}
void set(std::string_view key, const Value& value) { set_many({{std::string(key),value}}); }
void set_many(const std::vector<Change>& changes) {
    access("set", [&](const Lua& lua) {
        if (changes.size() > std::numeric_limits<int>::max()) throw std::invalid_argument("Too many native setting changes");
        auto table = lua.prepare_new_table(0, static_cast<int>(changes.size()));
        std::unordered_set<std::string_view> keys;
        for (const auto& change : changes) {
            if (!keys.insert(change.key).second) throw std::invalid_argument("Duplicate setting: " + change.key);
            lua.set_string(change.key);
            push(lua,change.value);
            table.fuse_pair();
        }
    }, [](const Lua& lua) {
        if (!lua.is_bool(-1) || !lua.get_bool(-1)) throw std::runtime_error("Could not update native settings");
    });
}
Registration::Registration(std::string id) : id_(std::move(id)) {
    const auto first = id_.empty() ? ' ' : id_.front();
    if (id_.size() > 64 || !((first >= 'A' && first <= 'Z') || (first >= 'a' && first <= 'z')) ||
        id_.find_first_not_of("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-") != std::string::npos)
        throw std::invalid_argument("Invalid Trollheim settings mod ID");
    std::lock_guard lock(lifetime);
    if (owner) throw std::logic_error("Only one settings page can register per mod DLL");
    mod_id = id_;
    owner = this;
}
Registration::~Registration() { stop(); }
void Registration::attach(RC::CStringView name, Lua& main) {
    if (!menu(name)) return;
    std::lock_guard lock(lifetime);
    if (owner != this) return;
    const auto old_generation = generation;
    auto* old_service = service;
    const auto next = ++sequence;
    generation = next;
    service = &main;
    try {
        main.execute_string("if TrollheimRegisterSettingsV1 then assert(TrollheimRegisterSettingsV1('"
            + id_ + "', " + std::to_string(next) + ")) else TrollheimNativePages = TrollheimNativePages or {}; "
            "TrollheimNativePages['" + id_ + "'] = " + std::to_string(next) + " end");
    } catch (...) {
        if (owner == this && generation == next) {
            generation = old_generation;
            service = old_service;
        }
        throw;
    }
}
void Registration::detach(RC::CStringView name, Lua& main) {
    if (!menu(name)) return;
    std::lock_guard lock(lifetime);
    if (owner == this && service == &main) service = nullptr;
}
void Registration::stop() {
    std::lock_guard lock(lifetime);
    if (owner != this) return;
    owner = nullptr;
    service = nullptr;
    mod_id.clear();
}
SettingsMod::SettingsMod(std::string id) : registration_(std::move(id)) {
    register_on_lua_start([](RC::CppUserModBase* mod, RC::CStringView name, Lua&, Lua& main, Lua&, Lua*) {
        static_cast<SettingsMod*>(mod)->registration_.attach(name, main);
    });
    register_on_lua_stop([](RC::CppUserModBase* mod, RC::CStringView name, Lua&, Lua& main, Lua&, Lua*) {
        static_cast<SettingsMod*>(mod)->registration_.detach(name, main);
    });
}
SettingsMod::~SettingsMod() = default;

void SettingsMod::uninstall(RC::CppUserModBase* mod) {
    static_cast<SettingsMod*>(mod)->registration_.stop();
    delete mod;
}
}

extern "C" __declspec(dllexport) int TrollheimDescribeV1(lua_State* state) {
    return with_stack(state, describe);
}
extern "C" __declspec(dllexport) int TrollheimApplyV1(lua_State* state) {
    return with_stack(state, apply);
}
extern "C" __declspec(dllexport) int TrollheimSettingsAliveV1(lua_State* state) {
    return with_stack(state, [](const Lua& lua) {
        std::lock_guard lock(lifetime);
        lua.set_bool(matches(lua));
        return 1;
    });
}
