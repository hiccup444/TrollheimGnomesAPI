#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLPlayerStart
{
struct type_OL_PlayerStart
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_PlayerStart";
};

struct type_OL_PlayerStartSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_PlayerStartSubsystem";
    inline static constexpr wchar_t fn_AddPlayerStart[] = L"/Script/OLPlayerStart.OL_PlayerStartSubsystem:AddPlayerStart";
    inline static constexpr wchar_t fn_CanSpawn[] = L"/Script/OLPlayerStart.OL_PlayerStartSubsystem:CanSpawn";
    inline static constexpr wchar_t fn_GetAverageSpawnLocation[] = L"/Script/OLPlayerStart.OL_PlayerStartSubsystem:GetAverageSpawnLocation";
    inline static constexpr wchar_t fn_GetPlayerStarts[] = L"/Script/OLPlayerStart.OL_PlayerStartSubsystem:GetPlayerStarts";
    inline static constexpr wchar_t fn_GetRandomPlayerStart[] = L"/Script/OLPlayerStart.OL_PlayerStartSubsystem:GetRandomPlayerStart";
    inline static constexpr wchar_t fn_GetRandomPlayerStartWithTag[] = L"/Script/OLPlayerStart.OL_PlayerStartSubsystem:GetRandomPlayerStartWithTag";
    inline static constexpr wchar_t fn_GetStartPOILocation[] = L"/Script/OLPlayerStart.OL_PlayerStartSubsystem:GetStartPOILocation";
    inline static constexpr wchar_t fn_GetStartPointLocationOutsideOfCave[] = L"/Script/OLPlayerStart.OL_PlayerStartSubsystem:GetStartPointLocationOutsideOfCave";
    inline static constexpr wchar_t fn_HasAnyPlayerStarts[] = L"/Script/OLPlayerStart.OL_PlayerStartSubsystem:HasAnyPlayerStarts";
    inline static constexpr wchar_t fn_IsSimulatingSpawnFlow[] = L"/Script/OLPlayerStart.OL_PlayerStartSubsystem:IsSimulatingSpawnFlow";
    inline static constexpr wchar_t field_PlayerStarts[] = L"PlayerStarts";
};

struct type_OL_PlayerStart_SpawnPointProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_PlayerStart_SpawnPointProvider";
};

struct type_OL_SpawnPointBlueprintFunctionLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_SpawnPointBlueprintFunctionLibrary";
    inline static constexpr wchar_t fn_GetEntryReferenceIdentity[] = L"/Script/OLPlayerStart.OL_SpawnPointBlueprintFunctionLibrary:GetEntryReferenceIdentity";
    inline static constexpr wchar_t fn_GetSpawnPointDataAsset[] = L"/Script/OLPlayerStart.OL_SpawnPointBlueprintFunctionLibrary:GetSpawnPointDataAsset";
    inline static constexpr wchar_t fn_ResolveEntry[] = L"/Script/OLPlayerStart.OL_SpawnPointBlueprintFunctionLibrary:ResolveEntry";
};

