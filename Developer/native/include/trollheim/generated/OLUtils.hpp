#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLUtils
{
struct type_EOL_CompilationState
{
    inline static constexpr wchar_t path[] = L"/Script/OLUtils.EOL_CompilationState";
    inline static constexpr auto value_Uncompiled = 0;
    inline static constexpr auto value_Compiled = 1;
    inline static constexpr auto value_Warning = 2;
    inline static constexpr auto value_Error = 3;
    inline static constexpr auto value_EOL_MAX = 4;
};

struct type_OL_ValidationContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLUtils.OL_ValidationContext";
    inline static constexpr wchar_t field_Errors[] = L"Errors";
    inline static constexpr wchar_t field_Warnings[] = L"Warnings";
};

struct type_OL_ValidationFunctionLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLUtils.OL_ValidationFunctionLibrary";
    inline static constexpr wchar_t fn_AddError[] = L"/Script/OLUtils.OL_ValidationFunctionLibrary:AddError";
    inline static constexpr wchar_t fn_AddWarning[] = L"/Script/OLUtils.OL_ValidationFunctionLibrary:AddWarning";
};

}
