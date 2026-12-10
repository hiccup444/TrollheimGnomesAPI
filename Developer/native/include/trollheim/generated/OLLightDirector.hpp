#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLLightDirector
{
struct type_ELD_CelestialLight
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.ELD_CelestialLight";
    inline static constexpr auto value_Sun = 0;
    inline static constexpr auto value_Moon = 1;
    inline static constexpr auto value_ELD_MAX = 2;
};

struct type_ELD_FollowerHeightMode
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.ELD_FollowerHeightMode";
    inline static constexpr auto value_KeepOwnHeight = 0;
    inline static constexpr auto value_FollowTarget = 1;
    inline static constexpr auto value_SnapToGround = 2;
    inline static constexpr auto value_ELD_MAX = 3;
};

struct type_ELD_TrackingMode
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.ELD_TrackingMode";
    inline static constexpr auto value_TargetActor = 0;
    inline static constexpr auto value_PlayerPawn = 1;
    inline static constexpr auto value_ActiveCamera = 2;
    inline static constexpr auto value_ELD_MAX = 3;
};

struct type_LD_CameraFollowMeshEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_CameraFollowMeshEntry";
    inline static constexpr wchar_t field_Material[] = L"Material";
    inline static constexpr wchar_t field_MaxHeightZ[] = L"MaxHeightZ";
    inline static constexpr wchar_t field_Mesh[] = L"Mesh";
    inline static constexpr wchar_t field_Scale[] = L"Scale";
    inline static constexpr wchar_t field_UseMaxHeightZ[] = L"UseMaxHeightZ";
    inline static constexpr wchar_t field_VisibleInRayTracing[] = L"VisibleInRayTracing";
};

struct type_LD_CameraFollowerSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_CameraFollowerSettings";
    inline static constexpr wchar_t field_HeightClampZ[] = L"HeightClampZ";
    inline static constexpr wchar_t field_HeightMode[] = L"HeightMode";
    inline static constexpr wchar_t field_HeightOffset[] = L"HeightOffset";
    inline static constexpr wchar_t field_InterpSpeed[] = L"InterpSpeed";
    inline static constexpr wchar_t field_Meshes[] = L"Meshes";
};

struct type_LD_CelestialAngleFadeRange
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_CelestialAngleFadeRange";
    inline static constexpr wchar_t field_FadeEndDeg[] = L"FadeEndDeg";
    inline static constexpr wchar_t field_FadeStartDeg[] = L"FadeStartDeg";
};

struct type_LD_CelestialHorizonWindow
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_CelestialHorizonWindow";
    inline static constexpr wchar_t field_Rise[] = L"Rise";
    inline static constexpr wchar_t field_Set[] = L"Set";
};

struct type_LD_CelestialRotationComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_CelestialRotationComponent";
    inline static constexpr wchar_t fn_GetCelestialCyclePhase[] = L"/Script/OLLightDirector.LD_CelestialRotationComponent:GetCelestialCyclePhase";
    inline static constexpr wchar_t fn_GetCelestialElevationPhase[] = L"/Script/OLLightDirector.LD_CelestialRotationComponent:GetCelestialElevationPhase";
    inline static constexpr wchar_t fn_GetMoonAlpha[] = L"/Script/OLLightDirector.LD_CelestialRotationComponent:GetMoonAlpha";
    inline static constexpr wchar_t fn_GetMoonRotationForLights[] = L"/Script/OLLightDirector.LD_CelestialRotationComponent:GetMoonRotationForLights";
    inline static constexpr wchar_t fn_GetMoonRotationRaw[] = L"/Script/OLLightDirector.LD_CelestialRotationComponent:GetMoonRotationRaw";
    inline static constexpr wchar_t fn_GetSunAlpha[] = L"/Script/OLLightDirector.LD_CelestialRotationComponent:GetSunAlpha";
    inline static constexpr wchar_t fn_GetSunRotationForLights[] = L"/Script/OLLightDirector.LD_CelestialRotationComponent:GetSunRotationForLights";
    inline static constexpr wchar_t fn_GetSunRotationRaw[] = L"/Script/OLLightDirector.LD_CelestialRotationComponent:GetSunRotationRaw";
    inline static constexpr wchar_t fn_TryGetLightAboveHorizon[] = L"/Script/OLLightDirector.LD_CelestialRotationComponent:TryGetLightAboveHorizon";
    inline static constexpr wchar_t fn_Update[] = L"/Script/OLLightDirector.LD_CelestialRotationComponent:Update";
};

