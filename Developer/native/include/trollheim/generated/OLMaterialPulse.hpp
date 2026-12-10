#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLMaterialPulse
{
struct type_OL_GameplayCueNotify_MeshBurst
{
    inline static constexpr wchar_t path[] = L"/Script/OLMaterialPulse.OL_GameplayCueNotify_MeshBurst";
    inline static constexpr wchar_t fn_ResolveInstanceSource[] = L"/Script/OLMaterialPulse.OL_GameplayCueNotify_MeshBurst:ResolveInstanceSource";
    inline static constexpr wchar_t fn_ShouldPlayBurstParticles[] = L"/Script/OLMaterialPulse.OL_GameplayCueNotify_MeshBurst:ShouldPlayBurstParticles";
    inline static constexpr wchar_t field_bBurstOnEffectCauser[] = L"bBurstOnEffectCauser";
    inline static constexpr wchar_t field_bBurstOnTarget[] = L"bBurstOnTarget";
};

struct type_OL_MaterialPulseMeshLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary";
    inline static constexpr wchar_t fn_CreatePulseProxy[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary:CreatePulseProxy";
    inline static constexpr wchar_t fn_GetCueRecipient[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary:GetCueRecipient";
    inline static constexpr wchar_t fn_GetCueSourceId[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary:GetCueSourceId";
    inline static constexpr wchar_t fn_GetInstanceBounds[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary:GetInstanceBounds";
    inline static constexpr wchar_t fn_GetOverlayOverride[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary:GetOverlayOverride";
    inline static constexpr wchar_t fn_GetPulseBounds[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary:GetPulseBounds";
    inline static constexpr wchar_t fn_GetPulseMeshes[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary:GetPulseMeshes";
    inline static constexpr wchar_t fn_IsPulseMeshVisible[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary:IsPulseMeshVisible";
    inline static constexpr wchar_t fn_MakeInstanceCueContext[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary:MakeInstanceCueContext";
    inline static constexpr wchar_t fn_NeedsPulseProxy[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary:NeedsPulseProxy";
    inline static constexpr wchar_t fn_RefreshPulseProxy[] = L"/Script/OLMaterialPulse.OL_MaterialPulseMeshLibrary:RefreshPulseProxy";
};

struct type_OL_MaterialPulseProxyComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLMaterialPulse.OL_MaterialPulseProxyComponent";
};

struct type_OL_MeshInstanceCueContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLMaterialPulse.OL_MeshInstanceCueContext";
    inline static constexpr wchar_t field_SourceId[] = L"SourceId";
    inline static constexpr wchar_t field_bEffectCauserSource[] = L"bEffectCauserSource";
};

}
