---@meta
do
--- /Script/OLDynamicSpawning.EOL_BudgetResolutionState
---@class TG.Script_OLDynamicSpawning_EOL_BudgetResolutionState
---@field Unresolved integer
---@field Resolving integer
---@field Resolved integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.ExpirationEntry
---@class TG.Script_OLDynamicSpawning_ExpirationEntry
---@field ExpireTime number
---@field Handle TG.Script_OLDynamicSpawning_OL_ActorRecordHandle
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorArchetypeSettings
---@class TG.Script_OLDynamicSpawning_OL_ActorArchetypeSettings
---@field ActorTypeSettings TG.Script_OLDynamicSpawning_OL_ActorTypeSettings
---@field BudgetScalers any
---@field CanRespawn boolean
---@field RespawnTime integer
---@field SpawnConditions any
---@field SpawnHandler any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorBudgetProvider
---@class TG.Script_OLDynamicSpawning_OL_ActorBudgetProvider
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorGridBlueprintFunctionLibrary
---@class TG.Script_OLDynamicSpawning_OL_ActorGridBlueprintFunctionLibrary
---@field GetCellSampleRadius fun(self: TG.Script_OLDynamicSpawning_OL_ActorGridBlueprintFunctionLibrary): integer
---@field GetCellSize fun(self: TG.Script_OLDynamicSpawning_OL_ActorGridBlueprintFunctionLibrary): integer
---@field GetGridCoordinatesForLocation fun(self: TG.Script_OLDynamicSpawning_OL_ActorGridBlueprintFunctionLibrary, Location: any): any
---@field GetLocationCountInCell fun(self: TG.Script_OLDynamicSpawning_OL_ActorGridBlueprintFunctionLibrary, GridCoordinates: any, Locations: any): integer
---@field GetLocationForGridCoordinates fun(self: TG.Script_OLDynamicSpawning_OL_ActorGridBlueprintFunctionLibrary, GridCoordinates: any): any
---@field MakeCellBoundsForGridCoordinates fun(self: TG.Script_OLDynamicSpawning_OL_ActorGridBlueprintFunctionLibrary, GridCoordinates: any): any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorPopulationSettings
---@class TG.Script_OLDynamicSpawning_OL_ActorPopulationSettings
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorRecord
---@class TG.Script_OLDynamicSpawning_OL_ActorRecord
---@field ActorName string
---@field BudgetEntryHandle TG.Script_OLDynamicSpawning_OL_BudgetEntryHandle
---@field HomeLocation any
---@field LastKnownBounds any
---@field SaveLoadObject TG.Script_OLSaveLoad_OL_ActorSaveLoadObject
---@field SpawnedActor any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorRecordComponent
---@class TG.Script_OLDynamicSpawning_OL_ActorRecordComponent
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorRecordData
---@class TG.Script_OLDynamicSpawning_OL_ActorRecordData
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorRecordHandle
---@class TG.Script_OLDynamicSpawning_OL_ActorRecordHandle
---@field Value integer
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorSpawnHandler
---@class TG.Script_OLDynamicSpawning_OL_ActorSpawnHandler
---@field ReceiveActorSpawned fun(self: TG.Script_OLDynamicSpawning_OL_ActorSpawnHandler, OriginalRequest: TG.Script_OLDynamicSpawning_OL_ActorSpawnRequest, SpawnedActor: any)
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorSpawnRequest
---@class TG.Script_OLDynamicSpawning_OL_ActorSpawnRequest
---@field ActorArchetypeSettings TG.Script_OLDynamicSpawning_OL_ActorArchetypeSettings
---@field BudgetEntry TG.Script_OLDynamicSpawning_OL_CellBudgetListEntry
---@field BudgetEntryHandle TG.Script_OLDynamicSpawning_OL_BudgetEntryHandle
---@field SpawnLocation any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorStreamingSettings
---@class TG.Script_OLDynamicSpawning_OL_ActorStreamingSettings
---@field CullDistance number
---@field SpawnDistance number
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ActorTypeSettings
---@class TG.Script_OLDynamicSpawning_OL_ActorTypeSettings
---@field Enabled boolean
---@field StreamingSettings TG.Script_OLDynamicSpawning_OL_ActorStreamingSettings
---@field Tag any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ArchetypeBudgetCache
---@class TG.Script_OLDynamicSpawning_OL_ArchetypeBudgetCache
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ArchetypeHandle
---@class TG.Script_OLDynamicSpawning_OL_ArchetypeHandle
---@field ArchetypeGuid any
---@field ArchetypeHash integer
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_BudgetEntryHandle
---@class TG.Script_OLDynamicSpawning_OL_BudgetEntryHandle
---@field ArchetypeHandle TG.Script_OLDynamicSpawning_OL_ArchetypeHandle
---@field CellCoordinates any
---@field ProviderTag any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_BudgetScaleContext
---@class TG.Script_OLDynamicSpawning_OL_BudgetScaleContext
---@field ActorTypeSettings any
---@field ArchetypeSettings any
---@field Cell any
---@field PlayersInCell integer
---@field TotalPlayers integer
---@field World any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_BudgetScaler
---@class TG.Script_OLDynamicSpawning_OL_BudgetScaler
---@field ReceiveOnGetScale fun(self: TG.Script_OLDynamicSpawning_OL_BudgetScaler, Context: TG.Script_OLDynamicSpawning_OL_BudgetScaleContext): number
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_CellBudget
---@class TG.Script_OLDynamicSpawning_OL_CellBudget
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_CellBudgetList
---@class TG.Script_OLDynamicSpawning_OL_CellBudgetList
---@field Entries any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_CellBudgetListEntry
---@class TG.Script_OLDynamicSpawning_OL_CellBudgetListEntry
---@field ActorArchetypeSettings any
---@field MaxBudget integer
---@field Payload any
---@field RemainingBudget integer
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_CellBudgetResolutionRequest
---@class TG.Script_OLDynamicSpawning_OL_CellBudgetResolutionRequest
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_CellSpawnState
---@class TG.Script_OLDynamicSpawning_OL_CellSpawnState
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_DynamicSpawningBlueprintFunctionLibrary
---@class TG.Script_OLDynamicSpawning_OL_DynamicSpawningBlueprintFunctionLibrary
---@field RequestActorTeardown fun(self: TG.Script_OLDynamicSpawning_OL_DynamicSpawningBlueprintFunctionLibrary, Actor: any)
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_PopulatorArchetypeEntry
---@class TG.Script_OLDynamicSpawning_OL_PopulatorArchetypeEntry
---@field ArchetypeHandle TG.Script_OLDynamicSpawning_OL_ArchetypeHandle
---@field ArchetypeSettings any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ProximitySpawnManager
---@class TG.Script_OLDynamicSpawning_OL_ProximitySpawnManager
---@field ActiveActors any
---@field ActorRecords any
---@field ActorTypeSettings TG.Script_OLDynamicSpawning_OL_ActorTypeSettings
---@field CellSpawnStates any
---@field RecycledRegistry TG.Script_OLDynamicSpawning_OL_RecycledActorRegistry
---@field GetActorRecord fun(self: TG.Script_OLDynamicSpawning_OL_ProximitySpawnManager, RecordKey: TG.Script_OLDynamicSpawning_OL_ActorRecordHandle, OutRecord: TG.Script_OLDynamicSpawning_OL_ActorRecord): boolean
---@field GetAllActorRecords fun(self: TG.Script_OLDynamicSpawning_OL_ProximitySpawnManager): any
---@field QueryActorsWithinBounds fun(self: TG.Script_OLDynamicSpawning_OL_ProximitySpawnManager, QueryBounds: any, OutActorRecords: any)
---@field ResumeRecycling fun(self: TG.Script_OLDynamicSpawning_OL_ProximitySpawnManager)
---@field TeardownActorRecord fun(self: TG.Script_OLDynamicSpawning_OL_ProximitySpawnManager, RecordKey: TG.Script_OLDynamicSpawning_OL_ActorRecordHandle)
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ProximitySpawnManager_SaveLoadHandler
---@class TG.Script_OLDynamicSpawning_OL_ProximitySpawnManager_SaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_ProximitySpawningSubsystem
---@class TG.Script_OLDynamicSpawning_OL_ProximitySpawningSubsystem
---@field ProximitySpawnManagers any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_RecycledActorRegistry
---@class TG.Script_OLDynamicSpawning_OL_RecycledActorRegistry
---@field ExpirationQueue any
---@field HandleToExpirationTime any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_SpatialBudgetSubsystem
---@class TG.Script_OLDynamicSpawning_OL_SpatialBudgetSubsystem
---@field ActorTypeBudgetCaches any
---@field BudgetProviders any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_SpatialSpawnResolverSubsystem
---@class TG.Script_OLDynamicSpawning_OL_SpatialSpawnResolverSubsystem
---@field ResolversByTag any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_SpawnActorHandlerWorldSubsystem
---@class TG.Script_OLDynamicSpawning_OL_SpawnActorHandlerWorldSubsystem
---@field ActorSpawnHandlers any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_SpawnCondition
---@class TG.Script_OLDynamicSpawning_OL_SpawnCondition
---@field ReceiveOnEvaluateCondition fun(self: TG.Script_OLDynamicSpawning_OL_SpawnCondition, EvaluationContext: TG.Script_OLDynamicSpawning_OL_SpawnConditionEvaluationContext): boolean
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_SpawnConditionCollection
---@class TG.Script_OLDynamicSpawning_OL_SpawnConditionCollection: TG.Script_OLDynamicSpawning_OL_SpawnCondition
---@field SpawnConditions any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_SpawnConditionEvaluationContext
---@class TG.Script_OLDynamicSpawning_OL_SpawnConditionEvaluationContext
---@field ActorController TG.Script_OLDynamicSpawning_OL_ProximitySpawnManager
---@field ArchetypeSettings TG.Script_OLDynamicSpawning_OL_ActorArchetypeSettings
---@field SpawnLocation any
local declaration = {}
end

do
--- /Script/OLDynamicSpawning.OL_SpawnPointResolver
---@class TG.Script_OLDynamicSpawning_OL_SpawnPointResolver
local declaration = {}
end
