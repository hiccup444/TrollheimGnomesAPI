#include <LuaMadeSimple/LuaMadeSimple.hpp>
#include <Helpers/String.hpp>
#include <Unreal/CoreUObject/UObject/Class.hpp>
#include <Unreal/CoreUObject/UObject/UnrealType.hpp>
#include <cstdint>
#include <stdexcept>
#include <string>

namespace {
using namespace RC;
using namespace RC::Unreal;
using Lua = LuaMadeSimple::Lua;

std::string cpp_type(FProperty* property) {
    FString suffix;
    const auto base = property->GetCPPType(&suffix, 0);
    return to_string(std::wstring(*base)) + to_string(std::wstring(*suffix));
}

void field(const Lua& lua, FProperty* property) {
    auto row = lua.prepare_new_table();
    lua.set_string("name"); lua.set_string(to_string(property->GetName())); row.fuse_pair();
    lua.set_string("type"); lua.set_string(cpp_type(property)); row.fuse_pair();
    lua.set_string("flags"); lua.set_integer(static_cast<std::int64_t>(property->GetPropertyFlags())); row.fuse_pair();
    lua.set_string("arrayDim"); lua.set_integer(property->GetArrayDim()); row.fuse_pair();
    row.make_local();
}
}

extern "C" __declspec(dllexport) int Describe(lua_State* state) {
    Lua lua(state);
    try {
        if (!lua.is_bool(1) || !lua.is_integer(2)) throw std::invalid_argument("Expected a reflected member");
        const bool function = lua.get_bool();
        auto address = static_cast<std::uintptr_t>(lua.get_integer());
        if (!address) throw std::invalid_argument("Missing reflected member");
        if (!function) {
            field(lua, reinterpret_cast<FProperty*>(address));
            return 1;
        }
        auto* fn = reinterpret_cast<UFunction*>(address);
        auto signature = lua.prepare_new_table();
        lua.set_string("flags"); lua.set_integer(fn->GetFunctionFlags()); signature.fuse_pair();
        std::int64_t index = 0;
        for (auto* prop = fn->GetPropertyLink(); prop; prop = prop->GetPropertyLinkNext()) {
            const auto flags = static_cast<std::uint64_t>(prop->GetPropertyFlags());
            if (!(flags & 0x80)) continue; // CPF_Parm
            if (flags & 0x400) lua.set_string("returns"); // CPF_ReturnParm
            else lua.set_integer(++index);
            field(lua, prop);
            signature.fuse_pair();
        }
        signature.make_local();
        return 1;
    } catch (const std::exception& err) {
        lua.set_nil(); lua.set_string(err.what()); return 2;
    }
}
