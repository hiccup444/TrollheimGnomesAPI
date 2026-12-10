#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLCommonMultiplayer
{
struct type_EOL_ReplicationState
{
    inline static constexpr wchar_t path[] = L"/Script/OLCommonMultiplayer.EOL_ReplicationState";
    inline static constexpr auto value_Replicates = 0;
    inline static constexpr auto value_DoNotReplicate = 1;
    inline static constexpr auto value_EOL_ReplicationState_MAX = 2;
};

struct type_OL_GameStateSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLCommonMultiplayer.OL_GameStateSubsystem";
    inline static constexpr wchar_t fn_GetLocalRole[] = L"/Script/OLCommonMultiplayer.OL_GameStateSubsystem:GetLocalRole";
    inline static constexpr wchar_t fn_HasAuthority[] = L"/Script/OLCommonMultiplayer.OL_GameStateSubsystem:HasAuthority";
    inline static constexpr wchar_t fn_K2_GetGameState[] = L"/Script/OLCommonMultiplayer.OL_GameStateSubsystem:K2_GetGameState";
    inline static constexpr wchar_t fn_ReceiveBeginPlay[] = L"/Script/OLCommonMultiplayer.OL_GameStateSubsystem:ReceiveBeginPlay";
    inline static constexpr wchar_t fn_ReceiveEndPlay[] = L"/Script/OLCommonMultiplayer.OL_GameStateSubsystem:ReceiveEndPlay";
};

struct type_OL_ObjectReplicationManager
{
    inline static constexpr wchar_t path[] = L"/Script/OLCommonMultiplayer.OL_ObjectReplicationManager";
    inline static constexpr wchar_t fn_RegisterReplicatedObject[] = L"/Script/OLCommonMultiplayer.OL_ObjectReplicationManager:RegisterReplicatedObject";
    inline static constexpr wchar_t fn_UnregisterReplicatedObject[] = L"/Script/OLCommonMultiplayer.OL_ObjectReplicationManager:UnregisterReplicatedObject";
};

struct type_OL_ReplicatedObject
{
    inline static constexpr wchar_t path[] = L"/Script/OLCommonMultiplayer.OL_ReplicatedObject";
    inline static constexpr wchar_t fn_DestroyObject[] = L"/Script/OLCommonMultiplayer.OL_ReplicatedObject:DestroyObject";
    inline static constexpr wchar_t fn_GetOwningActor[] = L"/Script/OLCommonMultiplayer.OL_ReplicatedObject:GetOwningActor";
    inline static constexpr wchar_t fn_OnDestroyed[] = L"/Script/OLCommonMultiplayer.OL_ReplicatedObject:OnDestroyed";
    inline static constexpr wchar_t field_ReplicationState[] = L"ReplicationState";
};

struct type_OL_SubsystemActor
{
    inline static constexpr wchar_t path[] = L"/Script/OLCommonMultiplayer.OL_SubsystemActor";
};

struct type_OL_SubsystemBackedByRepActor
{
    inline static constexpr wchar_t path[] = L"/Script/OLCommonMultiplayer.OL_SubsystemBackedByRepActor";
    inline static constexpr wchar_t fn_GetActor[] = L"/Script/OLCommonMultiplayer.OL_SubsystemBackedByRepActor:GetActor";
    inline static constexpr wchar_t fn_GetWeakActor[] = L"/Script/OLCommonMultiplayer.OL_SubsystemBackedByRepActor:GetWeakActor";
};

}
