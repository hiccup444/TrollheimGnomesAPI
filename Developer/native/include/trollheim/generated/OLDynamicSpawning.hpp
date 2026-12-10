#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLDynamicSpawning
{
struct type_EOL_BudgetResolutionState
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.EOL_BudgetResolutionState";
    inline static constexpr auto value_Unresolved = 0;
    inline static constexpr auto value_Resolving = 1;
    inline static constexpr auto value_Resolved = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_ExpirationEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.ExpirationEntry";
    inline static constexpr wchar_t field_ExpireTime[] = L"ExpireTime";
    inline static constexpr wchar_t field_Handle[] = L"Handle";
};

struct type_OL_ActorArchetypeSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorArchetypeSettings";
    inline static constexpr wchar_t field_ActorTypeSettings[] = L"ActorTypeSettings";
    inline static constexpr wchar_t field_BudgetScalers[] = L"BudgetScalers";
    inline static constexpr wchar_t field_CanRespawn[] = L"CanRespawn";
    inline static constexpr wchar_t field_RespawnTime[] = L"RespawnTime";
    inline static constexpr wchar_t field_SpawnConditions[] = L"SpawnConditions";
    inline static constexpr wchar_t field_SpawnHandler[] = L"SpawnHandler";
};

struct type_OL_ActorBudgetProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorBudgetProvider";
};

struct type_OL_ActorGridBlueprintFunctionLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorGridBlueprintFunctionLibrary";
    inline static constexpr wchar_t fn_GetCellSampleRadius[] = L"/Script/OLDynamicSpawning.OL_ActorGridBlueprintFunctionLibrary:GetCellSampleRadius";
    inline static constexpr wchar_t fn_GetCellSize[] = L"/Script/OLDynamicSpawning.OL_ActorGridBlueprintFunctionLibrary:GetCellSize";
    inline static constexpr wchar_t fn_GetGridCoordinatesForLocation[] = L"/Script/OLDynamicSpawning.OL_ActorGridBlueprintFunctionLibrary:GetGridCoordinatesForLocation";
    inline static constexpr wchar_t fn_GetLocationCountInCell[] = L"/Script/OLDynamicSpawning.OL_ActorGridBlueprintFunctionLibrary:GetLocationCountInCell";
    inline static constexpr wchar_t fn_GetLocationForGridCoordinates[] = L"/Script/OLDynamicSpawning.OL_ActorGridBlueprintFunctionLibrary:GetLocationForGridCoordinates";
    inline static constexpr wchar_t fn_MakeCellBoundsForGridCoordinates[] = L"/Script/OLDynamicSpawning.OL_ActorGridBlueprintFunctionLibrary:MakeCellBoundsForGridCoordinates";
};

struct type_OL_ActorPopulationSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorPopulationSettings";
};

struct type_OL_ActorRecord
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorRecord";
    inline static constexpr wchar_t field_ActorName[] = L"ActorName";
    inline static constexpr wchar_t field_BudgetEntryHandle[] = L"BudgetEntryHandle";
    inline static constexpr wchar_t field_HomeLocation[] = L"HomeLocation";
    inline static constexpr wchar_t field_LastKnownBounds[] = L"LastKnownBounds";
    inline static constexpr wchar_t field_SaveLoadObject[] = L"SaveLoadObject";
    inline static constexpr wchar_t field_SpawnedActor[] = L"SpawnedActor";
};

struct type_OL_ActorRecordComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorRecordComponent";
};

struct type_OL_ActorRecordData
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorRecordData";
};

struct type_OL_ActorRecordHandle
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorRecordHandle";
    inline static constexpr wchar_t field_Value[] = L"Value";
};

struct type_OL_ActorSpawnHandler
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorSpawnHandler";
    inline static constexpr wchar_t fn_ReceiveActorSpawned[] = L"/Script/OLDynamicSpawning.OL_ActorSpawnHandler:ReceiveActorSpawned";
};

