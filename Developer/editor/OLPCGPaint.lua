---@meta
do
--- /Script/OLPCGPaint.EOL_PCGPaintPlacementMode
---@class TG.Script_OLPCGPaint_EOL_PCGPaintPlacementMode
---@field SavedPlacement integer
---@field ReprojectOnSpawn integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLPCGPaint.EOL_PCGPaintSurfaces
---@class TG.Script_OLPCGPaint_EOL_PCGPaintSurfaces
---@field VoxelOnly integer
---@field StaticMeshesOnly integer
---@field Both integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLPCGPaint.OL_PCGPaintDab
---@class TG.Script_OLPCGPaint_OL_PCGPaintDab
---@field Depth number
---@field Falloff number
---@field Normal any
---@field Position any
---@field Radius number
---@field bErase boolean
---@field bStaticMeshSurface boolean
local declaration = {}
end

do
--- /Script/OLPCGPaint.OL_PCGPaintField
---@class TG.Script_OLPCGPaint_OL_PCGPaintField
---@field BrushDepth number
---@field BrushFalloff number
---@field BrushRadius number
---@field FieldBounds any
---@field GraphSpawnerTemplate any
---@field KeepPercentage number
---@field MaxReprojectionDistance number
---@field OffsetMax any
---@field OffsetMin any
---@field PCGComponent any
---@field PaintGraph any
---@field PaintSurfaces integer
---@field PlacementMode integer
---@field RandomSeed integer
---@field RotationMax any
---@field RotationMin any
---@field RuntimeGraph any
---@field RuntimeLayer any
---@field RuntimeLayerStack any
---@field RuntimeTimeoutSeconds number
---@field SavedPlacements any
---@field ScaleMax any
---@field ScaleMin any
---@field SpawnerTemplate any
---@field Status string
---@field VoxelWorld any
---@field bAlignToSurface boolean
---@field bAutoReprojectOnBeginPlay boolean
---@field bHasSavedPlacements boolean
---@field bUniformScale boolean
---@field GetPaintResources fun(self: TG.Script_OLPCGPaint_OL_PCGPaintField): TG.Script_OLPCGPaint_OL_PCGPaintResources
---@field OnRuntimeGenerated fun(self: TG.Script_OLPCGPaint_OL_PCGPaintField, GeneratedComponent: any)
---@field ReprojectAtRuntime fun(self: TG.Script_OLPCGPaint_OL_PCGPaintField): boolean
local declaration = {}
end

do
--- /Script/OLPCGPaint.OL_PCGPaintMask
---@class TG.Script_OLPCGPaint_OL_PCGPaintMask
---@field CellSize number
---@field SampleCount integer
---@field Tiles any
local declaration = {}
end

do
--- /Script/OLPCGPaint.OL_PCGPaintMaskSample
---@class TG.Script_OLPCGPaint_OL_PCGPaintMaskSample
---@field Coverage integer
---@field Depth number
---@field Normal any
---@field Position any
local declaration = {}
end

do
--- /Script/OLPCGPaint.OL_PCGPaintMaskTile
---@class TG.Script_OLPCGPaint_OL_PCGPaintMaskTile
---@field Samples any
local declaration = {}
end

do
--- /Script/OLPCGPaint.OL_PCGPaintPlacement
---@class TG.Script_OLPCGPaint_OL_PCGPaintPlacement
---@field LocalNormal any
---@field LocalTransform any
---@field Mesh any
---@field Seed integer
---@field bStaticMeshSurface boolean
local declaration = {}
end

do
--- /Script/OLPCGPaint.OL_PCGPaintProjectionFilter
---@class TG.Script_OLPCGPaint_OL_PCGPaintProjectionFilter
local declaration = {}
end

do
--- /Script/OLPCGPaint.OL_PCGPaintResource
---@class TG.Script_OLPCGPaint_OL_PCGPaintResource
---@field Mesh any
---@field Weight number
---@field bAlignToSurface boolean
local declaration = {}
end

do
--- /Script/OLPCGPaint.OL_PCGPaintResources
---@class TG.Script_OLPCGPaint_OL_PCGPaintResources
---@field Entries any
---@field Spacing number
---@field bUsePerResourceAlignment boolean
local declaration = {}
end

do
--- /Script/OLPCGPaint.OL_PCGPaintSampler
---@class TG.Script_OLPCGPaint_OL_PCGPaintSampler
local declaration = {}
end

do
--- /Script/OLPCGPaint.OL_PCGPaintSavedPoints
---@class TG.Script_OLPCGPaint_OL_PCGPaintSavedPoints
local declaration = {}
end
