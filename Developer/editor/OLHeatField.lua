---@meta
do
--- /Script/OLHeatField.OL_HeatFieldRenderer
---@class TG.Script_OLHeatField_OL_HeatFieldRenderer
---@field ActiveSourceCount integer
---@field BuildupTime number
---@field CoolDownTime number
---@field DroppedSourceCount integer
---@field EdgeFadeFraction number
---@field HeatVolume any
---@field MaxSources integer
---@field ParameterCollection any
---@field Resolution integer
---@field UpdateInterval number
---@field VolumeMin any
---@field WorldSize number
local declaration = {}
end

do
--- /Script/OLHeatField.OL_HeatFieldSubsystem
---@class TG.Script_OLHeatField_OL_HeatFieldSubsystem
local declaration = {}
end

do
--- /Script/OLHeatField.OL_HeatSourceComponent
---@class TG.Script_OLHeatField_OL_HeatSourceComponent
---@field InnerRadiusFraction number
---@field IntensityCurve any
---@field Radius number
---@field SourceSphere any
---@field Strength number
---@field bHeatEnabled boolean
---@field bLinearIntensity boolean
---@field GetHeatStrength fun(self: TG.Script_OLHeatField_OL_HeatSourceComponent): number
local declaration = {}
end