struct type_OL_ActorSpawnRequest
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorSpawnRequest";
    inline static constexpr wchar_t field_ActorArchetypeSettings[] = L"ActorArchetypeSettings";
    inline static constexpr wchar_t field_BudgetEntry[] = L"BudgetEntry";
    inline static constexpr wchar_t field_BudgetEntryHandle[] = L"BudgetEntryHandle";
    inline static constexpr wchar_t field_SpawnLocation[] = L"SpawnLocation";
};

struct type_OL_ActorStreamingSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorStreamingSettings";
    inline static constexpr wchar_t field_CullDistance[] = L"CullDistance";
    inline static constexpr wchar_t field_SpawnDistance[] = L"SpawnDistance";
};

struct type_OL_ActorTypeSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ActorTypeSettings";
    inline static constexpr wchar_t field_Enabled[] = L"Enabled";
    inline static constexpr wchar_t field_StreamingSettings[] = L"StreamingSettings";
    inline static constexpr wchar_t field_Tag[] = L"Tag";
};

struct type_OL_ArchetypeBudgetCache
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ArchetypeBudgetCache";
};

struct type_OL_ArchetypeHandle
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ArchetypeHandle";
    inline static constexpr wchar_t field_ArchetypeGuid[] = L"ArchetypeGuid";
    inline static constexpr wchar_t field_ArchetypeHash[] = L"ArchetypeHash";
};

struct type_OL_BudgetEntryHandle
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_BudgetEntryHandle";
    inline static constexpr wchar_t field_ArchetypeHandle[] = L"ArchetypeHandle";
    inline static constexpr wchar_t field_CellCoordinates[] = L"CellCoordinates";
    inline static constexpr wchar_t field_ProviderTag[] = L"ProviderTag";
};

struct type_OL_BudgetScaleContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_BudgetScaleContext";
    inline static constexpr wchar_t field_ActorTypeSettings[] = L"ActorTypeSettings";
    inline static constexpr wchar_t field_ArchetypeSettings[] = L"ArchetypeSettings";
    inline static constexpr wchar_t field_Cell[] = L"Cell";
    inline static constexpr wchar_t field_PlayersInCell[] = L"PlayersInCell";
    inline static constexpr wchar_t field_TotalPlayers[] = L"TotalPlayers";
    inline static constexpr wchar_t field_World[] = L"World";
};

struct type_OL_BudgetScaler
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_BudgetScaler";
    inline static constexpr wchar_t fn_ReceiveOnGetScale[] = L"/Script/OLDynamicSpawning.OL_BudgetScaler:ReceiveOnGetScale";
};

struct type_OL_CellBudget
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_CellBudget";
};

struct type_OL_CellBudgetList
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_CellBudgetList";
    inline static constexpr wchar_t field_Entries[] = L"Entries";
};

struct type_OL_CellBudgetListEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_CellBudgetListEntry";
    inline static constexpr wchar_t field_ActorArchetypeSettings[] = L"ActorArchetypeSettings";
    inline static constexpr wchar_t field_MaxBudget[] = L"MaxBudget";
    inline static constexpr wchar_t field_Payload[] = L"Payload";
    inline static constexpr wchar_t field_RemainingBudget[] = L"RemainingBudget";
};

struct type_OL_CellBudgetResolutionRequest
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_CellBudgetResolutionRequest";
};

struct type_OL_CellSpawnState
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_CellSpawnState";
};

struct type_OL_DynamicSpawningBlueprintFunctionLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_DynamicSpawningBlueprintFunctionLibrary";
    inline static constexpr wchar_t fn_RequestActorTeardown[] = L"/Script/OLDynamicSpawning.OL_DynamicSpawningBlueprintFunctionLibrary:RequestActorTeardown";
};

struct type_OL_PopulatorArchetypeEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_PopulatorArchetypeEntry";
    inline static constexpr wchar_t field_ArchetypeHandle[] = L"ArchetypeHandle";
    inline static constexpr wchar_t field_ArchetypeSettings[] = L"ArchetypeSettings";
};

