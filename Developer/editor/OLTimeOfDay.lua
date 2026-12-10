---@meta
do
--- /Script/OLTimeOfDay.OL_GameTimeOfDay
---@class TG.Script_OLTimeOfDay_OL_GameTimeOfDay
---@field CurrentTime number
---@field DayLengthInSeconds number
---@field DaysPassed integer
local declaration = {}
end

do
--- /Script/OLTimeOfDay.OL_SegmentSmoothLerpComponent
---@class TG.Script_OLTimeOfDay_OL_SegmentSmoothLerpComponent: TG.Script_OLTimeOfDay_OL_TimeOfDayComponent
local declaration = {}
end

do
--- /Script/OLTimeOfDay.OL_SegmentTrackerComponent
---@class TG.Script_OLTimeOfDay_OL_SegmentTrackerComponent: TG.Script_OLTimeOfDay_OL_TimeOfDayComponent
local declaration = {}
end

do
--- /Script/OLTimeOfDay.OL_TimeOfDayComponent
---@class TG.Script_OLTimeOfDay_OL_TimeOfDayComponent
---@field ReceiveUpdate fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDayComponent, InTimeOfDay: TG.Script_OLTimeOfDay_OL_GameTimeOfDay)
local declaration = {}
end

do
--- /Script/OLTimeOfDay.OL_TimeOfDayDataAsset
---@class TG.Script_OLTimeOfDay_OL_TimeOfDayDataAsset
---@field TimeOfDaySettings TG.Script_OLTimeOfDay_OL_TimeOfDaySettings
---@field TimeSegmentConcepts any
local declaration = {}
end

do
--- /Script/OLTimeOfDay.OL_TimeOfDayDeveloperSettings
---@class TG.Script_OLTimeOfDay_OL_TimeOfDayDeveloperSettings
---@field Settings any
---@field Get fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDayDeveloperSettings): TG.Script_OLTimeOfDay_OL_TimeOfDayDeveloperSettings
local declaration = {}
end

do
--- /Script/OLTimeOfDay.OL_TimeOfDaySettings
---@class TG.Script_OLTimeOfDay_OL_TimeOfDaySettings
---@field FullDayCycleInRealTimeMinutes integer
---@field NewGameStartTimeHours number
---@field TimeScale number
local declaration = {}
end

do
--- /Script/OLTimeOfDay.OL_TimeOfDaySubsystem
---@class TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystem: TG.Script_OLCommonMultiplayer_OL_SubsystemBackedByRepActor
---@field TimeOfDaySettingsInstance TG.Script_OLTimeOfDay_OL_TimeOfDayDataAsset
---@field GetActiveTimeSegments fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystem): any
---@field GetTimeOfDaySettings fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystem): TG.Script_OLTimeOfDay_OL_TimeOfDayDataAsset
---@field PauseTime fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystem)
---@field RegisterOnSegmentEndEvent fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystem, InSegmentTag: any, InEvent: any)
---@field RegisterOnSegmentStartEvent fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystem, InSegmentTag: any, InEvent: any)
---@field RegisterOnSegmentUpdateEvent fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystem, InSegmentTag: any, InEvent: any)
---@field ResumeTime fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystem)
---@field UnregisterOnSegmentEndEvent fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystem, InSegmentTag: any, InEvent: any)
---@field UnregisterOnSegmentStartEvent fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystem, InSegmentTag: any, InEvent: any)
---@field UnregisterOnSegmentUpdateEvent fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystem, InSegmentTag: any, InEvent: any)
local declaration = {}
end

do
--- /Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor
---@class TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor: TG.Script_OLCommonMultiplayer_OL_SubsystemActor
---@field GameTimeOfDay TG.Script_OLTimeOfDay_OL_GameTimeOfDay
---@field HasTimeStarted boolean
---@field IsNewGame boolean
---@field SegmentSmoothLerpComponent TG.Script_OLTimeOfDay_OL_SegmentSmoothLerpComponent
---@field SegmentTrackerComponent TG.Script_OLTimeOfDay_OL_SegmentTrackerComponent
---@field TimeOfDayComponents any
---@field TimeSettingsDataAsset TG.Script_OLTimeOfDay_OL_TimeOfDayDataAsset
---@field TimeSpeedScale number
---@field GetDaysPassed fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor): integer
---@field GetGameTimeOfDay fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor): TG.Script_OLTimeOfDay_OL_GameTimeOfDay
---@field GetNormalizedDayTime fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor): number
---@field GetTimeAsString fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor, Use12HFormat: boolean): string
---@field GetTimeOfDaySettings fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor): TG.Script_OLTimeOfDay_OL_TimeOfDaySettings
---@field GetTimeSpeedScale fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor): number
---@field GetTotalNormalizedTimePassed fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor): number
---@field OnRep_HasTimeStarted fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor)
---@field PauseTime fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor)
---@field ResumeTime fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor)
---@field SetTimeOfDay fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor, InHour: number)
---@field SetTimeSpeedScale fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor, InTimeSpeedScale: number)
---@field StartTime fun(self: TG.Script_OLTimeOfDay_OL_TimeOfDaySubsystemActor)
local declaration = {}
end

do
--- /Script/OLTimeOfDay.OL_TimeSegment
---@class TG.Script_OLTimeOfDay_OL_TimeSegment
---@field EndTime number
---@field StartTime number
local declaration = {}
end

do
--- /Script/OLTimeOfDay.OL_TimeSegmentScriptMixinLibrary
---@class TG.Script_OLTimeOfDay_OL_TimeSegmentScriptMixinLibrary
---@field ComputeNormalizedLinearProgress fun(self: TG.Script_OLTimeOfDay_OL_TimeSegmentScriptMixinLibrary, Segment: TG.Script_OLTimeOfDay_OL_TimeSegment, InHour24: number): number
---@field ComputeNormalizedSineMidPeak fun(self: TG.Script_OLTimeOfDay_OL_TimeSegmentScriptMixinLibrary, Segment: TG.Script_OLTimeOfDay_OL_TimeSegment, InHour24: number): number
---@field IsTimeWithinSegment fun(self: TG.Script_OLTimeOfDay_OL_TimeSegmentScriptMixinLibrary, Segment: TG.Script_OLTimeOfDay_OL_TimeSegment, InTime: number): boolean
local declaration = {}
end

do
--- /Script/OLTimeOfDay.TimeSegmentConcepts
---@class TG.Script_OLTimeOfDay_TimeSegmentConcepts
---@field TimeSegments any
local declaration = {}
end