struct type_LD_CelstialRotationSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_CelstialRotationSettings";
    inline static constexpr wchar_t field_DayTimeCycleBlendCurve[] = L"DayTimeCycleBlendCurve";
    inline static constexpr wchar_t field_DirectionalLightMinAltitudeDeg[] = L"DirectionalLightMinAltitudeDeg";
    inline static constexpr wchar_t field_DirectionalLightOffsetDeg[] = L"DirectionalLightOffsetDeg";
    inline static constexpr wchar_t field_LockMoonAltitude[] = L"LockMoonAltitude";
    inline static constexpr wchar_t field_MoonAboveHorizonFractionScale[] = L"MoonAboveHorizonFractionScale";
    inline static constexpr wchar_t field_MoonAzimuthOffsetDegrees[] = L"MoonAzimuthOffsetDegrees";
    inline static constexpr wchar_t field_MoonCycleDays[] = L"MoonCycleDays";
    inline static constexpr wchar_t field_MoonLightFadeRange[] = L"MoonLightFadeRange";
    inline static constexpr wchar_t field_MoonNoonAltitudeDeg[] = L"MoonNoonAltitudeDeg";
    inline static constexpr wchar_t field_MoonSunGateOffsetDeg[] = L"MoonSunGateOffsetDeg";
    inline static constexpr wchar_t field_NightTimeCycleBlendCurve[] = L"NightTimeCycleBlendCurve";
    inline static constexpr wchar_t field_SkyAzimuthOffsetDeg[] = L"SkyAzimuthOffsetDeg";
    inline static constexpr wchar_t field_SunDepthDeg[] = L"SunDepthDeg";
    inline static constexpr wchar_t field_SunLightFadeRange[] = L"SunLightFadeRange";
    inline static constexpr wchar_t field_SunNoonAltitudeDeg[] = L"SunNoonAltitudeDeg";
};

struct type_LD_CollectionParameterDynamicSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_CollectionParameterDynamicSettings";
    inline static constexpr wchar_t field_Collection[] = L"Collection";
    inline static constexpr wchar_t field_ParameterEntries[] = L"ParameterEntries";
};

struct type_LD_CollectionParameterSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_CollectionParameterSettings";
    inline static constexpr wchar_t field_Collection[] = L"Collection";
    inline static constexpr wchar_t field_MaterialParameterToggles[] = L"MaterialParameterToggles";
};

struct type_LD_DayNightOverride
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_DayNightOverride";
    inline static constexpr wchar_t field_FogSettings[] = L"FogSettings";
    inline static constexpr wchar_t field_MaterialParameterCollections[] = L"MaterialParameterCollections";
    inline static constexpr wchar_t field_Name[] = L"Name";
    inline static constexpr wchar_t field_PostProcessMaterialSettings[] = L"PostProcessMaterialSettings";
    inline static constexpr wchar_t field_PostProcessSettings[] = L"PostProcessSettings";
    inline static constexpr wchar_t field_SkyAtmosphereSettings[] = L"SkyAtmosphereSettings";
    inline static constexpr wchar_t field_SkyLightSetting[] = L"SkyLightSetting";
};

struct type_LD_DirectionalLightComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_DirectionalLightComponent";
    inline static constexpr wchar_t fn_ApplyDynamicSettings[] = L"/Script/OLLightDirector.LD_DirectionalLightComponent:ApplyDynamicSettings";
    inline static constexpr wchar_t fn_ApplySettings[] = L"/Script/OLLightDirector.LD_DirectionalLightComponent:ApplySettings";
    inline static constexpr wchar_t fn_Update[] = L"/Script/OLLightDirector.LD_DirectionalLightComponent:Update";
    inline static constexpr wchar_t field_BaseIntensity[] = L"BaseIntensity";
    inline static constexpr wchar_t field_SceneLight[] = L"SceneLight";
};

struct type_LD_DirectionalLightDynamicSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_DirectionalLightDynamicSettings";
    inline static constexpr wchar_t field_BloomScale[] = L"BloomScale";
    inline static constexpr wchar_t field_IndirectLightingIntensity[] = L"IndirectLightingIntensity";
    inline static constexpr wchar_t field_LightColor[] = L"LightColor";
    inline static constexpr wchar_t field_Temperature[] = L"Temperature";
    inline static constexpr wchar_t field_VolumetricScatteringIntensity[] = L"VolumetricScatteringIntensity";
    inline static constexpr wchar_t field_bOverride_BloomScale[] = L"bOverride_BloomScale";
    inline static constexpr wchar_t field_bOverride_IndirectLightingIntensity[] = L"bOverride_IndirectLightingIntensity";
    inline static constexpr wchar_t field_bOverride_LightColor[] = L"bOverride_LightColor";
    inline static constexpr wchar_t field_bOverride_Temperature[] = L"bOverride_Temperature";
    inline static constexpr wchar_t field_bOverride_VolumetricScatteringIntensity[] = L"bOverride_VolumetricScatteringIntensity";
};

