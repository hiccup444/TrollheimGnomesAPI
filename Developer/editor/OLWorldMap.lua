---@meta
do
--- /Script/OLWorldMap.EOL_MarkerEventType
---@class TG.Script_OLWorldMap_EOL_MarkerEventType
---@field Added integer
---@field Changed integer
---@field Removed integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_FeatureLayoutContext
---@class TG.Script_OLWorldMap_OL_FeatureLayoutContext
---@field CanvasPosition any
---@field CanvasSize number
---@field MapSize number
---@field Marker TG.Script_OLWorldMap_OL_MapMarker
---@field ReferenceZoom number
---@field Zoom number
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MapManager
---@class TG.Script_OLWorldMap_OL_MapManager
---@field MapMaterial any
---@field MapMaterialInstance any
---@field MapWorldSize number
---@field Markers TG.Script_OLWorldMap_OL_MarkerArray
---@field PersistentMarkers any
---@field Resolution number
---@field AddMarker fun(self: TG.Script_OLWorldMap_OL_MapManager, Spec: TG.Script_OLWorldMap_OL_MarkerSpec): TG.Script_OLWorldMap_OL_MarkerHandle
---@field AddOnMarkerEvent fun(self: TG.Script_OLWorldMap_OL_MapManager, Delegate: any): TG.Script_OLWorldMap_OL_MarkerEventDelegateHandle
---@field FindMarker fun(self: TG.Script_OLWorldMap_OL_MapManager, Handle: TG.Script_OLWorldMap_OL_MarkerHandle, OutMarker: TG.Script_OLWorldMap_OL_MapMarker): boolean
---@field GenerateMap fun(self: TG.Script_OLWorldMap_OL_MapManager)
---@field GetActiveTags fun(self: TG.Script_OLWorldMap_OL_MapManager): any
---@field GetMapBounds fun(self: TG.Script_OLWorldMap_OL_MapManager): any
---@field GetMapMaterial fun(self: TG.Script_OLWorldMap_OL_MapManager): any
---@field GetMapSize fun(self: TG.Script_OLWorldMap_OL_MapManager): number
---@field GetMarkerArchetypes fun(self: TG.Script_OLWorldMap_OL_MapManager): any
---@field GetMarkerCount fun(self: TG.Script_OLWorldMap_OL_MapManager): integer
---@field GetMarkers fun(self: TG.Script_OLWorldMap_OL_MapManager): any
---@field GetPixelSize fun(self: TG.Script_OLWorldMap_OL_MapManager): number
---@field GetResolution fun(self: TG.Script_OLWorldMap_OL_MapManager): number
---@field GetTexturePositionFromUVPosition fun(self: TG.Script_OLWorldMap_OL_MapManager, UVPosition: any): any
---@field GetTexturePositionFromWorldLocation fun(self: TG.Script_OLWorldMap_OL_MapManager, WorldLocation: any): any
---@field GetUVPositionFromWorldLocation fun(self: TG.Script_OLWorldMap_OL_MapManager, WorldLocation: any): any
---@field HasMarker fun(self: TG.Script_OLWorldMap_OL_MapManager, Handle: TG.Script_OLWorldMap_OL_MarkerHandle): boolean
---@field IsGenerated fun(self: TG.Script_OLWorldMap_OL_MapManager): boolean
---@field RemoveMarker fun(self: TG.Script_OLWorldMap_OL_MapManager, Handle: TG.Script_OLWorldMap_OL_MarkerHandle): boolean
---@field RemoveOnMarkerEvent fun(self: TG.Script_OLWorldMap_OL_MapManager, DelegateHandle: TG.Script_OLWorldMap_OL_MarkerEventDelegateHandle)
---@field UpdateMarkerLocation fun(self: TG.Script_OLWorldMap_OL_MapManager, Handle: TG.Script_OLWorldMap_OL_MarkerHandle, NewWorldLocation: any)
---@field UpdateMarkerRotation fun(self: TG.Script_OLWorldMap_OL_MapManager, Handle: TG.Script_OLWorldMap_OL_MarkerHandle, NewRotation: any)
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MapMarker
---@class TG.Script_OLWorldMap_OL_MapMarker
---@field Archetype TG.Script_OLWorldMap_OL_MarkerArchetype
---@field CategoryTag any
---@field DisplayName any
---@field Features any
---@field Handle TG.Script_OLWorldMap_OL_MarkerHandle
---@field Location any
---@field Payloads any
---@field Rotation any
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MapUserComponent
---@class TG.Script_OLWorldMap_OL_MapUserComponent
---@field MapStack any
---@field AddMapToStack fun(self: TG.Script_OLWorldMap_OL_MapUserComponent, Manager: TG.Script_OLWorldMap_OL_MapManager)
---@field AddOnTopMapChangedDynamic fun(self: TG.Script_OLWorldMap_OL_MapUserComponent, Delegate: any)
---@field GetStackSize fun(self: TG.Script_OLWorldMap_OL_MapUserComponent): integer
---@field GetTopMap fun(self: TG.Script_OLWorldMap_OL_MapUserComponent): TG.Script_OLWorldMap_OL_MapManager
---@field IsMapOnStack fun(self: TG.Script_OLWorldMap_OL_MapUserComponent, Manager: TG.Script_OLWorldMap_OL_MapManager): boolean
---@field RemoveMapFromStack fun(self: TG.Script_OLWorldMap_OL_MapUserComponent, Manager: TG.Script_OLWorldMap_OL_MapManager)
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MarkerArchetype
---@class TG.Script_OLWorldMap_OL_MarkerArchetype
---@field CategoryTag any
---@field DisplayName any
---@field Features any
---@field SortOrder integer
---@field bDebugMode boolean
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MarkerArray
---@class TG.Script_OLWorldMap_OL_MarkerArray
---@field HandleToIndex any
---@field Items any
---@field OwningManager any
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MarkerEventDelegateHandle
---@class TG.Script_OLWorldMap_OL_MarkerEventDelegateHandle
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MarkerFeature
---@class TG.Script_OLWorldMap_OL_MarkerFeature
---@field Handle TG.Script_OLWorldMap_OL_MarkerHandle
---@field MarkerWidget any
---@field OwnedWidgets any
---@field ReceiveHoverChanged fun(self: TG.Script_OLWorldMap_OL_MarkerFeature, Hovered: boolean, Marker: TG.Script_OLWorldMap_OL_MapMarker)
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MarkerFeature_VisibilityBase
---@class TG.Script_OLWorldMap_OL_MarkerFeature_VisibilityBase: TG.Script_OLWorldMap_OL_MarkerFeature
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MarkerHandle
---@class TG.Script_OLWorldMap_OL_MarkerHandle
---@field ID integer
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MarkerRegistrarComponent
---@class TG.Script_OLWorldMap_OL_MarkerRegistrarComponent
---@field AutoRegisterMarker boolean
---@field CachedManager any
---@field MarkerCategory any
---@field RemoveOnEndPlay boolean
---@field GetActiveHandle fun(self: TG.Script_OLWorldMap_OL_MarkerRegistrarComponent): TG.Script_OLWorldMap_OL_MarkerHandle
---@field HasActiveHandle fun(self: TG.Script_OLWorldMap_OL_MarkerRegistrarComponent): boolean
---@field Register fun(self: TG.Script_OLWorldMap_OL_MarkerRegistrarComponent, RequestData: TG.Script_OLWorldMap_OL_RequestNewMarkerData): TG.Script_OLWorldMap_OL_MarkerHandle
---@field RegisterFromDefaults fun(self: TG.Script_OLWorldMap_OL_MarkerRegistrarComponent): TG.Script_OLWorldMap_OL_MarkerHandle
---@field TryReconnect fun(self: TG.Script_OLWorldMap_OL_MarkerRegistrarComponent, ExistingHandle: TG.Script_OLWorldMap_OL_MarkerHandle): boolean
---@field Unregister fun(self: TG.Script_OLWorldMap_OL_MarkerRegistrarComponent)
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MarkerSpec
---@class TG.Script_OLWorldMap_OL_MarkerSpec
---@field ArchetypeTag any
---@field DisplayName any
---@field IsPersistent boolean
---@field Payloads any
---@field PreferredHandle TG.Script_OLWorldMap_OL_MarkerHandle
---@field Transform any
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MarkerWidget
---@class TG.Script_OLWorldMap_OL_MarkerWidget
---@field AttachedFeatures any
---@field FeaturesCanvas any
---@field Manager any
---@field Slots any
---@field ApplyMarkerChange fun(self: TG.Script_OLWorldMap_OL_MarkerWidget, Marker: TG.Script_OLWorldMap_OL_MapMarker)
---@field DispatchLayout fun(self: TG.Script_OLWorldMap_OL_MarkerWidget, Context: TG.Script_OLWorldMap_OL_FeatureLayoutContext)
---@field GetAttachedFeatures fun(self: TG.Script_OLWorldMap_OL_MarkerWidget): any
---@field GetMarker fun(self: TG.Script_OLWorldMap_OL_MarkerWidget): TG.Script_OLWorldMap_OL_MapMarker
---@field InitializeFromMarker fun(self: TG.Script_OLWorldMap_OL_MarkerWidget, Marker: TG.Script_OLWorldMap_OL_MapMarker, Manager: TG.Script_OLWorldMap_OL_MapManager)
---@field SetOverrideShowing fun(self: TG.Script_OLWorldMap_OL_MarkerWidget, bInOverrideShowing: boolean)
---@field Teardown fun(self: TG.Script_OLWorldMap_OL_MarkerWidget)
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_MarkersBlueprintFunctionLibrary
---@class TG.Script_OLWorldMap_OL_MarkersBlueprintFunctionLibrary
---@field IsEqualHandle fun(self: TG.Script_OLWorldMap_OL_MarkersBlueprintFunctionLibrary, A: TG.Script_OLWorldMap_OL_MarkerHandle, B: TG.Script_OLWorldMap_OL_MarkerHandle): boolean
local declaration = {}
end

do
--- /Script/OLWorldMap.OL_RequestNewMarkerData
---@class TG.Script_OLWorldMap_OL_RequestNewMarkerData
---@field DisplayName any
---@field ExistingHandle TG.Script_OLWorldMap_OL_MarkerHandle
---@field IsPersistent boolean
---@field Location any
---@field Manager TG.Script_OLWorldMap_OL_MapManager
---@field MarkerArchetypeTag any
---@field Payloads any
---@field Rotation any
local declaration = {}
end
