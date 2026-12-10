---@meta
do
--- /Script/OLLocations.OL_ExclusionZone
---@class TG.Script_OLLocations_OL_ExclusionZone
---@field Points any
---@field Transform any
local declaration = {}
end

do
--- /Script/OLLocations.OL_Location
---@class TG.Script_OLLocations_OL_Location
---@field GenStreamingDynamic any
---@field LocationAsset TG.Script_OLLocations_OL_LocationPrimaryDataAsset
---@field OnActivated any
---@field StreamingDynamic any
---@field TempActors any
---@field GetFragment fun(self: TG.Script_OLLocations_OL_Location, FragmentClassToGet: any): TG.Script_OLLocations_OL_LocationFragment
---@field GetGenStreamingDynamic fun(self: TG.Script_OLLocations_OL_Location): any
---@field GetLevel fun(self: TG.Script_OLLocations_OL_Location): any
---@field GetLocationAsset fun(self: TG.Script_OLLocations_OL_Location): TG.Script_OLLocations_OL_LocationPrimaryDataAsset
---@field GetLocationBounds fun(self: TG.Script_OLLocations_OL_Location): any
---@field GetLocationDisplayName fun(self: TG.Script_OLLocations_OL_Location): any
---@field GetLocationName fun(self: TG.Script_OLLocations_OL_Location): string
---@field GetLocationsWorldSubsystem fun(self: TG.Script_OLLocations_OL_Location): TG.Script_OLLocations_OL_LocationsWorldSubsystem
---@field GetStreamingDynamic fun(self: TG.Script_OLLocations_OL_Location): any
---@field GetTransform fun(self: TG.Script_OLLocations_OL_Location): any
---@field GetWorldPosition fun(self: TG.Script_OLLocations_OL_Location): any
---@field HasAuthority fun(self: TG.Script_OLLocations_OL_Location): boolean
---@field IsAlwaysLoaded fun(self: TG.Script_OLLocations_OL_Location): boolean
---@field IsGenLoaded fun(self: TG.Script_OLLocations_OL_Location): boolean
---@field IsLoaded fun(self: TG.Script_OLLocations_OL_Location): boolean
---@field IsPinned fun(self: TG.Script_OLLocations_OL_Location): boolean
---@field OnGenLevelLoaded fun(self: TG.Script_OLLocations_OL_Location)
---@field OnLevelLoaded fun(self: TG.Script_OLLocations_OL_Location)
local declaration = {}
end

do
--- /Script/OLLocations.OL_LocationFragment
---@class TG.Script_OLLocations_OL_LocationFragment
local declaration = {}
end

do
--- /Script/OLLocations.OL_LocationGenSource
---@class TG.Script_OLLocations_OL_LocationGenSource
local declaration = {}
end

do
--- /Script/OLLocations.OL_LocationPrimaryDataAsset
---@class TG.Script_OLLocations_OL_LocationPrimaryDataAsset
---@field AlwaysLoaded boolean
---@field Biomes any
---@field ContentLevel any
---@field DisplayName any
---@field DistanceToSimilar number
---@field Fragments any
---@field GenLevel any
---@field Level any
---@field LevelBounds any
---@field MaxAmount integer
---@field MinDistanceFromCenter number
---@field MinZ number
---@field Name string
---@field OverrideLevelBounds boolean
---@field SlopeTolerance number
---@field StreamingDistance integer
---@field Tags any
---@field TargetDistanceFromStart number
---@field Thumbnail any
---@field ThumbnailSize number
---@field UseMinDistanceFromCenter boolean
---@field UseMinZ boolean
---@field UseTargetDistanceFromStart boolean
---@field HasAnyLevel fun(self: TG.Script_OLLocations_OL_LocationPrimaryDataAsset): boolean
---@field IsMigrated fun(self: TG.Script_OLLocations_OL_LocationPrimaryDataAsset): boolean
---@field UsesSplitLevels fun(self: TG.Script_OLLocations_OL_LocationPrimaryDataAsset): boolean
local declaration = {}
end

do
--- /Script/OLLocations.OL_LocationSettings
---@class TG.Script_OLLocations_OL_LocationSettings
---@field EditorStreamingRadius number
local declaration = {}
end