struct type_OL_SpawnPointComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent";
    inline static constexpr wchar_t fn_AddSpawnPoint[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:AddSpawnPoint";
    inline static constexpr wchar_t fn_ConsumeSpawnPointCharge[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:ConsumeSpawnPointCharge";
    inline static constexpr wchar_t fn_GetReferenceIdentity[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:GetReferenceIdentity";
    inline static constexpr wchar_t fn_GetSpawnPoint[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:GetSpawnPoint";
    inline static constexpr wchar_t fn_GetSpawnPointOwner[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:GetSpawnPointOwner";
    inline static constexpr wchar_t fn_GetSpawnPointTag[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:GetSpawnPointTag";
    inline static constexpr wchar_t fn_IsAvailableForIdentity[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:IsAvailableForIdentity";
    inline static constexpr wchar_t fn_IsRegisteredSpawnPoint[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:IsRegisteredSpawnPoint";
    inline static constexpr wchar_t fn_OnRep_SpawnPointState[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:OnRep_SpawnPointState";
    inline static constexpr wchar_t fn_PublishPersistentReference[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:PublishPersistentReference";
    inline static constexpr wchar_t fn_RemoveSpawnPoint[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:RemoveSpawnPoint";
    inline static constexpr wchar_t fn_SetSpawnPointName[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:SetSpawnPointName";
    inline static constexpr wchar_t fn_SetSpawnPointOwner[] = L"/Script/OLPlayerStart.OL_SpawnPointComponent:SetSpawnPointOwner";
    inline static constexpr wchar_t field_DefaultSpawnPointTag[] = L"DefaultSpawnPointTag";
    inline static constexpr wchar_t field_OnStateChanged[] = L"OnStateChanged";
    inline static constexpr wchar_t field_PersistentReference[] = L"PersistentReference";
    inline static constexpr wchar_t field_SpawnPointProviderClass[] = L"SpawnPointProviderClass";
    inline static constexpr wchar_t field_SpawnPointProviderInstance[] = L"SpawnPointProviderInstance";
    inline static constexpr wchar_t field_SpawnPointState[] = L"SpawnPointState";
};

struct type_OL_SpawnPointEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_SpawnPointEntry";
    inline static constexpr wchar_t field_ActorClass[] = L"ActorClass";
    inline static constexpr wchar_t field_Map[] = L"Map";
    inline static constexpr wchar_t field_PersistentReference[] = L"PersistentReference";
    inline static constexpr wchar_t field_SpawnPointState[] = L"SpawnPointState";
    inline static constexpr wchar_t field_SpawnPointTag[] = L"SpawnPointTag";
};

struct type_OL_SpawnPointList
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_SpawnPointList";
    inline static constexpr wchar_t field_Entries[] = L"Entries";
};

struct type_OL_SpawnPointOwner
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_SpawnPointOwner";
};

struct type_OL_SpawnPointPrimaryDataAsset
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_SpawnPointPrimaryDataAsset";
    inline static constexpr wchar_t field_DisplayName[] = L"DisplayName";
    inline static constexpr wchar_t field_HasRespawnAmount[] = L"HasRespawnAmount";
    inline static constexpr wchar_t field_RespawnAmount[] = L"RespawnAmount";
    inline static constexpr wchar_t field_SpawnPointTag[] = L"SpawnPointTag";
    inline static constexpr wchar_t field_Thumbnail[] = L"Thumbnail";
};

struct type_OL_SpawnPointProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_SpawnPointProvider";
    inline static constexpr wchar_t fn_GetSpawnPoint[] = L"/Script/OLPlayerStart.OL_SpawnPointProvider:GetSpawnPoint";
    inline static constexpr wchar_t fn_K2_OnGetSpawnPoint[] = L"/Script/OLPlayerStart.OL_SpawnPointProvider:K2_OnGetSpawnPoint";
    inline static constexpr wchar_t field_SpawnPointComponent[] = L"SpawnPointComponent";
};

struct type_OL_SpawnPointProviderActor
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_SpawnPointProviderActor";
    inline static constexpr wchar_t field_Root[] = L"Root";
    inline static constexpr wchar_t field_SpawnPointComponent[] = L"SpawnPointComponent";
};

struct type_OL_SpawnPointRegistryComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_SpawnPointRegistryComponent";
    inline static constexpr wchar_t fn_GetSpawnPointList[] = L"/Script/OLPlayerStart.OL_SpawnPointRegistryComponent:GetSpawnPointList";
    inline static constexpr wchar_t fn_ListenForSpawnPointListUpdates[] = L"/Script/OLPlayerStart.OL_SpawnPointRegistryComponent:ListenForSpawnPointListUpdates";
    inline static constexpr wchar_t fn_OnReferenceAvailabilityChanged[] = L"/Script/OLPlayerStart.OL_SpawnPointRegistryComponent:OnReferenceAvailabilityChanged";
    inline static constexpr wchar_t fn_StopListeningForSpawnPointListUpdates[] = L"/Script/OLPlayerStart.OL_SpawnPointRegistryComponent:StopListeningForSpawnPointListUpdates";
    inline static constexpr wchar_t field_ReferenceObservations[] = L"ReferenceObservations";
    inline static constexpr wchar_t field_SpawnPointList[] = L"SpawnPointList";
};

struct type_OL_SpawnPointState
{
    inline static constexpr wchar_t path[] = L"/Script/OLPlayerStart.OL_SpawnPointState";
    inline static constexpr wchar_t field_Charges[] = L"Charges";
    inline static constexpr wchar_t field_Location[] = L"Location";
    inline static constexpr wchar_t field_Name[] = L"Name";
    inline static constexpr wchar_t field_Owner[] = L"Owner";
    inline static constexpr wchar_t field_bInitialized[] = L"bInitialized";
};

}