struct type_LD_DirectionalLightSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_DirectionalLightSettings";
    inline static constexpr wchar_t field_AtmosphereSunLight[] = L"AtmosphereSunLight";
    inline static constexpr wchar_t field_BloomScale[] = L"BloomScale";
    inline static constexpr wchar_t field_BloomShaft[] = L"BloomShaft";
    inline static constexpr wchar_t field_DisableShadowsBelowHorizon[] = L"DisableShadowsBelowHorizon";
    inline static constexpr wchar_t field_DistanceFieldShadowDistance[] = L"DistanceFieldShadowDistance";
    inline static constexpr wchar_t field_IndirectLightingIntensity[] = L"IndirectLightingIntensity";
    inline static constexpr wchar_t field_Intensity[] = L"Intensity";
    inline static constexpr wchar_t field_LightColor[] = L"LightColor";
    inline static constexpr wchar_t field_LightShaftOcclusion[] = L"LightShaftOcclusion";
    inline static constexpr wchar_t field_LightSourceAngle[] = L"LightSourceAngle";
    inline static constexpr wchar_t field_OcclusionDepthRange[] = L"OcclusionDepthRange";
    inline static constexpr wchar_t field_OcclusionMaskDarkness[] = L"OcclusionMaskDarkness";
    inline static constexpr wchar_t field_RayTracedShadows[] = L"RayTracedShadows";
    inline static constexpr wchar_t field_SceneLightSettings[] = L"SceneLightSettings";
    inline static constexpr wchar_t field_SceneLightSettingsSeeded[] = L"SceneLightSettingsSeeded";
    inline static constexpr wchar_t field_ShadowDisableAltitudeDeg[] = L"ShadowDisableAltitudeDeg";
    inline static constexpr wchar_t field_Temperature[] = L"Temperature";
    inline static constexpr wchar_t field_UseSeparateSceneLight[] = L"UseSeparateSceneLight";
    inline static constexpr wchar_t field_UseTemperature[] = L"UseTemperature";
    inline static constexpr wchar_t field_VolumetricScatteringIntensity[] = L"VolumetricScatteringIntensity";
};

struct type_LD_DynamicPreset
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_DynamicPreset";
    inline static constexpr wchar_t field_DawnDusk[] = L"DawnDusk";
    inline static constexpr wchar_t field_Day[] = L"Day";
    inline static constexpr wchar_t field_EnvironmentOverrides[] = L"EnvironmentOverrides";
    inline static constexpr wchar_t field_MaterialParameterCollections[] = L"MaterialParameterCollections";
    inline static constexpr wchar_t field_Night[] = L"Night";
    inline static constexpr wchar_t field_PostProcessMaterialSettings[] = L"PostProcessMaterialSettings";
    inline static constexpr wchar_t field_PostProcessSettings[] = L"PostProcessSettings";
    inline static constexpr wchar_t field_PostProcessSettingsDepthOfFieldSettings[] = L"PostProcessSettingsDepthOfFieldSettings";
};

struct type_LD_EnvironmentOverrideVolume
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_EnvironmentOverrideVolume";
    inline static constexpr wchar_t field_BlendTime[] = L"BlendTime";
    inline static constexpr wchar_t field_EnvironmentTag[] = L"EnvironmentTag";
    inline static constexpr wchar_t field_Priority[] = L"Priority";
};

struct type_LD_ExponentialFogDynamicSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_ExponentialFogDynamicSettings";
    inline static constexpr wchar_t field_CutOffDistance[] = L"CutOffDistance";
    inline static constexpr wchar_t field_Density[] = L"Density";
    inline static constexpr wchar_t field_FogInscatteringColor[] = L"FogInscatteringColor";
    inline static constexpr wchar_t field_FogMaxOpacity[] = L"FogMaxOpacity";
    inline static constexpr wchar_t field_HeightFalloff[] = L"HeightFalloff";
    inline static constexpr wchar_t field_ScatteringDistribution[] = L"ScatteringDistribution";
    inline static constexpr wchar_t field_StartDistance[] = L"StartDistance";
    inline static constexpr wchar_t field_VolumetricAlbedo[] = L"VolumetricAlbedo";
    inline static constexpr wchar_t field_VolumetricEmissiveColor[] = L"VolumetricEmissiveColor";
    inline static constexpr wchar_t field_VolumetricExtinctionScale[] = L"VolumetricExtinctionScale";
    inline static constexpr wchar_t field_VolumetricScatteringDistribution[] = L"VolumetricScatteringDistribution";
    inline static constexpr wchar_t field_VolumetricViewDistance[] = L"VolumetricViewDistance";
    inline static constexpr wchar_t field_bOverride_CutOffDistance[] = L"bOverride_CutOffDistance";
    inline static constexpr wchar_t field_bOverride_Density[] = L"bOverride_Density";
    inline static constexpr wchar_t field_bOverride_FogInscatteringColor[] = L"bOverride_FogInscatteringColor";
    inline static constexpr wchar_t field_bOverride_FogMaxOpacity[] = L"bOverride_FogMaxOpacity";
    inline static constexpr wchar_t field_bOverride_HeightFalloff[] = L"bOverride_HeightFalloff";
    inline static constexpr wchar_t field_bOverride_ScatteringDistribution[] = L"bOverride_ScatteringDistribution";
    inline static constexpr wchar_t field_bOverride_StartDistance[] = L"bOverride_StartDistance";
    inline static constexpr wchar_t field_bOverride_VolumetricAlbedo[] = L"bOverride_VolumetricAlbedo";
    inline static constexpr wchar_t field_bOverride_VolumetricEmissiveColor[] = L"bOverride_VolumetricEmissiveColor";
    inline static constexpr wchar_t field_bOverride_VolumetricExtinctionScale[] = L"bOverride_VolumetricExtinctionScale";
    inline static constexpr wchar_t field_bOverride_VolumetricScatteringDistribution[] = L"bOverride_VolumetricScatteringDistribution";
    inline static constexpr wchar_t field_bOverride_VolumetricViewDistance[] = L"bOverride_VolumetricViewDistance";
};