do
--- /Script/OLLocations.OL_LocationTypeData
---@class TG.Script_OLLocations_OL_LocationTypeData
---@field Locations any
local declaration = {}
end

do
--- /Script/OLLocations.OL_LocationsCheatManagerExtension
---@class TG.Script_OLLocations_OL_LocationsCheatManagerExtension: TG.Script_OLCheatManagerExtensions_OL_CheatManagerExtension
---@field LoadAllLocations fun(self: TG.Script_OLLocations_OL_LocationsCheatManagerExtension)
---@field LoadClosestLocation fun(self: TG.Script_OLLocations_OL_LocationsCheatManagerExtension)
---@field TeleportToClosestLocation fun(self: TG.Script_OLLocations_OL_LocationsCheatManagerExtension)
---@field TeleportToLocation fun(self: TG.Script_OLLocations_OL_LocationsCheatManagerExtension, LocationName: string)
---@field UnloadAllLocations fun(self: TG.Script_OLLocations_OL_LocationsCheatManagerExtension)
---@field UnloadClosestLocation fun(self: TG.Script_OLLocations_OL_LocationsCheatManagerExtension)
local declaration = {}
end

do
--- /Script/OLLocations.OL_LocationsFinderContext
---@class TG.Script_OLLocations_OL_LocationsFinderContext
local declaration = {}
end

do
--- /Script/OLLocations.OL_LocationsPlacer
---@class TG.Script_OLLocations_OL_LocationsPlacer
---@field ForcePlaceLocations boolean
---@field LocationsToPlace any
local declaration = {}
end

do
--- /Script/OLLocations.OL_LocationsWorldSubsystem
---@class TG.Script_OLLocations_OL_LocationsWorldSubsystem
---@field GenSources any
---@field LoadingGenerationLocations any
---@field LoadingLocations any
---@field RegisteredLocations any
---@field Settings TG.Script_OLLocations_OL_LocationSettings
---@field AddNewLocation fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, LocationAsset: TG.Script_OLLocations_OL_LocationPrimaryDataAsset, Transform: any): TG.Script_OLLocations_OL_Location
---@field Get fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, WorldContextObject: any): TG.Script_OLLocations_OL_LocationsWorldSubsystem
---@field GetActiveLocations fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, OutLocations: any)
---@field GetAllLocations fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, OutLocations: any)
---@field GetFirstLocationFromAsset fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, LocationPrimaryDataAsset: TG.Script_OLLocations_OL_LocationPrimaryDataAsset): TG.Script_OLLocations_OL_Location
---@field GetFirstLocationOfTypeFromPosition fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, AssetId: any, Position: any): TG.Script_OLLocations_OL_Location
---@field GetLocationsByName fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, LocationName: string, OutLocations: any)
---@field GetLocationsFromAsset fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, LocationPrimaryDataAsset: TG.Script_OLLocations_OL_LocationPrimaryDataAsset, OutLocations: any)
---@field GetLocationsInBiome fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, BiomeAsset: any, OutLocations: any)
---@field GetLocationsWithTags fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, Tags: any, OutLocations: any)
---@field GetLocationsWithinRadius fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, Location: any, Radius: number, OutLocations: any)
---@field GetPendingGenerationLoadCount fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem): integer
---@field IsCloseToLocationType fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, AssetId: TG.Script_OLLocations_OL_LocationPrimaryDataAsset, Position: any, Radius: number): boolean
---@field IsIntersectingWithAnyLocation fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, Box: any): boolean
---@field PinLegacyLocations fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem): integer
---@field RemoveLocation fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem, Location: TG.Script_OLLocations_OL_Location)
---@field UnpinAllLocations fun(self: TG.Script_OLLocations_OL_LocationsWorldSubsystem)
local declaration = {}
end

do
--- /Script/OLLocations.OL_ManagedLocationComponent
---@class TG.Script_OLLocations_OL_ManagedLocationComponent
---@field Locations any
---@field LocationsSubsystem TG.Script_OLLocations_OL_LocationsWorldSubsystem
local declaration = {}
end
