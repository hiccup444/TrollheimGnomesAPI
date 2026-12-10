---@meta
do
--- /Script/OLMaterialPulse.OL_GameplayCueNotify_MeshBurst
---@class TG.Script_OLMaterialPulse_OL_GameplayCueNotify_MeshBurst
---@field bBurstOnEffectCauser boolean
---@field bBurstOnTarget boolean
---@field ResolveInstanceSource fun(self: TG.Script_OLMaterialPulse_OL_GameplayCueNotify_MeshBurst, Source: any, SourceId: integer, Mesh: any, InstanceIndex: integer): boolean
---@field ShouldPlayBurstParticles fun(self: TG.Script_OLMaterialPulse_OL_GameplayCueNotify_MeshBurst, Target: any, Parameters: any): boolean
local declaration = {}
end

do
--- /Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary
---@class TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary
---@field CreatePulseProxy fun(self: TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary, Source: any, Material: any, InstanceIndex: integer): TG.Script_OLMaterialPulse_OL_MaterialPulseProxyComponent
---@field GetCueRecipient fun(self: TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary, Target: any, Parameters: any, bEffectCauser: boolean): any
---@field GetCueSourceId fun(self: TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary, Parameters: any, bEffectCauser: boolean): integer
---@field GetInstanceBounds fun(self: TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary, Source: any, InstanceIndex: integer): any
---@field GetOverlayOverride fun(self: TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary, Mesh: any): any
---@field GetPulseBounds fun(self: TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary, Actor: any, Meshes: any): any
---@field GetPulseMeshes fun(self: TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary, Actor: any): any
---@field IsPulseMeshVisible fun(self: TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary, Mesh: any): boolean
---@field MakeInstanceCueContext fun(self: TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary, Source: any, SourceId: integer, bEffectCauserSource: boolean): any
---@field NeedsPulseProxy fun(self: TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary, Mesh: any): boolean
---@field RefreshPulseProxy fun(self: TG.Script_OLMaterialPulse_OL_MaterialPulseMeshLibrary, Proxy: TG.Script_OLMaterialPulse_OL_MaterialPulseProxyComponent, Source: any, Material: any, InstanceIndex: integer): boolean
local declaration = {}
end

do
--- /Script/OLMaterialPulse.OL_MaterialPulseProxyComponent
---@class TG.Script_OLMaterialPulse_OL_MaterialPulseProxyComponent
local declaration = {}
end

do
--- /Script/OLMaterialPulse.OL_MeshInstanceCueContext
---@class TG.Script_OLMaterialPulse_OL_MeshInstanceCueContext
---@field SourceId integer
---@field bEffectCauserSource boolean
local declaration = {}
end
