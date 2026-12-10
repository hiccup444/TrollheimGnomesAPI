---@meta
do
--- /Script/OLPlayerStart.OL_PlayerStart
---@class TG.Script_OLPlayerStart_OL_PlayerStart
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_PlayerStartSubsystem
---@class TG.Script_OLPlayerStart_OL_PlayerStartSubsystem
---@field PlayerStarts any
---@field AddPlayerStart fun(self: TG.Script_OLPlayerStart_OL_PlayerStartSubsystem, PlayerStart: any)
---@field CanSpawn fun(self: TG.Script_OLPlayerStart_OL_PlayerStartSubsystem): boolean
---@field GetAverageSpawnLocation fun(self: TG.Script_OLPlayerStart_OL_PlayerStartSubsystem): any
---@field GetPlayerStarts fun(self: TG.Script_OLPlayerStart_OL_PlayerStartSubsystem): any
---@field GetRandomPlayerStart fun(self: TG.Script_OLPlayerStart_OL_PlayerStartSubsystem): any
---@field GetRandomPlayerStartWithTag fun(self: TG.Script_OLPlayerStart_OL_PlayerStartSubsystem, Tag: any): any
---@field GetStartPOILocation fun(self: TG.Script_OLPlayerStart_OL_PlayerStartSubsystem, WorldContextObject: any): any
---@field GetStartPointLocationOutsideOfCave fun(self: TG.Script_OLPlayerStart_OL_PlayerStartSubsystem): any
---@field HasAnyPlayerStarts fun(self: TG.Script_OLPlayerStart_OL_PlayerStartSubsystem): boolean
---@field IsSimulatingSpawnFlow fun(self: TG.Script_OLPlayerStart_OL_PlayerStartSubsystem): boolean
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_PlayerStart_SpawnPointProvider
---@class TG.Script_OLPlayerStart_OL_PlayerStart_SpawnPointProvider: TG.Script_OLPlayerStart_OL_SpawnPointProvider
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_SpawnPointBlueprintFunctionLibrary
---@class TG.Script_OLPlayerStart_OL_SpawnPointBlueprintFunctionLibrary
---@field GetEntryReferenceIdentity fun(self: TG.Script_OLPlayerStart_OL_SpawnPointBlueprintFunctionLibrary, Entry: TG.Script_OLPlayerStart_OL_SpawnPointEntry): any
---@field GetSpawnPointDataAsset fun(self: TG.Script_OLPlayerStart_OL_SpawnPointBlueprintFunctionLibrary, SpawnPointTag: any): TG.Script_OLPlayerStart_OL_SpawnPointPrimaryDataAsset
---@field ResolveEntry fun(self: TG.Script_OLPlayerStart_OL_SpawnPointBlueprintFunctionLibrary, WorldContextObject: any, Entry: TG.Script_OLPlayerStart_OL_SpawnPointEntry): TG.Script_OLPlayerStart_OL_SpawnPointComponent
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_SpawnPointComponent
---@class TG.Script_OLPlayerStart_OL_SpawnPointComponent
---@field DefaultSpawnPointTag any
---@field OnStateChanged any
---@field PersistentReference TG.Script_OLPersistentReferences_OL_PersistentReference
---@field SpawnPointProviderClass any
---@field SpawnPointProviderInstance TG.Script_OLPlayerStart_OL_SpawnPointProvider
---@field SpawnPointState TG.Script_OLPlayerStart_OL_SpawnPointState
---@field AddSpawnPoint fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent)
---@field ConsumeSpawnPointCharge fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent)
---@field GetReferenceIdentity fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent): any
---@field GetSpawnPoint fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent): any
---@field GetSpawnPointOwner fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent): TG.Script_OLPlayerStart_OL_SpawnPointOwner
---@field GetSpawnPointTag fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent): any
---@field IsAvailableForIdentity fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent, Identity: TG.Script_OLPlayerStart_OL_SpawnPointOwner): boolean
---@field IsRegisteredSpawnPoint fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent): boolean
---@field OnRep_SpawnPointState fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent)
---@field PublishPersistentReference fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent, Reference: any, Map: any): boolean
---@field RemoveSpawnPoint fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent)
---@field SetSpawnPointName fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent, NewName: any)
---@field SetSpawnPointOwner fun(self: TG.Script_OLPlayerStart_OL_SpawnPointComponent, NewOwner: TG.Script_OLPlayerStart_OL_SpawnPointOwner): boolean
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_SpawnPointEntry
---@class TG.Script_OLPlayerStart_OL_SpawnPointEntry
---@field ActorClass any
---@field Map any
---@field PersistentReference TG.Script_OLPersistentReferences_OL_PersistentReference
---@field SpawnPointState TG.Script_OLPlayerStart_OL_SpawnPointState
---@field SpawnPointTag any
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_SpawnPointList
---@class TG.Script_OLPlayerStart_OL_SpawnPointList
---@field Entries any
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_SpawnPointOwner
---@class TG.Script_OLPlayerStart_OL_SpawnPointOwner: TG.Script_OLCommonMultiplayer_OL_ReplicatedObject
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_SpawnPointPrimaryDataAsset
---@class TG.Script_OLPlayerStart_OL_SpawnPointPrimaryDataAsset
---@field DisplayName any
---@field HasRespawnAmount boolean
---@field RespawnAmount integer
---@field SpawnPointTag any
---@field Thumbnail any
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_SpawnPointProvider
---@class TG.Script_OLPlayerStart_OL_SpawnPointProvider
---@field SpawnPointComponent any
---@field GetSpawnPoint fun(self: TG.Script_OLPlayerStart_OL_SpawnPointProvider): any
---@field K2_OnGetSpawnPoint fun(self: TG.Script_OLPlayerStart_OL_SpawnPointProvider): any
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_SpawnPointProviderActor
---@class TG.Script_OLPlayerStart_OL_SpawnPointProviderActor
---@field Root any
---@field SpawnPointComponent TG.Script_OLPlayerStart_OL_SpawnPointComponent
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_SpawnPointRegistryComponent
---@class TG.Script_OLPlayerStart_OL_SpawnPointRegistryComponent
---@field ReferenceObservations any
---@field SpawnPointList TG.Script_OLPlayerStart_OL_SpawnPointList
---@field GetSpawnPointList fun(self: TG.Script_OLPlayerStart_OL_SpawnPointRegistryComponent): any
---@field ListenForSpawnPointListUpdates fun(self: TG.Script_OLPlayerStart_OL_SpawnPointRegistryComponent, Listener: any)
---@field OnReferenceAvailabilityChanged fun(self: TG.Script_OLPlayerStart_OL_SpawnPointRegistryComponent)
---@field StopListeningForSpawnPointListUpdates fun(self: TG.Script_OLPlayerStart_OL_SpawnPointRegistryComponent, Listener: any)
local declaration = {}
end

do
--- /Script/OLPlayerStart.OL_SpawnPointState
---@class TG.Script_OLPlayerStart_OL_SpawnPointState
---@field Charges integer
---@field Location any
---@field Name any
---@field Owner TG.Script_OLPlayerStart_OL_SpawnPointOwner
---@field bInitialized boolean
local declaration = {}
end