struct type_OL_ProximitySpawnManager
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ProximitySpawnManager";
    inline static constexpr wchar_t fn_GetActorRecord[] = L"/Script/OLDynamicSpawning.OL_ProximitySpawnManager:GetActorRecord";
    inline static constexpr wchar_t fn_GetAllActorRecords[] = L"/Script/OLDynamicSpawning.OL_ProximitySpawnManager:GetAllActorRecords";
    inline static constexpr wchar_t fn_QueryActorsWithinBounds[] = L"/Script/OLDynamicSpawning.OL_ProximitySpawnManager:QueryActorsWithinBounds";
    inline static constexpr wchar_t fn_ResumeRecycling[] = L"/Script/OLDynamicSpawning.OL_ProximitySpawnManager:ResumeRecycling";
    inline static constexpr wchar_t fn_TeardownActorRecord[] = L"/Script/OLDynamicSpawning.OL_ProximitySpawnManager:TeardownActorRecord";
    inline static constexpr wchar_t field_ActiveActors[] = L"ActiveActors";
    inline static constexpr wchar_t field_ActorRecords[] = L"ActorRecords";
    inline static constexpr wchar_t field_ActorTypeSettings[] = L"ActorTypeSettings";
    inline static constexpr wchar_t field_CellSpawnStates[] = L"CellSpawnStates";
    inline static constexpr wchar_t field_RecycledRegistry[] = L"RecycledRegistry";
};

struct type_OL_ProximitySpawnManager_SaveLoadHandler
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ProximitySpawnManager_SaveLoadHandler";
};

struct type_OL_ProximitySpawningSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_ProximitySpawningSubsystem";
    inline static constexpr wchar_t field_ProximitySpawnManagers[] = L"ProximitySpawnManagers";
};

struct type_OL_RecycledActorRegistry
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_RecycledActorRegistry";
    inline static constexpr wchar_t field_ExpirationQueue[] = L"ExpirationQueue";
    inline static constexpr wchar_t field_HandleToExpirationTime[] = L"HandleToExpirationTime";
};

struct type_OL_SpatialBudgetSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_SpatialBudgetSubsystem";
    inline static constexpr wchar_t field_ActorTypeBudgetCaches[] = L"ActorTypeBudgetCaches";
    inline static constexpr wchar_t field_BudgetProviders[] = L"BudgetProviders";
};

struct type_OL_SpatialSpawnResolverSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_SpatialSpawnResolverSubsystem";
    inline static constexpr wchar_t field_ResolversByTag[] = L"ResolversByTag";
};

struct type_OL_SpawnActorHandlerWorldSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_SpawnActorHandlerWorldSubsystem";
    inline static constexpr wchar_t field_ActorSpawnHandlers[] = L"ActorSpawnHandlers";
};

struct type_OL_SpawnCondition
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_SpawnCondition";
    inline static constexpr wchar_t fn_ReceiveOnEvaluateCondition[] = L"/Script/OLDynamicSpawning.OL_SpawnCondition:ReceiveOnEvaluateCondition";
};

struct type_OL_SpawnConditionCollection
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_SpawnConditionCollection";
    inline static constexpr wchar_t field_SpawnConditions[] = L"SpawnConditions";
};

struct type_OL_SpawnConditionEvaluationContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_SpawnConditionEvaluationContext";
    inline static constexpr wchar_t field_ActorController[] = L"ActorController";
    inline static constexpr wchar_t field_ArchetypeSettings[] = L"ArchetypeSettings";
    inline static constexpr wchar_t field_SpawnLocation[] = L"SpawnLocation";
};

struct type_OL_SpawnPointResolver
{
    inline static constexpr wchar_t path[] = L"/Script/OLDynamicSpawning.OL_SpawnPointResolver";
};

}
