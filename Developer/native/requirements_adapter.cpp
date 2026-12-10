#include <Mod/CppUserModBase.hpp>
#include <trollheim/requirements.hpp>
#include "game_thread_lua.hpp"

namespace trollheim::requirements {
using Lua = RC::LuaMadeSimple::Lua;
namespace {
bool runtime(RC::CStringView name) {
    return RC::StringViewType(name.data, name.size) == STR("TrollheimRuntime");
}

void push_paths(const Lua& lua, const std::vector<std::string>& paths) {
    auto table = lua.prepare_new_table();
    std::int64_t index = 0;
    for (const auto& path : paths) {
        lua.set_integer(++index);
        lua.set_string(path);
        table.fuse_pair();
    }
    table.make_local();
}

void add_string(const Lua& lua, Lua::Table& row, const char* key, const std::string& value) {
    lua.set_string(key); lua.set_string(value); row.fuse_pair();
}
void add_integer(const Lua& lua, Lua::Table& row, const char* key, std::int64_t value) {
    lua.set_string(key); lua.set_integer(value); row.fuse_pair();
}
void put_field(const Lua& lua, Lua::Table& row, const Field& field) {
    if (field.type) add_string(lua, row, "type", *field.type);
    if (field.name) add_string(lua, row, "name", *field.name);
    if (field.array_dim) add_integer(lua, row, "arrayDim", *field.array_dim);
    add_integer(lua, row, "flags", static_cast<std::int64_t>(field.flags));
    add_integer(lua, row, "withoutFlags", static_cast<std::int64_t>(field.without_flags));
}
template<class Values, class Fill>
void push_rows(const Lua& lua, const Values& values, Fill fill) {
    auto rows = lua.prepare_new_table();
    std::int64_t index = 0;
    for (const auto& value : values) {
        lua.set_integer(++index);
        auto row = lua.prepare_new_table();
        fill(row, value);
        row.make_local();
        rows.fuse_pair();
    }
    rows.make_local();
}
void push_functions(const Lua& lua, const std::vector<Function>& functions) {
    push_rows(lua, functions, [&](auto& row, const Function& fn) {
        add_string(lua, row, "path", fn.path);
        add_integer(lua, row, "flags", fn.flags);
        add_integer(lua, row, "withoutFlags", fn.without_flags);
        if (fn.parameters) {
            lua.set_string("parameters");
            push_rows(lua, *fn.parameters, [&](auto& parameter, const Field& field) { put_field(lua, parameter, field); });
            row.fuse_pair();
        }
        if (fn.returns_void && fn.returns) throw std::invalid_argument("Specify a void or typed return");
        if (fn.returns_void) add_string(lua, row, "returns", "void");
        if (fn.returns) {
            lua.set_string("returns");
            auto field = lua.prepare_new_table();
            put_field(lua, field, *fn.returns);
            field.make_local();
            row.fuse_pair();
        }
    });
}
void push_properties(const Lua& lua, const std::vector<Property>& properties) {
    push_rows(lua, properties, [&](auto& row, const Property& prop) {
        add_string(lua, row, "path", prop.path);
        put_field(lua, row, prop.field);
    });
}
}

void Client::attach(RC::CStringView name, Lua& main) {
    if (!runtime(name)) return;
    std::lock_guard lock(mutex_);
    main_ = &main;
}

void Client::detach(RC::CStringView name, Lua& main) {
    if (!runtime(name)) return;
    std::lock_guard lock(mutex_);
    if (main_ == &main) main_ = nullptr;
}

template<class Push>
static bool call_check(std::recursive_mutex& mutex, Lua* const& main, std::string_view minimum,
                       Push push, std::string& error) {
    try {
        detail::require_game_thread("Runtime compatibility check");
        std::lock_guard lock(mutex);
        if (!main) { error = "Install and enable the Trollheim API Runtime"; return false; }
        auto& lua = *main;
        const detail::LuaStack guard(lua);
        try {
            lua.prepare_function_call("TrollheimCheckRequirementsV1");
        } catch (const std::runtime_error&) {
            error = "Install the Trollheim API Runtime with requirement checks";
            return false;
        }
        lua.set_string(minimum);
        push(lua);
        lua.call_function(3, 2);
        detail::check_lua_error(lua);
        if (!lua.is_bool(-1) || !lua.get_bool(-1)) {
            error = "Unexpected compatibility result"; return false;
        }
        error.clear();
        return true;
    } catch (const std::exception& e) {
        error = e.what();
    } catch (...) {
        error = "Trollheim API compatibility check unavailable";
    }
    return false;
}
bool Client::check(std::string_view minimum, const std::vector<std::string>& functions,
                   const std::vector<std::string>& properties, std::string& error) const {
    return call_check(mutex_, main_, minimum, [&](const Lua& lua) {
        push_paths(lua, functions);
        push_paths(lua, properties);
    }, error);
}

bool Client::check_signatures(std::string_view minimum, const std::vector<Function>& functions,
                              const std::vector<Property>& properties, std::string& error) const {
    return call_check(mutex_, main_, minimum, [&](const Lua& lua) {
        push_functions(lua, functions);
        push_properties(lua, properties);
    }, error);
}
}
