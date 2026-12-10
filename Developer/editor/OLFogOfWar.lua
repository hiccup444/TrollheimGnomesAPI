---@meta
do
--- /Script/OLFogOfWar.OL_FogOfWarBuffer
---@class TG.Script_OLFogOfWar_OL_FogOfWarBuffer
local declaration = {}
end

do
--- /Script/OLFogOfWar.OL_FogOfWarGenSource
---@class TG.Script_OLFogOfWar_OL_FogOfWarGenSource
---@field DistanceForUpdate number
---@field GenSourceViewActor any
---@field GetIsPositionDirty fun(self: TG.Script_OLFogOfWar_OL_FogOfWarGenSource): boolean
---@field GetPosition fun(self: TG.Script_OLFogOfWar_OL_FogOfWarGenSource): any
---@field InitializeFrom fun(self: TG.Script_OLFogOfWar_OL_FogOfWarGenSource, GenSourceViewActor: any)
---@field Invalidate fun(self: TG.Script_OLFogOfWar_OL_FogOfWarGenSource)
---@field InvalidateDirty fun(self: TG.Script_OLFogOfWar_OL_FogOfWarGenSource)
---@field OnGenSourceViewActorEndPlay fun(self: TG.Script_OLFogOfWar_OL_FogOfWarGenSource, Actor: any, EndPlayReason: integer)
local declaration = {}
end

do
--- /Script/OLFogOfWar.OL_FogOfWarSubsystem
---@class TG.Script_OLFogOfWar_OL_FogOfWarSubsystem: TG.Script_OLCommonMultiplayer_OL_SubsystemBackedByRepActor
---@field FogOfWarTexture any
---@field RegisteredGenSources any
---@field ApplyFogOfWarToMaterial fun(self: TG.Script_OLFogOfWar_OL_FogOfWarSubsystem, Material: any)
---@field GetFogOfWarTexture fun(self: TG.Script_OLFogOfWar_OL_FogOfWarSubsystem): any
---@field GetSubsystem fun(self: TG.Script_OLFogOfWar_OL_FogOfWarSubsystem, WorldContextObject: any): TG.Script_OLFogOfWar_OL_FogOfWarSubsystem
---@field InitializeFogOfWar fun(self: TG.Script_OLFogOfWar_OL_FogOfWarSubsystem, InMapSize: integer, InResolution: integer, InPlayerExploreRadius: integer)
---@field IsFogOfWarRevealed fun(self: TG.Script_OLFogOfWar_OL_FogOfWarSubsystem): boolean
---@field IsUVPositionRevealed fun(self: TG.Script_OLFogOfWar_OL_FogOfWarSubsystem, UVPosition: any): boolean
---@field IsWorldPositionRevealed fun(self: TG.Script_OLFogOfWar_OL_FogOfWarSubsystem, WorldPosition: any): boolean
---@field ModifyFogOfWar fun(self: TG.Script_OLFogOfWar_OL_FogOfWarSubsystem, Indices: any, Value: integer)
---@field PauseFogOfWar fun(self: TG.Script_OLFogOfWar_OL_FogOfWarSubsystem)
---@field ResumeFogOfWar fun(self: TG.Script_OLFogOfWar_OL_FogOfWarSubsystem)
local declaration = {}
end

do
--- /Script/OLFogOfWar.OL_FogOfWarSubsystemActor
---@class TG.Script_OLFogOfWar_OL_FogOfWarSubsystemActor: TG.Script_OLCommonMultiplayer_OL_SubsystemActor
---@field Buffer TG.Script_OLFogOfWar_OL_FogOfWarBuffer
---@field MapSize integer
---@field OnRep_FogOfWar fun(self: TG.Script_OLFogOfWar_OL_FogOfWarSubsystemActor)
local declaration = {}
end
