---@meta
do
--- /Script/OLGridQuery.IntArray
---@class TG.Script_OLGridQuery_IntArray
---@field Array any
local declaration = {}
end

do
--- /Script/OLGridQuery.OL_GridInstanceComponent
---@class TG.Script_OLGridQuery_OL_GridInstanceComponent
---@field AutoMove boolean
---@field AutoRegisterInstance boolean
---@field GridQueryManager TG.Script_OLGridQuery_OL_GridQueryManager
---@field GridQuerySubsystem TG.Script_OLGridQuery_OL_GridQuerySubsystem
---@field GridTag any
---@field MoveUpdateThreshold number
---@field OverrideComponent any
---@field OverrideSocketName any
---@field PredefinedExtents any
---@field GetBoundingBox fun(self: TG.Script_OLGridQuery_OL_GridInstanceComponent): any
---@field GetInstanceTransform fun(self: TG.Script_OLGridQuery_OL_GridInstanceComponent): any
---@field MoveInstance fun(self: TG.Script_OLGridQuery_OL_GridInstanceComponent)
---@field RegisterInstance fun(self: TG.Script_OLGridQuery_OL_GridInstanceComponent, OptionalOwner: any)
---@field SetOverrideComponentAndReregister fun(self: TG.Script_OLGridQuery_OL_GridInstanceComponent, InOverrideComponent: any)
---@field UnregisterInstance fun(self: TG.Script_OLGridQuery_OL_GridInstanceComponent)
local declaration = {}
end

do
--- /Script/OLGridQuery.OL_GridQueryDebugFunctionLibrary
---@class TG.Script_OLGridQuery_OL_GridQueryDebugFunctionLibrary
local declaration = {}
end

do
--- /Script/OLGridQuery.OL_GridQueryFunctionLibrary
---@class TG.Script_OLGridQuery_OL_GridQueryFunctionLibrary
---@field ConvertToActorArray fun(self: TG.Script_OLGridQuery_OL_GridQueryFunctionLibrary, WorldObjectContext: any, InQueryItems: any): any
local declaration = {}
end

do
--- /Script/OLGridQuery.OL_GridQueryItem
---@class TG.Script_OLGridQuery_OL_GridQueryItem
---@field BoundingBox any
---@field ClassType any
---@field InstanceIndex integer
---@field ManagerID integer
local declaration = {}
end

do
--- /Script/OLGridQuery.OL_GridQueryManager
---@class TG.Script_OLGridQuery_OL_GridQueryManager
---@field Owner any
---@field AddInstance fun(self: TG.Script_OLGridQuery_OL_GridQueryManager, InBounds: any, InstanceIndex: integer): TG.Script_OLGridQuery_OL_GridQueryItem
---@field GetManagerID fun(self: TG.Script_OLGridQuery_OL_GridQueryManager): integer
---@field GetOwner fun(self: TG.Script_OLGridQuery_OL_GridQueryManager): any
---@field IsOfType fun(self: TG.Script_OLGridQuery_OL_GridQueryManager, InObject: any): boolean
---@field Move fun(self: TG.Script_OLGridQuery_OL_GridQueryManager, OldItem: TG.Script_OLGridQuery_OL_GridQueryItem, NewItem: TG.Script_OLGridQuery_OL_GridQueryItem, OldBounds: any, NewBounds: any): boolean
---@field RemoveInstance fun(self: TG.Script_OLGridQuery_OL_GridQueryManager, InBounds: any, InstanceId: integer)
local declaration = {}
end

do
--- /Script/OLGridQuery.OL_GridQuerySubsystem
---@class TG.Script_OLGridQuery_OL_GridQuerySubsystem
---@field Managers any
---@field AddNewManager fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, Owner: any, ManagerClass: any, GridTag: any): TG.Script_OLGridQuery_OL_GridQueryManager
---@field FilterByAABBDistance fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, OutResults: any, QueryBox: any, FilterDistance: number)
---@field FilterByAnisotropicAngle fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, OutResults: any, CameraLocation: any, CameraRotation: any, PitchHalfDeg: number, YawHalfDeg: number)
---@field FilterByClassType fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, OutResults: any, InParentType: any)
---@field FilterByDistance fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, World: any, OutResults: any, FromLocation: any, FilterDistance: number)
---@field GetManager fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, ManagerID: integer): TG.Script_OLGridQuery_OL_GridQueryManager
---@field QueryAll fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, QueryBox: any, OutResults: any, OptionalFilterDistance: number, IgnoredGrids: any, UseAABBFiltering: boolean)
---@field QueryAllGetActors fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, QueryBox: any, OutResults: any, OptionalFilterDistance: number, IgnoredGrids: any)
---@field QueryByClassGetActors fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, QueryBox: any, OutActors: any, ClassesFilter: any, GridTag: any, OptionalFilterDistance: number, UseAABBFiltering: boolean)
---@field QueryByTag fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, QueryBox: any, OutResults: any, GridTag: any, OptionalFilterDistance: number, UseAABBFiltering: boolean)
---@field QueryByTagGetActors fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, QueryBox: any, OutResults: any, GridTag: any, OptionalFilterDistance: number, UseAABBFiltering: boolean)
---@field QueryByTagGetStaticMeshComponent fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, QueryBox: any, OutResults: any, GridTag: any, OptionalFilterDistance: number, UseAABBFiltering: boolean)
---@field QueryByTags fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, QueryBox: any, OutResults: any, GridTags: any, OptionalFilterDistance: number, UseAABBFiltering: boolean)
---@field RemoveManager fun(self: TG.Script_OLGridQuery_OL_GridQuerySubsystem, Manager: TG.Script_OLGridQuery_OL_GridQueryManager)
local declaration = {}
end
