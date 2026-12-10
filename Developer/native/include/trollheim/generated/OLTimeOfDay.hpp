#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLTimeOfDay
{
struct type_OL_GameTimeOfDay
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.OL_GameTimeOfDay";
    inline static constexpr wchar_t field_CurrentTime[] = L"CurrentTime";
    inline static constexpr wchar_t field_DayLengthInSeconds[] = L"DayLengthInSeconds";
    inline static constexpr wchar_t field_DaysPassed[] = L"DaysPassed";
};

struct type_OL_SegmentSmoothLerpComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.OL_SegmentSmoothLerpComponent";
};

struct type_OL_SegmentTrackerComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.OL_SegmentTrackerComponent";
};

struct type_OL_TimeOfDayComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.OL_TimeOfDayComponent";
    inline static constexpr wchar_t fn_ReceiveUpdate[] = L"/Script/OLTimeOfDay.OL_TimeOfDayComponent:ReceiveUpdate";
};

struct type_OL_TimeOfDayDataAsset
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.OL_TimeOfDayDataAsset";
    inline static constexpr wchar_t field_TimeOfDaySettings[] = L"TimeOfDaySettings";
    inline static constexpr wchar_t field_TimeSegmentConcepts[] = L"TimeSegmentConcepts";
};

struct type_OL_TimeOfDayDeveloperSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.OL_TimeOfDayDeveloperSettings";
    inline static constexpr wchar_t fn_Get[] = L"/Script/OLTimeOfDay.OL_TimeOfDayDeveloperSettings:Get";
    inline static constexpr wchar_t field_Settings[] = L"Settings";
};

struct type_OL_TimeOfDaySettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySettings";
    inline static constexpr wchar_t field_FullDayCycleInRealTimeMinutes[] = L"FullDayCycleInRealTimeMinutes";
    inline static constexpr wchar_t field_NewGameStartTimeHours[] = L"NewGameStartTimeHours";
    inline static constexpr wchar_t field_TimeScale[] = L"TimeScale";
};

struct type_OL_TimeOfDaySubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystem";
    inline static constexpr wchar_t fn_GetActiveTimeSegments[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystem:GetActiveTimeSegments";
    inline static constexpr wchar_t fn_GetTimeOfDaySettings[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystem:GetTimeOfDaySettings";
    inline static constexpr wchar_t fn_PauseTime[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystem:PauseTime";
    inline static constexpr wchar_t fn_RegisterOnSegmentEndEvent[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystem:RegisterOnSegmentEndEvent";
    inline static constexpr wchar_t fn_RegisterOnSegmentStartEvent[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystem:RegisterOnSegmentStartEvent";
    inline static constexpr wchar_t fn_RegisterOnSegmentUpdateEvent[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystem:RegisterOnSegmentUpdateEvent";
    inline static constexpr wchar_t fn_ResumeTime[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystem:ResumeTime";
    inline static constexpr wchar_t fn_UnregisterOnSegmentEndEvent[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystem:UnregisterOnSegmentEndEvent";
    inline static constexpr wchar_t fn_UnregisterOnSegmentStartEvent[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystem:UnregisterOnSegmentStartEvent";
    inline static constexpr wchar_t fn_UnregisterOnSegmentUpdateEvent[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystem:UnregisterOnSegmentUpdateEvent";
    inline static constexpr wchar_t field_TimeOfDaySettingsInstance[] = L"TimeOfDaySettingsInstance";
};

struct type_OL_TimeOfDaySubsystemActor
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor";
    inline static constexpr wchar_t fn_GetDaysPassed[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:GetDaysPassed";
    inline static constexpr wchar_t fn_GetGameTimeOfDay[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:GetGameTimeOfDay";
    inline static constexpr wchar_t fn_GetNormalizedDayTime[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:GetNormalizedDayTime";
    inline static constexpr wchar_t fn_GetTimeAsString[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:GetTimeAsString";
    inline static constexpr wchar_t fn_GetTimeOfDaySettings[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:GetTimeOfDaySettings";
    inline static constexpr wchar_t fn_GetTimeSpeedScale[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:GetTimeSpeedScale";
    inline static constexpr wchar_t fn_GetTotalNormalizedTimePassed[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:GetTotalNormalizedTimePassed";
    inline static constexpr wchar_t fn_OnRep_HasTimeStarted[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:OnRep_HasTimeStarted";
    inline static constexpr wchar_t fn_PauseTime[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:PauseTime";
    inline static constexpr wchar_t fn_ResumeTime[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:ResumeTime";
    inline static constexpr wchar_t fn_SetTimeOfDay[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:SetTimeOfDay";
    inline static constexpr wchar_t fn_SetTimeSpeedScale[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:SetTimeSpeedScale";
    inline static constexpr wchar_t fn_StartTime[] = L"/Script/OLTimeOfDay.OL_TimeOfDaySubsystemActor:StartTime";
    inline static constexpr wchar_t field_GameTimeOfDay[] = L"GameTimeOfDay";
    inline static constexpr wchar_t field_HasTimeStarted[] = L"HasTimeStarted";
    inline static constexpr wchar_t field_IsNewGame[] = L"IsNewGame";
    inline static constexpr wchar_t field_SegmentSmoothLerpComponent[] = L"SegmentSmoothLerpComponent";
    inline static constexpr wchar_t field_SegmentTrackerComponent[] = L"SegmentTrackerComponent";
    inline static constexpr wchar_t field_TimeOfDayComponents[] = L"TimeOfDayComponents";
    inline static constexpr wchar_t field_TimeSettingsDataAsset[] = L"TimeSettingsDataAsset";
    inline static constexpr wchar_t field_TimeSpeedScale[] = L"TimeSpeedScale";
};

struct type_OL_TimeSegment
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.OL_TimeSegment";
    inline static constexpr wchar_t field_EndTime[] = L"EndTime";
    inline static constexpr wchar_t field_StartTime[] = L"StartTime";
};

struct type_OL_TimeSegmentScriptMixinLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.OL_TimeSegmentScriptMixinLibrary";
    inline static constexpr wchar_t fn_ComputeNormalizedLinearProgress[] = L"/Script/OLTimeOfDay.OL_TimeSegmentScriptMixinLibrary:ComputeNormalizedLinearProgress";
    inline static constexpr wchar_t fn_ComputeNormalizedSineMidPeak[] = L"/Script/OLTimeOfDay.OL_TimeSegmentScriptMixinLibrary:ComputeNormalizedSineMidPeak";
    inline static constexpr wchar_t fn_IsTimeWithinSegment[] = L"/Script/OLTimeOfDay.OL_TimeSegmentScriptMixinLibrary:IsTimeWithinSegment";
};

struct type_TimeSegmentConcepts
{
    inline static constexpr wchar_t path[] = L"/Script/OLTimeOfDay.TimeSegmentConcepts";
    inline static constexpr wchar_t field_TimeSegments[] = L"TimeSegments";
};

}
