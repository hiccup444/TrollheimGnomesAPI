---@meta
do
--- /Script/OLSpatialPoints.OL_SpatialPoint
---@class TG.Script_OLSpatialPoints_OL_SpatialPoint
local declaration = {}
end

do
--- /Script/OLSpatialPoints.OL_SpatialPointActor
---@class TG.Script_OLSpatialPoints_OL_SpatialPointActor
---@field BoxComponent any
---@field PointTags any
local declaration = {}
end

do
--- /Script/OLSpatialPoints.OL_SpatialPointHandle
---@class TG.Script_OLSpatialPoints_OL_SpatialPointHandle
local declaration = {}
end

do
--- /Script/OLSpatialPoints.OL_SpatialPointsWorldSubsystem
---@class TG.Script_OLSpatialPoints_OL_SpatialPointsWorldSubsystem
---@field AddSpatialPoint fun(self: TG.Script_OLSpatialPoints_OL_SpatialPointsWorldSubsystem, Bounds: any, Tags: any): TG.Script_OLSpatialPoints_OL_SpatialPointHandle
---@field QuerySpatialPointWithTags fun(self: TG.Script_OLSpatialPoints_OL_SpatialPointsWorldSubsystem, QueryBounds: any, RequiredTags: any, OutPoints: any)
---@field QuerySpatialPoints fun(self: TG.Script_OLSpatialPoints_OL_SpatialPointsWorldSubsystem, QueryBounds: any, OutHandles: any)
---@field RemoveSpatialPoint fun(self: TG.Script_OLSpatialPoints_OL_SpatialPointsWorldSubsystem, NodeHandle: TG.Script_OLSpatialPoints_OL_SpatialPointHandle)
local declaration = {}
end
