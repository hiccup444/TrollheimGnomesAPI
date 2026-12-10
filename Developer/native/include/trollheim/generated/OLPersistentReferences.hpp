#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLPersistentReferences
{
struct type_EOL_ReferenceStatus
{
    inline static constexpr wchar_t path[] = L"/Script/OLPersistentReferences.EOL_ReferenceStatus";
    inline static constexpr auto value_Empty = 0;
    inline static constexpr auto value_Unavailable = 1;
    inline static constexpr auto value_Initializing = 2;
    inline static constexpr auto value_TypeMismatch = 3;
    inline static constexpr auto value_MissingComponent = 4;
    inline static constexpr auto value_AmbiguousComponent = 5;
    inline static constexpr auto value_Available = 6;
    inline static constexpr auto value_Removed = 7;
    inline static constexpr auto value_EOL_MAX = 8;
};

struct type_OL_PersistentReference
{
    inline static constexpr wchar_t path[] = L"/Script/OLPersistentReferences.OL_PersistentReference";
    inline static constexpr wchar_t field_ID[] = L"ID";
};

struct type_OL_ReferenceBinding
{
    inline static constexpr wchar_t path[] = L"/Script/OLPersistentReferences.OL_ReferenceBinding";
    inline static constexpr wchar_t field_Generation[] = L"Generation";
    inline static constexpr wchar_t field_ID[] = L"ID";
};

struct type_OL_ReferenceConsumerLifetimeComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLPersistentReferences.OL_ReferenceConsumerLifetimeComponent";
};

struct type_OL_ReferenceObservation
{
    inline static constexpr wchar_t path[] = L"/Script/OLPersistentReferences.OL_ReferenceObservation";
    inline static constexpr wchar_t fn_GetStatus[] = L"/Script/OLPersistentReferences.OL_ReferenceObservation:GetStatus";
    inline static constexpr wchar_t fn_IsActive[] = L"/Script/OLPersistentReferences.OL_ReferenceObservation:IsActive";
    inline static constexpr wchar_t fn_OnConsumerEndPlay[] = L"/Script/OLPersistentReferences.OL_ReferenceObservation:OnConsumerEndPlay";
    inline static constexpr wchar_t fn_Stop[] = L"/Script/OLPersistentReferences.OL_ReferenceObservation:Stop";
    inline static constexpr wchar_t field_ComponentType[] = L"ComponentType";
    inline static constexpr wchar_t field_ExpectedType[] = L"ExpectedType";
    inline static constexpr wchar_t field_OnChanged[] = L"OnChanged";
};

struct type_OL_ReferenceSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLPersistentReferences.OL_ReferenceSubsystem";
    inline static constexpr wchar_t fn_BeginBinding[] = L"/Script/OLPersistentReferences.OL_ReferenceSubsystem:BeginBinding";
    inline static constexpr wchar_t fn_BeginSavedBinding[] = L"/Script/OLPersistentReferences.OL_ReferenceSubsystem:BeginSavedBinding";
    inline static constexpr wchar_t fn_OnActorEndPlay[] = L"/Script/OLPersistentReferences.OL_ReferenceSubsystem:OnActorEndPlay";
    inline static constexpr wchar_t fn_Publish[] = L"/Script/OLPersistentReferences.OL_ReferenceSubsystem:Publish";
    inline static constexpr wchar_t fn_RemovePermanently[] = L"/Script/OLPersistentReferences.OL_ReferenceSubsystem:RemovePermanently";
    inline static constexpr wchar_t fn_Withdraw[] = L"/Script/OLPersistentReferences.OL_ReferenceSubsystem:Withdraw";
};

}
