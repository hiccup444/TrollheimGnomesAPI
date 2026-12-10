#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLHeatField
{
struct type_OL_HeatFieldRenderer
{
    inline static constexpr wchar_t path[] = L"/Script/OLHeatField.OL_HeatFieldRenderer";
    inline static constexpr wchar_t field_ActiveSourceCount[] = L"ActiveSourceCount";
    inline static constexpr wchar_t field_BuildupTime[] = L"BuildupTime";
    inline static constexpr wchar_t field_CoolDownTime[] = L"CoolDownTime";
    inline static constexpr wchar_t field_DroppedSourceCount[] = L"DroppedSourceCount";
    inline static constexpr wchar_t field_EdgeFadeFraction[] = L"EdgeFadeFraction";
    inline static constexpr wchar_t field_HeatVolume[] = L"HeatVolume";
    inline static constexpr wchar_t field_MaxSources[] = L"MaxSources";
    inline static constexpr wchar_t field_ParameterCollection[] = L"ParameterCollection";
    inline static constexpr wchar_t field_Resolution[] = L"Resolution";
    inline static constexpr wchar_t field_UpdateInterval[] = L"UpdateInterval";
    inline static constexpr wchar_t field_VolumeMin[] = L"VolumeMin";
    inline static constexpr wchar_t field_WorldSize[] = L"WorldSize";
};

struct type_OL_HeatFieldSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLHeatField.OL_HeatFieldSubsystem";
};

struct type_OL_HeatSourceComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLHeatField.OL_HeatSourceComponent";
    inline static constexpr wchar_t fn_GetHeatStrength[] = L"/Script/OLHeatField.OL_HeatSourceComponent:GetHeatStrength";
    inline static constexpr wchar_t field_InnerRadiusFraction[] = L"InnerRadiusFraction";
    inline static constexpr wchar_t field_IntensityCurve[] = L"IntensityCurve";
    inline static constexpr wchar_t field_Radius[] = L"Radius";
    inline static constexpr wchar_t field_SourceSphere[] = L"SourceSphere";
    inline static constexpr wchar_t field_Strength[] = L"Strength";
    inline static constexpr wchar_t field_bHeatEnabled[] = L"bHeatEnabled";
    inline static constexpr wchar_t field_bLinearIntensity[] = L"bLinearIntensity";
};

}
