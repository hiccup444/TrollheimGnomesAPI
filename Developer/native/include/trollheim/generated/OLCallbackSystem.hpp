#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLCallbackSystem
{
struct type_OL_CallbackObjectAngelscriptBase
{
    inline static constexpr wchar_t path[] = L"/Script/OLCallbackSystem.OL_CallbackObjectAngelscriptBase";
    inline static constexpr wchar_t fn_K2_DescribeCallback[] = L"/Script/OLCallbackSystem.OL_CallbackObjectAngelscriptBase:K2_DescribeCallback";
    inline static constexpr wchar_t fn_K2_GetPayloadCategory[] = L"/Script/OLCallbackSystem.OL_CallbackObjectAngelscriptBase:K2_GetPayloadCategory";
    inline static constexpr wchar_t fn_K2_GetPayloadType[] = L"/Script/OLCallbackSystem.OL_CallbackObjectAngelscriptBase:K2_GetPayloadType";
    inline static constexpr wchar_t fn_K2_ProcessCallback[] = L"/Script/OLCallbackSystem.OL_CallbackObjectAngelscriptBase:K2_ProcessCallback";
    inline static constexpr wchar_t fn_K2_Validate[] = L"/Script/OLCallbackSystem.OL_CallbackObjectAngelscriptBase:K2_Validate";
};

struct type_OL_CallbackObjectInterface
{
    inline static constexpr wchar_t path[] = L"/Script/OLCallbackSystem.OL_CallbackObjectInterface";
};

struct type_OL_CallbackObjectTriggerBase
{
    inline static constexpr wchar_t path[] = L"/Script/OLCallbackSystem.OL_CallbackObjectTriggerBase";
};

struct type_OL_CallbackSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLCallbackSystem.OL_CallbackSubsystem";
    inline static constexpr wchar_t fn_EmitCallback[] = L"/Script/OLCallbackSystem.OL_CallbackSubsystem:EmitCallback";
    inline static constexpr wchar_t fn_Get[] = L"/Script/OLCallbackSystem.OL_CallbackSubsystem:Get";
    inline static constexpr wchar_t fn_RegisterCallback[] = L"/Script/OLCallbackSystem.OL_CallbackSubsystem:RegisterCallback";
    inline static constexpr wchar_t fn_UnregisterCallback[] = L"/Script/OLCallbackSystem.OL_CallbackSubsystem:UnregisterCallback";
    inline static constexpr wchar_t field_CallbackTypes[] = L"CallbackTypes";
    inline static constexpr wchar_t field_K2_Callbacks[] = L"K2_Callbacks";
};

struct type_OL_CallbackSubsystemDebugPayloadType
{
    inline static constexpr wchar_t path[] = L"/Script/OLCallbackSystem.OL_CallbackSubsystemDebugPayloadType";
    inline static constexpr wchar_t field_Message[] = L"Message";
};

struct type_OL_CallbackSubsystemPayloadType
{
    inline static constexpr wchar_t path[] = L"/Script/OLCallbackSystem.OL_CallbackSubsystemPayloadType";
    inline static constexpr wchar_t field_PlayerContext[] = L"PlayerContext";
};

}
