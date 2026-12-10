---@meta
do
--- /Script/OLSpatialStreaming.EOL_SpatialStreamingGridType
---@class TG.Script_OLSpatialStreaming_EOL_SpatialStreamingGridType
---@field SpatialGrid2D integer
---@field Grid2D integer
---@field SpatialGrid3D integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.EOL_StreamingType
---@class TG.Script_OLSpatialStreaming_EOL_StreamingType
---@field Streaming integer
---@field Hidden integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_CellInfo
---@class TG.Script_OLSpatialStreaming_OL_CellInfo
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_CellKey
---@class TG.Script_OLSpatialStreaming_OL_CellKey
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_ObjectGridSettings
---@class TG.Script_OLSpatialStreaming_OL_ObjectGridSettings
---@field GridNames any
---@field GridObject any
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_PartitionedGridSettings
---@class TG.Script_OLSpatialStreaming_OL_PartitionedGridSettings
---@field CellSize number
---@field DebuggingColor any
---@field GridMode integer
---@field GridName any
---@field MaxRange number
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_SpatialLoadingSubsystem
---@class TG.Script_OLSpatialStreaming_OL_SpatialLoadingSubsystem
---@field RegisteredElements any
---@field Settings TG.Script_OLSpatialStreaming_OL_SpatialStreamingSettings
---@field StreamingSources any
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_SpatialStreamingComponent
---@class TG.Script_OLSpatialStreaming_OL_SpatialStreamingComponent
---@field GridName any
---@field OnStreamedDelegate any
---@field OnUnloadedDelegate any
---@field StreamingType integer
---@field OnStreamedEvent fun(self: TG.Script_OLSpatialStreaming_OL_SpatialStreamingComponent): any
---@field OnUnloadedEvent fun(self: TG.Script_OLSpatialStreaming_OL_SpatialStreamingComponent): any
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_SpatialStreamingSettings
---@class TG.Script_OLSpatialStreaming_OL_SpatialStreamingSettings
---@field GridSettings any
---@field LevelInstanceGrids any
---@field ObjectGrids any
---@field StartStreamingOnBeginPlay boolean
---@field UpdateDistance number
---@field UpdateRate integer
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_SpatialStreamingSourceComponent
---@class TG.Script_OLSpatialStreaming_OL_SpatialStreamingSourceComponent
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_SpatialStreamingTestActor
---@class TG.Script_OLSpatialStreaming_OL_SpatialStreamingTestActor
---@field StreamingComponent TG.Script_OLSpatialStreaming_OL_SpatialStreamingComponent
---@field TestMesh any
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_StreamingActorData
---@class TG.Script_OLSpatialStreaming_OL_StreamingActorData: TG.Script_OLSpatialStreaming_OL_StreamingData
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_StreamingData
---@class TG.Script_OLSpatialStreaming_OL_StreamingData
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_StreamingHandle
---@class TG.Script_OLSpatialStreaming_OL_StreamingHandle
local declaration = {}
end

do
--- /Script/OLSpatialStreaming.OL_VisibilityActorData
---@class TG.Script_OLSpatialStreaming_OL_VisibilityActorData: TG.Script_OLSpatialStreaming_OL_StreamingActorData
local declaration = {}
end