struct type_LD_ExponentialFogSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_ExponentialFogSettings";
    inline static constexpr wchar_t field_HeightClampZ[] = L"HeightClampZ";
    inline static constexpr wchar_t field_HeightOffset[] = L"HeightOffset";
    inline static constexpr wchar_t field_HeightQueryInterval[] = L"HeightQueryInterval";
    inline static constexpr wchar_t field_InscatteringColorCubemap[] = L"InscatteringColorCubemap";
    inline static constexpr wchar_t field_SkyAtmosphereAmbientContributionColorScale[] = L"SkyAtmosphereAmbientContributionColorScale";
    inline static constexpr wchar_t field_VolumetricNearFadeInDistance[] = L"VolumetricNearFadeInDistance";
    inline static constexpr wchar_t field_VolumetricStartDistance[] = L"VolumetricStartDistance";
};

struct type_LD_FollowerChildHeightCap
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_FollowerChildHeightCap";
    inline static constexpr wchar_t field_Child[] = L"Child";
    inline static constexpr wchar_t field_MaxHeightZ[] = L"MaxHeightZ";
};

struct type_LD_GroundFogSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_GroundFogSettings";
    inline static constexpr wchar_t field_IsOverride[] = L"IsOverride";
    inline static constexpr wchar_t field_UseVolumetricGroundFog[] = L"UseVolumetricGroundFog";
    inline static constexpr wchar_t field_VolumetricFogScale[] = L"VolumetricFogScale";
    inline static constexpr wchar_t field_VolumetricMaterial[] = L"VolumetricMaterial";
};

struct type_LD_GroundFogSettingsDynamic
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_GroundFogSettingsDynamic";
    inline static constexpr wchar_t field_Albedo[] = L"Albedo";
    inline static constexpr wchar_t field_ExtinctionScale[] = L"ExtinctionScale";
    inline static constexpr wchar_t field_GroundDistance[] = L"GroundDistance";
};

struct type_LD_GroundTrackingSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_GroundTrackingSettings";
    inline static constexpr wchar_t field_GroundHeightMPC[] = L"GroundHeightMPC";
    inline static constexpr wchar_t field_GroundHeightParameterName[] = L"GroundHeightParameterName";
    inline static constexpr wchar_t field_GroundQueryMode[] = L"GroundQueryMode";
    inline static constexpr wchar_t field_OverrideGroundQueryMode[] = L"OverrideGroundQueryMode";
};

struct type_LD_MaterialParameterEntries
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_MaterialParameterEntries";
    inline static constexpr wchar_t field_ScalarParameterEntries[] = L"ScalarParameterEntries";
    inline static constexpr wchar_t field_VectorParameterEntries[] = L"VectorParameterEntries";
};

struct type_LD_MaterialParameterToggle
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_MaterialParameterToggle";
    inline static constexpr wchar_t field_InUse[] = L"InUse";
    inline static constexpr wchar_t field_Name[] = L"Name";
};

struct type_LD_MaterialParameterToggles
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_MaterialParameterToggles";
    inline static constexpr wchar_t field_ScalarParameterToggles[] = L"ScalarParameterToggles";
    inline static constexpr wchar_t field_VectorParameterToggles[] = L"VectorParameterToggles";
};

struct type_LD_OverridePreset
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_OverridePreset";
    inline static constexpr wchar_t field_DawnDusk[] = L"DawnDusk";
    inline static constexpr wchar_t field_Day[] = L"Day";
    inline static constexpr wchar_t field_Night[] = L"Night";
    inline static constexpr wchar_t field_ParentPreset[] = L"ParentPreset";
};

struct type_LD_PostProcessDepthOfFieldSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_PostProcessDepthOfFieldSettings";
    inline static constexpr wchar_t field_BlendCurve[] = L"BlendCurve";
    inline static constexpr wchar_t field_DistanceEasingSpeed[] = L"DistanceEasingSpeed";
    inline static constexpr wchar_t field_DistantFocusDistance[] = L"DistantFocusDistance";
    inline static constexpr wchar_t field_DistantFocusEasingSpeed[] = L"DistantFocusEasingSpeed";
    inline static constexpr wchar_t field_DistantFocusSensorWidth[] = L"DistantFocusSensorWidth";
    inline static constexpr wchar_t field_FocusSocketName[] = L"FocusSocketName";
    inline static constexpr wchar_t field_MaxFocalDepth[] = L"MaxFocalDepth";
    inline static constexpr wchar_t field_MaxSensorWidth[] = L"MaxSensorWidth";
    inline static constexpr wchar_t field_MinFocalDepth[] = L"MinFocalDepth";
    inline static constexpr wchar_t field_MinSensorWidth[] = L"MinSensorWidth";
    inline static constexpr wchar_t field_TargetPosParameterName[] = L"TargetPosParameterName";
    inline static constexpr wchar_t field_TrackingTargetMPC[] = L"TrackingTargetMPC";
    inline static constexpr wchar_t field_UpdateIntervalSeconds[] = L"UpdateIntervalSeconds";
    inline static constexpr wchar_t field_bOverride_MaxFocalDepth[] = L"bOverride_MaxFocalDepth";
    inline static constexpr wchar_t field_bOverride_MaxSensorWidth[] = L"bOverride_MaxSensorWidth";
    inline static constexpr wchar_t field_bOverride_MinFocalDepth[] = L"bOverride_MinFocalDepth";
    inline static constexpr wchar_t field_bOverride_MinSensorWidth[] = L"bOverride_MinSensorWidth";
    inline static constexpr wchar_t field_bOverride_TrackingTargetMPC[] = L"bOverride_TrackingTargetMPC";
};

struct type_LD_PostProcessDynamicSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_PostProcessDynamicSettings";
    inline static constexpr wchar_t field_ExposureCompensation[] = L"ExposureCompensation";
    inline static constexpr wchar_t field_MaxEV100[] = L"MaxEV100";
    inline static constexpr wchar_t field_MinEV100[] = L"MinEV100";
    inline static constexpr wchar_t field_Temperature[] = L"Temperature";
    inline static constexpr wchar_t field_bOverride_ExposureCompensation[] = L"bOverride_ExposureCompensation";
    inline static constexpr wchar_t field_bOverride_MaxEV100[] = L"bOverride_MaxEV100";
    inline static constexpr wchar_t field_bOverride_MinEV100[] = L"bOverride_MinEV100";
    inline static constexpr wchar_t field_bOverride_Temperature[] = L"bOverride_Temperature";
};

struct type_LD_PostProcessMaterialDynamicSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_PostProcessMaterialDynamicSettings";
    inline static constexpr wchar_t field_ParameterEntries[] = L"ParameterEntries";
};

struct type_LD_PostProcessMaterialSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_PostProcessMaterialSettings";
    inline static constexpr wchar_t field_MaterialParameterToggles[] = L"MaterialParameterToggles";
    inline static constexpr wchar_t field_PostProcessMaterial[] = L"PostProcessMaterial";
};

struct type_LD_Preset
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_Preset";
    inline static constexpr wchar_t field_BoundDynamicPreset[] = L"BoundDynamicPreset";
    inline static constexpr wchar_t field_CameraFollowerSettings[] = L"CameraFollowerSettings";
    inline static constexpr wchar_t field_CelestialRotationSettings[] = L"CelestialRotationSettings";
    inline static constexpr wchar_t field_DynamicOverrides[] = L"DynamicOverrides";
    inline static constexpr wchar_t field_ExponentialHeightFogSettings[] = L"ExponentialHeightFogSettings";
    inline static constexpr wchar_t field_GroundTrackingSettings[] = L"GroundTrackingSettings";
    inline static constexpr wchar_t field_MoonLightSettings[] = L"MoonLightSettings";
    inline static constexpr wchar_t field_ScalibalitySettings[] = L"ScalibalitySettings";
    inline static constexpr wchar_t field_SkyAtmosphereSettings[] = L"SkyAtmosphereSettings";
    inline static constexpr wchar_t field_SkyLightSettings[] = L"SkyLightSettings";
    inline static constexpr wchar_t field_SkySettings[] = L"SkySettings";
    inline static constexpr wchar_t field_SunLightSettings[] = L"SunLightSettings";
    inline static constexpr wchar_t field_VolumeTrackingSettings[] = L"VolumeTrackingSettings";
    inline static constexpr wchar_t field_WorldSettings[] = L"WorldSettings";
};

struct type_LD_ScalarMaterialParamaterEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_ScalarMaterialParamaterEntry";
    inline static constexpr wchar_t field_Name[] = L"Name";
    inline static constexpr wchar_t field_Value[] = L"Value";
    inline static constexpr wchar_t field_bOverride[] = L"bOverride";
};

struct type_LD_ScalibalitySettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_ScalibalitySettings";
    inline static constexpr wchar_t field_FogMultiplier[] = L"FogMultiplier";
    inline static constexpr wchar_t field_SkyLightMultiplier[] = L"SkyLightMultiplier";
};

struct type_LD_SceneLightOverrideSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_SceneLightOverrideSettings";
    inline static constexpr wchar_t field_IndirectLightingIntensity[] = L"IndirectLightingIntensity";
    inline static constexpr wchar_t field_Intensity[] = L"Intensity";
    inline static constexpr wchar_t field_LightColor[] = L"LightColor";
    inline static constexpr wchar_t field_LightSourceAngle[] = L"LightSourceAngle";
    inline static constexpr wchar_t field_Temperature[] = L"Temperature";
    inline static constexpr wchar_t field_UseTemperature[] = L"UseTemperature";
    inline static constexpr wchar_t field_VolumetricScatteringIntensity[] = L"VolumetricScatteringIntensity";
};

struct type_LD_SkyAtmosphereDynamicSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_SkyAtmosphereDynamicSettings";
    inline static constexpr wchar_t field_Absorption[] = L"Absorption";
    inline static constexpr wchar_t field_AbsorptionScale[] = L"AbsorptionScale";
    inline static constexpr wchar_t field_GroundAlbedo[] = L"GroundAlbedo";
    inline static constexpr wchar_t field_GroundRadius[] = L"GroundRadius";
    inline static constexpr wchar_t field_HeightFogContribution[] = L"HeightFogContribution";
    inline static constexpr wchar_t field_MieAbsorptionScale[] = L"MieAbsorptionScale";
    inline static constexpr wchar_t field_MieScatteringScale[] = L"MieScatteringScale";
    inline static constexpr wchar_t field_RayleighScattering[] = L"RayleighScattering";
    inline static constexpr wchar_t field_RayleighScatteringScale[] = L"RayleighScatteringScale";
    inline static constexpr wchar_t field_SkyAndAerialPerspectiveLuminanceFactor[] = L"SkyAndAerialPerspectiveLuminanceFactor";
    inline static constexpr wchar_t field_SkyLuminanceFactor[] = L"SkyLuminanceFactor";
    inline static constexpr wchar_t field_bOverride_Absorption[] = L"bOverride_Absorption";
    inline static constexpr wchar_t field_bOverride_AbsorptionScale[] = L"bOverride_AbsorptionScale";
    inline static constexpr wchar_t field_bOverride_GroundAlbedo[] = L"bOverride_GroundAlbedo";
    inline static constexpr wchar_t field_bOverride_GroundRadius[] = L"bOverride_GroundRadius";
    inline static constexpr wchar_t field_bOverride_HeightFogContribution[] = L"bOverride_HeightFogContribution";
    inline static constexpr wchar_t field_bOverride_MieAbsorptionScale[] = L"bOverride_MieAbsorptionScale";
    inline static constexpr wchar_t field_bOverride_MieScatteringScale[] = L"bOverride_MieScatteringScale";
    inline static constexpr wchar_t field_bOverride_RayleighScattering[] = L"bOverride_RayleighScattering";
    inline static constexpr wchar_t field_bOverride_RayleighScatteringScale[] = L"bOverride_RayleighScatteringScale";
    inline static constexpr wchar_t field_bOverride_SkyAndAerialPerspectiveLuminanceFactor[] = L"bOverride_SkyAndAerialPerspectiveLuminanceFactor";
    inline static constexpr wchar_t field_bOverride_SkyLuminanceFactor[] = L"bOverride_SkyLuminanceFactor";
};

struct type_LD_SkyAtmosphereSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_SkyAtmosphereSettings";
    inline static constexpr wchar_t field_AerialPerspectiveStartDepth[] = L"AerialPerspectiveStartDepth";
    inline static constexpr wchar_t field_AerialPerspectiveViewDistanceScale[] = L"AerialPerspectiveViewDistanceScale";
    inline static constexpr wchar_t field_AtmosphereHeight[] = L"AtmosphereHeight";
    inline static constexpr wchar_t field_MultiScatteringFactor[] = L"MultiScatteringFactor";
};

struct type_LD_SkyDynamicSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_SkyDynamicSettings";
    inline static constexpr wchar_t field_ParameterEntries[] = L"ParameterEntries";
};

struct type_LD_SkyLightDynamicSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_SkyLightDynamicSettings";
    inline static constexpr wchar_t field_IndirectLightIntensity[] = L"IndirectLightIntensity";
    inline static constexpr wchar_t field_IntensityScale[] = L"IntensityScale";
    inline static constexpr wchar_t field_LightColor[] = L"LightColor";
    inline static constexpr wchar_t field_VolumetricScatteringIntensity[] = L"VolumetricScatteringIntensity";
    inline static constexpr wchar_t field_bOverride_IndirectLightIntensity[] = L"bOverride_IndirectLightIntensity";
    inline static constexpr wchar_t field_bOverride_IntensityScale[] = L"bOverride_IntensityScale";
    inline static constexpr wchar_t field_bOverride_LightColor[] = L"bOverride_LightColor";
    inline static constexpr wchar_t field_bOverride_VolumetricScatteringIntensity[] = L"bOverride_VolumetricScatteringIntensity";
};

struct type_LD_SkySettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_SkySettings";
    inline static constexpr wchar_t field_MaterialParameterCollection[] = L"MaterialParameterCollection";
    inline static constexpr wchar_t field_SkyMaterial[] = L"SkyMaterial";
    inline static constexpr wchar_t field_SkySphereMesh[] = L"SkySphereMesh";
    inline static constexpr wchar_t field_SkySphereScale[] = L"SkySphereScale";
};

struct type_LD_SkySphereComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_SkySphereComponent";
};

struct type_LD_SkylightSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_SkylightSettings";
    inline static constexpr wchar_t field_Contrast[] = L"Contrast";
    inline static constexpr wchar_t field_CubeMap[] = L"CubeMap";
    inline static constexpr wchar_t field_HWRTOffIntensityMultiplier[] = L"HWRTOffIntensityMultiplier";
    inline static constexpr wchar_t field_LowerHemisphereColor[] = L"LowerHemisphereColor";
    inline static constexpr wchar_t field_MinOcclusion[] = L"MinOcclusion";
    inline static constexpr wchar_t field_OcclusionCombineMode[] = L"OcclusionCombineMode";
    inline static constexpr wchar_t field_OcclusionExponent[] = L"OcclusionExponent";
    inline static constexpr wchar_t field_OcclusionMaxDistance[] = L"OcclusionMaxDistance";
    inline static constexpr wchar_t field_OcclusionTint[] = L"OcclusionTint";
    inline static constexpr wchar_t field_bLowerHemisphereIsBlack[] = L"bLowerHemisphereIsBlack";
};

struct type_LD_TargetFollowerComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_TargetFollowerComponent";
    inline static constexpr wchar_t fn_SetHeightClampZ[] = L"/Script/OLLightDirector.LD_TargetFollowerComponent:SetHeightClampZ";
    inline static constexpr wchar_t fn_SetHeightOffset[] = L"/Script/OLLightDirector.LD_TargetFollowerComponent:SetHeightOffset";
    inline static constexpr wchar_t fn_SetTrackingSource[] = L"/Script/OLLightDirector.LD_TargetFollowerComponent:SetTrackingSource";
    inline static constexpr wchar_t field_ChildHeightCaps[] = L"ChildHeightCaps";
    inline static constexpr wchar_t field_FollowXY[] = L"FollowXY";
    inline static constexpr wchar_t field_HeightClampZ[] = L"HeightClampZ";
    inline static constexpr wchar_t field_HeightMode[] = L"HeightMode";
    inline static constexpr wchar_t field_HeightOffset[] = L"HeightOffset";
    inline static constexpr wchar_t field_InterpSpeed[] = L"InterpSpeed";
    inline static constexpr wchar_t field_OverrideTrackingMode[] = L"OverrideTrackingMode";
    inline static constexpr wchar_t field_TrackingMode[] = L"TrackingMode";
    inline static constexpr wchar_t field_TrackingSource[] = L"TrackingSource";
};

struct type_LD_TrackingPostProcessComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_TrackingPostProcessComponent";
    inline static constexpr wchar_t field_DistanceToTarget[] = L"DistanceToTarget";
    inline static constexpr wchar_t field_FocusTarget[] = L"FocusTarget";
    inline static constexpr wchar_t field_PostProcessInternal[] = L"PostProcessInternal";
    inline static constexpr wchar_t field_TargetDistanceToTarget[] = L"TargetDistanceToTarget";
    inline static constexpr wchar_t field_TrackingSource[] = L"TrackingSource";
};

struct type_LD_TrackingSourceComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_TrackingSourceComponent";
    inline static constexpr wchar_t fn_ClearTrackingTarget[] = L"/Script/OLLightDirector.LD_TrackingSourceComponent:ClearTrackingTarget";
    inline static constexpr wchar_t fn_GetTrackedActor[] = L"/Script/OLLightDirector.LD_TrackingSourceComponent:GetTrackedActor";
    inline static constexpr wchar_t fn_HasExplicitTarget[] = L"/Script/OLLightDirector.LD_TrackingSourceComponent:HasExplicitTarget";
    inline static constexpr wchar_t fn_SetTrackingTarget[] = L"/Script/OLLightDirector.LD_TrackingSourceComponent:SetTrackingTarget";
    inline static constexpr wchar_t fn_TryGetActiveCameraLocation[] = L"/Script/OLLightDirector.LD_TrackingSourceComponent:TryGetActiveCameraLocation";
    inline static constexpr wchar_t fn_TryGetTrackedLocation[] = L"/Script/OLLightDirector.LD_TrackingSourceComponent:TryGetTrackedLocation";
    inline static constexpr wchar_t fn_TryGetVolumeQueryLocation[] = L"/Script/OLLightDirector.LD_TrackingSourceComponent:TryGetVolumeQueryLocation";
    inline static constexpr wchar_t field_GroundHeightMPC[] = L"GroundHeightMPC";
    inline static constexpr wchar_t field_GroundHeightParameterName[] = L"GroundHeightParameterName";
    inline static constexpr wchar_t field_GroundQueryInterval[] = L"GroundQueryInterval";
    inline static constexpr wchar_t field_GroundQueryMode[] = L"GroundQueryMode";
    inline static constexpr wchar_t field_OverrideGroundQueryMode[] = L"OverrideGroundQueryMode";
    inline static constexpr wchar_t field_OverrideVolumeQueryMode[] = L"OverrideVolumeQueryMode";
    inline static constexpr wchar_t field_TrackingMode[] = L"TrackingMode";
    inline static constexpr wchar_t field_TrackingTarget[] = L"TrackingTarget";
    inline static constexpr wchar_t field_VolumeQueryMode[] = L"VolumeQueryMode";
};

struct type_LD_VectorMaterialParameterEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_VectorMaterialParameterEntry";
    inline static constexpr wchar_t field_Name[] = L"Name";
    inline static constexpr wchar_t field_Value[] = L"Value";
    inline static constexpr wchar_t field_bOverride[] = L"bOverride";
};

struct type_LD_VolumeTrackingSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_VolumeTrackingSettings";
    inline static constexpr wchar_t field_OverrideVolumeQueryMode[] = L"OverrideVolumeQueryMode";
    inline static constexpr wchar_t field_VolumeQueryMode[] = L"VolumeQueryMode";
};

struct type_LD_WorldSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.LD_WorldSettings";
    inline static constexpr wchar_t field_DayLightFraction[] = L"DayLightFraction";
    inline static constexpr wchar_t field_bOverride_DayLightFraction[] = L"bOverride_DayLightFraction";
};

struct type_OL_LightDirector
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.OL_LightDirector";
    inline static constexpr wchar_t fn_GetTrackingSource[] = L"/Script/OLLightDirector.OL_LightDirector:GetTrackingSource";
    inline static constexpr wchar_t fn_HandlePossessedPawnChanged[] = L"/Script/OLLightDirector.OL_LightDirector:HandlePossessedPawnChanged";
    inline static constexpr wchar_t fn_RefreshCameraFollowMeshes[] = L"/Script/OLLightDirector.OL_LightDirector:RefreshCameraFollowMeshes";
    inline static constexpr wchar_t fn_RegisterPlayerController[] = L"/Script/OLLightDirector.OL_LightDirector:RegisterPlayerController";
    inline static constexpr wchar_t fn_SetTrackingTarget[] = L"/Script/OLLightDirector.OL_LightDirector:SetTrackingTarget";
    inline static constexpr wchar_t fn_UnregisterPlayerController[] = L"/Script/OLLightDirector.OL_LightDirector:UnregisterPlayerController";
    inline static constexpr wchar_t field_BoundPC[] = L"BoundPC";
    inline static constexpr wchar_t field_BoundPreset[] = L"BoundPreset";
    inline static constexpr wchar_t field_CachedTimeOfDaySubsystem[] = L"CachedTimeOfDaySubsystem";
    inline static constexpr wchar_t field_CameraFollowMeshes[] = L"CameraFollowMeshes";
    inline static constexpr wchar_t field_CameraFollower[] = L"CameraFollower";
    inline static constexpr wchar_t field_CelestialRotation[] = L"CelestialRotation";
    inline static constexpr wchar_t field_ClosestPreset[] = L"ClosestPreset";
    inline static constexpr wchar_t field_DebugIsDay[] = L"DebugIsDay";
    inline static constexpr wchar_t field_DebugMoonAlpha[] = L"DebugMoonAlpha";
    inline static constexpr wchar_t field_DebugMoonPitch[] = L"DebugMoonPitch";
    inline static constexpr wchar_t field_DebugSunAlpha[] = L"DebugSunAlpha";
    inline static constexpr wchar_t field_DebugSunPitch[] = L"DebugSunPitch";
    inline static constexpr wchar_t field_ExponentialHeightFog[] = L"ExponentialHeightFog";
    inline static constexpr wchar_t field_FogFollower[] = L"FogFollower";
    inline static constexpr wchar_t field_Moon[] = L"Moon";
    inline static constexpr wchar_t field_MoonSceneLight[] = L"MoonSceneLight";
    inline static constexpr wchar_t field_PostProcess[] = L"PostProcess";
    inline static constexpr wchar_t field_Preset[] = L"Preset";
    inline static constexpr wchar_t field_Root[] = L"Root";
    inline static constexpr wchar_t field_SkyAtmosphere[] = L"SkyAtmosphere";
    inline static constexpr wchar_t field_SkyLight[] = L"SkyLight";
    inline static constexpr wchar_t field_SkySphere[] = L"SkySphere";
    inline static constexpr wchar_t field_Sun[] = L"Sun";
    inline static constexpr wchar_t field_SunSceneLight[] = L"SunSceneLight";
    inline static constexpr wchar_t field_TotalTime[] = L"TotalTime";
    inline static constexpr wchar_t field_TrackingSource[] = L"TrackingSource";
};

struct type_OL_LightDirectorSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLLightDirector.OL_LightDirectorSubsystem";
    inline static constexpr wchar_t fn_GetDirector[] = L"/Script/OLLightDirector.OL_LightDirectorSubsystem:GetDirector";
    inline static constexpr wchar_t fn_GetFocusTarget[] = L"/Script/OLLightDirector.OL_LightDirectorSubsystem:GetFocusTarget";
    inline static constexpr wchar_t fn_SetDistantFocusEnabled[] = L"/Script/OLLightDirector.OL_LightDirectorSubsystem:SetDistantFocusEnabled";
    inline static constexpr wchar_t fn_SetDistantFocusWeight[] = L"/Script/OLLightDirector.OL_LightDirectorSubsystem:SetDistantFocusWeight";
    inline static constexpr wchar_t fn_SetFocusTarget[] = L"/Script/OLLightDirector.OL_LightDirectorSubsystem:SetFocusTarget";
    inline static constexpr wchar_t field_FocusTarget[] = L"FocusTarget";
    inline static constexpr wchar_t field_LightDirector[] = L"LightDirector";
    inline static constexpr wchar_t field_OnLightDirectorRegistered[] = L"OnLightDirectorRegistered";
    inline static constexpr wchar_t field_OverrideVolumes[] = L"OverrideVolumes";
    inline static constexpr wchar_t field_PendingPCs[] = L"PendingPCs";
};

}
