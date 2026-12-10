---@meta
do
--- /Script/OLLightDirector.ELD_CelestialLight
---@class TG.Script_OLLightDirector_ELD_CelestialLight
---@field Sun integer
---@field Moon integer
---@field ELD_MAX integer
local declaration = {}
end

do
--- /Script/OLLightDirector.ELD_FollowerHeightMode
---@class TG.Script_OLLightDirector_ELD_FollowerHeightMode
---@field KeepOwnHeight integer
---@field FollowTarget integer
---@field SnapToGround integer
---@field ELD_MAX integer
local declaration = {}
end

do
--- /Script/OLLightDirector.ELD_TrackingMode
---@class TG.Script_OLLightDirector_ELD_TrackingMode
---@field TargetActor integer
---@field PlayerPawn integer
---@field ActiveCamera integer
---@field ELD_MAX integer
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_CameraFollowMeshEntry
---@class TG.Script_OLLightDirector_LD_CameraFollowMeshEntry
---@field Material any
---@field MaxHeightZ number
---@field Mesh any
---@field Scale any
---@field UseMaxHeightZ boolean
---@field VisibleInRayTracing boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_CameraFollowerSettings
---@class TG.Script_OLLightDirector_LD_CameraFollowerSettings
---@field HeightClampZ number
---@field HeightMode integer
---@field HeightOffset number
---@field InterpSpeed number
---@field Meshes any
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_CelestialAngleFadeRange
---@class TG.Script_OLLightDirector_LD_CelestialAngleFadeRange
---@field FadeEndDeg number
---@field FadeStartDeg number
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_CelestialHorizonWindow
---@class TG.Script_OLLightDirector_LD_CelestialHorizonWindow
---@field Rise number
---@field Set number
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_CelestialRotationComponent
---@class TG.Script_OLLightDirector_LD_CelestialRotationComponent
---@field GetCelestialCyclePhase fun(self: TG.Script_OLLightDirector_LD_CelestialRotationComponent): number
---@field GetCelestialElevationPhase fun(self: TG.Script_OLLightDirector_LD_CelestialRotationComponent): number
---@field GetMoonAlpha fun(self: TG.Script_OLLightDirector_LD_CelestialRotationComponent): number
---@field GetMoonRotationForLights fun(self: TG.Script_OLLightDirector_LD_CelestialRotationComponent): any
---@field GetMoonRotationRaw fun(self: TG.Script_OLLightDirector_LD_CelestialRotationComponent): any
---@field GetSunAlpha fun(self: TG.Script_OLLightDirector_LD_CelestialRotationComponent): number
---@field GetSunRotationForLights fun(self: TG.Script_OLLightDirector_LD_CelestialRotationComponent): any
---@field GetSunRotationRaw fun(self: TG.Script_OLLightDirector_LD_CelestialRotationComponent): any
---@field TryGetLightAboveHorizon fun(self: TG.Script_OLLightDirector_LD_CelestialRotationComponent, OutIndex: integer, OutRotator: any): boolean
---@field Update fun(self: TG.Script_OLLightDirector_LD_CelestialRotationComponent, TotalNormalizedTimePassed: number)
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_CelstialRotationSettings
---@class TG.Script_OLLightDirector_LD_CelstialRotationSettings
---@field DayTimeCycleBlendCurve any
---@field DirectionalLightMinAltitudeDeg number
---@field DirectionalLightOffsetDeg number
---@field LockMoonAltitude boolean
---@field MoonAboveHorizonFractionScale number
---@field MoonAzimuthOffsetDegrees number
---@field MoonCycleDays integer
---@field MoonLightFadeRange TG.Script_OLLightDirector_LD_CelestialAngleFadeRange
---@field MoonNoonAltitudeDeg number
---@field MoonSunGateOffsetDeg number
---@field NightTimeCycleBlendCurve any
---@field SkyAzimuthOffsetDeg number
---@field SunDepthDeg number
---@field SunLightFadeRange TG.Script_OLLightDirector_LD_CelestialAngleFadeRange
---@field SunNoonAltitudeDeg number
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_CollectionParameterDynamicSettings
---@class TG.Script_OLLightDirector_LD_CollectionParameterDynamicSettings
---@field Collection any
---@field ParameterEntries TG.Script_OLLightDirector_LD_MaterialParameterEntries
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_CollectionParameterSettings
---@class TG.Script_OLLightDirector_LD_CollectionParameterSettings
---@field Collection any
---@field MaterialParameterToggles TG.Script_OLLightDirector_LD_MaterialParameterToggles
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_DayNightOverride
---@class TG.Script_OLLightDirector_LD_DayNightOverride
---@field FogSettings TG.Script_OLLightDirector_LD_ExponentialFogDynamicSettings
---@field MaterialParameterCollections any
---@field Name any
---@field PostProcessMaterialSettings TG.Script_OLLightDirector_LD_PostProcessMaterialDynamicSettings
---@field PostProcessSettings TG.Script_OLLightDirector_LD_PostProcessDynamicSettings
---@field SkyAtmosphereSettings TG.Script_OLLightDirector_LD_SkyAtmosphereDynamicSettings
---@field SkyLightSetting TG.Script_OLLightDirector_LD_SkyLightDynamicSettings
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_DirectionalLightComponent
---@class TG.Script_OLLightDirector_LD_DirectionalLightComponent
---@field BaseIntensity number
---@field SceneLight TG.Script_OLLightDirector_LD_DirectionalLightComponent
---@field ApplyDynamicSettings fun(self: TG.Script_OLLightDirector_LD_DirectionalLightComponent, DynamicSettings: TG.Script_OLLightDirector_LD_DirectionalLightDynamicSettings)
---@field ApplySettings fun(self: TG.Script_OLLightDirector_LD_DirectionalLightComponent, StaticSettings: TG.Script_OLLightDirector_LD_DirectionalLightSettings)
---@field Update fun(self: TG.Script_OLLightDirector_LD_DirectionalLightComponent, IntensityAlpha: number)
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_DirectionalLightDynamicSettings
---@class TG.Script_OLLightDirector_LD_DirectionalLightDynamicSettings
---@field BloomScale number
---@field IndirectLightingIntensity number
---@field LightColor any
---@field Temperature number
---@field VolumetricScatteringIntensity number
---@field bOverride_BloomScale boolean
---@field bOverride_IndirectLightingIntensity boolean
---@field bOverride_LightColor boolean
---@field bOverride_Temperature boolean
---@field bOverride_VolumetricScatteringIntensity boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_DirectionalLightSettings
---@class TG.Script_OLLightDirector_LD_DirectionalLightSettings
---@field AtmosphereSunLight boolean
---@field BloomScale number
---@field BloomShaft boolean
---@field DisableShadowsBelowHorizon boolean
---@field DistanceFieldShadowDistance number
---@field IndirectLightingIntensity number
---@field Intensity number
---@field LightColor any
---@field LightShaftOcclusion boolean
---@field LightSourceAngle number
---@field OcclusionDepthRange number
---@field OcclusionMaskDarkness number
---@field RayTracedShadows boolean
---@field SceneLightSettings TG.Script_OLLightDirector_LD_SceneLightOverrideSettings
---@field SceneLightSettingsSeeded boolean
---@field ShadowDisableAltitudeDeg number
---@field Temperature number
---@field UseSeparateSceneLight boolean
---@field UseTemperature boolean
---@field VolumetricScatteringIntensity number
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_DynamicPreset
---@class TG.Script_OLLightDirector_LD_DynamicPreset
---@field DawnDusk TG.Script_OLLightDirector_LD_DayNightOverride
---@field Day TG.Script_OLLightDirector_LD_DayNightOverride
---@field EnvironmentOverrides any
---@field MaterialParameterCollections any
---@field Night TG.Script_OLLightDirector_LD_DayNightOverride
---@field PostProcessMaterialSettings TG.Script_OLLightDirector_LD_PostProcessMaterialSettings
---@field PostProcessSettings any
---@field PostProcessSettingsDepthOfFieldSettings TG.Script_OLLightDirector_LD_PostProcessDepthOfFieldSettings
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_EnvironmentOverrideVolume
---@class TG.Script_OLLightDirector_LD_EnvironmentOverrideVolume
---@field BlendTime number
---@field EnvironmentTag any
---@field Priority integer
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_ExponentialFogDynamicSettings
---@class TG.Script_OLLightDirector_LD_ExponentialFogDynamicSettings
---@field CutOffDistance number
---@field Density number
---@field FogInscatteringColor any
---@field FogMaxOpacity number
---@field HeightFalloff number
---@field ScatteringDistribution number
---@field StartDistance number
---@field VolumetricAlbedo any
---@field VolumetricEmissiveColor any
---@field VolumetricExtinctionScale number
---@field VolumetricScatteringDistribution number
---@field VolumetricViewDistance number
---@field bOverride_CutOffDistance boolean
---@field bOverride_Density boolean
---@field bOverride_FogInscatteringColor boolean
---@field bOverride_FogMaxOpacity boolean
---@field bOverride_HeightFalloff boolean
---@field bOverride_ScatteringDistribution boolean
---@field bOverride_StartDistance boolean
---@field bOverride_VolumetricAlbedo boolean
---@field bOverride_VolumetricEmissiveColor boolean
---@field bOverride_VolumetricExtinctionScale boolean
---@field bOverride_VolumetricScatteringDistribution boolean
---@field bOverride_VolumetricViewDistance boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_ExponentialFogSettings
---@class TG.Script_OLLightDirector_LD_ExponentialFogSettings
---@field HeightClampZ number
---@field HeightOffset number
---@field HeightQueryInterval number
---@field InscatteringColorCubemap any
---@field SkyAtmosphereAmbientContributionColorScale any
---@field VolumetricNearFadeInDistance number
---@field VolumetricStartDistance number
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_FollowerChildHeightCap
---@class TG.Script_OLLightDirector_LD_FollowerChildHeightCap
---@field Child any
---@field MaxHeightZ number
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_GroundFogSettings
---@class TG.Script_OLLightDirector_LD_GroundFogSettings
---@field IsOverride boolean
---@field UseVolumetricGroundFog boolean
---@field VolumetricFogScale any
---@field VolumetricMaterial any
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_GroundFogSettingsDynamic
---@class TG.Script_OLLightDirector_LD_GroundFogSettingsDynamic
---@field Albedo any
---@field ExtinctionScale number
---@field GroundDistance number
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_GroundTrackingSettings
---@class TG.Script_OLLightDirector_LD_GroundTrackingSettings
---@field GroundHeightMPC any
---@field GroundHeightParameterName any
---@field GroundQueryMode integer
---@field OverrideGroundQueryMode boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_MaterialParameterEntries
---@class TG.Script_OLLightDirector_LD_MaterialParameterEntries
---@field ScalarParameterEntries any
---@field VectorParameterEntries any
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_MaterialParameterToggle
---@class TG.Script_OLLightDirector_LD_MaterialParameterToggle
---@field InUse boolean
---@field Name any
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_MaterialParameterToggles
---@class TG.Script_OLLightDirector_LD_MaterialParameterToggles
---@field ScalarParameterToggles any
---@field VectorParameterToggles any
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_OverridePreset
---@class TG.Script_OLLightDirector_LD_OverridePreset
---@field DawnDusk TG.Script_OLLightDirector_LD_DayNightOverride
---@field Day TG.Script_OLLightDirector_LD_DayNightOverride
---@field Night TG.Script_OLLightDirector_LD_DayNightOverride
---@field ParentPreset TG.Script_OLLightDirector_LD_DynamicPreset
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_PostProcessDepthOfFieldSettings
---@class TG.Script_OLLightDirector_LD_PostProcessDepthOfFieldSettings
---@field BlendCurve any
---@field DistanceEasingSpeed number
---@field DistantFocusDistance number
---@field DistantFocusEasingSpeed number
---@field DistantFocusSensorWidth number
---@field FocusSocketName any
---@field MaxFocalDepth number
---@field MaxSensorWidth number
---@field MinFocalDepth number
---@field MinSensorWidth number
---@field TargetPosParameterName any
---@field TrackingTargetMPC any
---@field UpdateIntervalSeconds number
---@field bOverride_MaxFocalDepth boolean
---@field bOverride_MaxSensorWidth boolean
---@field bOverride_MinFocalDepth boolean
---@field bOverride_MinSensorWidth boolean
---@field bOverride_TrackingTargetMPC boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_PostProcessDynamicSettings
---@class TG.Script_OLLightDirector_LD_PostProcessDynamicSettings
---@field ExposureCompensation number
---@field MaxEV100 number
---@field MinEV100 number
---@field Temperature number
---@field bOverride_ExposureCompensation boolean
---@field bOverride_MaxEV100 boolean
---@field bOverride_MinEV100 boolean
---@field bOverride_Temperature boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_PostProcessMaterialDynamicSettings
---@class TG.Script_OLLightDirector_LD_PostProcessMaterialDynamicSettings
---@field ParameterEntries TG.Script_OLLightDirector_LD_MaterialParameterEntries
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_PostProcessMaterialSettings
---@class TG.Script_OLLightDirector_LD_PostProcessMaterialSettings
---@field MaterialParameterToggles TG.Script_OLLightDirector_LD_MaterialParameterToggles
---@field PostProcessMaterial any
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_Preset
---@class TG.Script_OLLightDirector_LD_Preset
---@field BoundDynamicPreset TG.Script_OLLightDirector_LD_DynamicPreset
---@field CameraFollowerSettings TG.Script_OLLightDirector_LD_CameraFollowerSettings
---@field CelestialRotationSettings TG.Script_OLLightDirector_LD_CelstialRotationSettings
---@field DynamicOverrides TG.Script_OLLightDirector_LD_DynamicPreset
---@field ExponentialHeightFogSettings TG.Script_OLLightDirector_LD_ExponentialFogSettings
---@field GroundTrackingSettings TG.Script_OLLightDirector_LD_GroundTrackingSettings
---@field MoonLightSettings TG.Script_OLLightDirector_LD_DirectionalLightSettings
---@field ScalibalitySettings TG.Script_OLLightDirector_LD_ScalibalitySettings
---@field SkyAtmosphereSettings TG.Script_OLLightDirector_LD_SkyAtmosphereSettings
---@field SkyLightSettings TG.Script_OLLightDirector_LD_SkylightSettings
---@field SkySettings TG.Script_OLLightDirector_LD_SkySettings
---@field SunLightSettings TG.Script_OLLightDirector_LD_DirectionalLightSettings
---@field VolumeTrackingSettings TG.Script_OLLightDirector_LD_VolumeTrackingSettings
---@field WorldSettings TG.Script_OLLightDirector_LD_WorldSettings
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_ScalarMaterialParamaterEntry
---@class TG.Script_OLLightDirector_LD_ScalarMaterialParamaterEntry
---@field Name any
---@field Value number
---@field bOverride boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_ScalibalitySettings
---@class TG.Script_OLLightDirector_LD_ScalibalitySettings
---@field FogMultiplier number
---@field SkyLightMultiplier number
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_SceneLightOverrideSettings
---@class TG.Script_OLLightDirector_LD_SceneLightOverrideSettings
---@field IndirectLightingIntensity number
---@field Intensity number
---@field LightColor any
---@field LightSourceAngle number
---@field Temperature number
---@field UseTemperature boolean
---@field VolumetricScatteringIntensity number
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_SkyAtmosphereDynamicSettings
---@class TG.Script_OLLightDirector_LD_SkyAtmosphereDynamicSettings
---@field Absorption any
---@field AbsorptionScale number
---@field GroundAlbedo any
---@field GroundRadius number
---@field HeightFogContribution number
---@field MieAbsorptionScale number
---@field MieScatteringScale number
---@field RayleighScattering any
---@field RayleighScatteringScale number
---@field SkyAndAerialPerspectiveLuminanceFactor any
---@field SkyLuminanceFactor any
---@field bOverride_Absorption boolean
---@field bOverride_AbsorptionScale boolean
---@field bOverride_GroundAlbedo boolean
---@field bOverride_GroundRadius boolean
---@field bOverride_HeightFogContribution boolean
---@field bOverride_MieAbsorptionScale boolean
---@field bOverride_MieScatteringScale boolean
---@field bOverride_RayleighScattering boolean
---@field bOverride_RayleighScatteringScale boolean
---@field bOverride_SkyAndAerialPerspectiveLuminanceFactor boolean
---@field bOverride_SkyLuminanceFactor boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_SkyAtmosphereSettings
---@class TG.Script_OLLightDirector_LD_SkyAtmosphereSettings
---@field AerialPerspectiveStartDepth number
---@field AerialPerspectiveViewDistanceScale number
---@field AtmosphereHeight number
---@field MultiScatteringFactor number
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_SkyDynamicSettings
---@class TG.Script_OLLightDirector_LD_SkyDynamicSettings
---@field ParameterEntries TG.Script_OLLightDirector_LD_MaterialParameterEntries
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_SkyLightDynamicSettings
---@class TG.Script_OLLightDirector_LD_SkyLightDynamicSettings
---@field IndirectLightIntensity number
---@field IntensityScale number
---@field LightColor any
---@field VolumetricScatteringIntensity number
---@field bOverride_IndirectLightIntensity boolean
---@field bOverride_IntensityScale boolean
---@field bOverride_LightColor boolean
---@field bOverride_VolumetricScatteringIntensity boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_SkySettings
---@class TG.Script_OLLightDirector_LD_SkySettings
---@field MaterialParameterCollection any
---@field SkyMaterial any
---@field SkySphereMesh any
---@field SkySphereScale any
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_SkySphereComponent
---@class TG.Script_OLLightDirector_LD_SkySphereComponent
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_SkylightSettings
---@class TG.Script_OLLightDirector_LD_SkylightSettings
---@field Contrast number
---@field CubeMap any
---@field HWRTOffIntensityMultiplier number
---@field LowerHemisphereColor any
---@field MinOcclusion number
---@field OcclusionCombineMode integer
---@field OcclusionExponent number
---@field OcclusionMaxDistance number
---@field OcclusionTint any
---@field bLowerHemisphereIsBlack boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_TargetFollowerComponent
---@class TG.Script_OLLightDirector_LD_TargetFollowerComponent
---@field ChildHeightCaps any
---@field FollowXY boolean
---@field HeightClampZ number
---@field HeightMode integer
---@field HeightOffset number
---@field InterpSpeed number
---@field OverrideTrackingMode boolean
---@field TrackingMode integer
---@field TrackingSource any
---@field SetHeightClampZ fun(self: TG.Script_OLLightDirector_LD_TargetFollowerComponent, InHeightClampZ: number)
---@field SetHeightOffset fun(self: TG.Script_OLLightDirector_LD_TargetFollowerComponent, NewHeightOffset: number)
---@field SetTrackingSource fun(self: TG.Script_OLLightDirector_LD_TargetFollowerComponent, InSource: TG.Script_OLLightDirector_LD_TrackingSourceComponent)
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_TrackingPostProcessComponent
---@class TG.Script_OLLightDirector_LD_TrackingPostProcessComponent
---@field DistanceToTarget number
---@field FocusTarget any
---@field PostProcessInternal any
---@field TargetDistanceToTarget number
---@field TrackingSource any
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_TrackingSourceComponent
---@class TG.Script_OLLightDirector_LD_TrackingSourceComponent
---@field GroundHeightMPC any
---@field GroundHeightParameterName any
---@field GroundQueryInterval number
---@field GroundQueryMode integer
---@field OverrideGroundQueryMode boolean
---@field OverrideVolumeQueryMode boolean
---@field TrackingMode integer
---@field TrackingTarget any
---@field VolumeQueryMode integer
---@field ClearTrackingTarget fun(self: TG.Script_OLLightDirector_LD_TrackingSourceComponent)
---@field GetTrackedActor fun(self: TG.Script_OLLightDirector_LD_TrackingSourceComponent): any
---@field HasExplicitTarget fun(self: TG.Script_OLLightDirector_LD_TrackingSourceComponent): boolean
---@field SetTrackingTarget fun(self: TG.Script_OLLightDirector_LD_TrackingSourceComponent, NewTarget: any)
---@field TryGetActiveCameraLocation fun(self: TG.Script_OLLightDirector_LD_TrackingSourceComponent, OutLocation: any): boolean
---@field TryGetTrackedLocation fun(self: TG.Script_OLLightDirector_LD_TrackingSourceComponent, OutLocation: any): boolean
---@field TryGetVolumeQueryLocation fun(self: TG.Script_OLLightDirector_LD_TrackingSourceComponent, OutLocation: any): boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_VectorMaterialParameterEntry
---@class TG.Script_OLLightDirector_LD_VectorMaterialParameterEntry
---@field Name any
---@field Value any
---@field bOverride boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_VolumeTrackingSettings
---@class TG.Script_OLLightDirector_LD_VolumeTrackingSettings
---@field OverrideVolumeQueryMode boolean
---@field VolumeQueryMode integer
local declaration = {}
end

do
--- /Script/OLLightDirector.LD_WorldSettings
---@class TG.Script_OLLightDirector_LD_WorldSettings
---@field DayLightFraction number
---@field bOverride_DayLightFraction boolean
local declaration = {}
end

do
--- /Script/OLLightDirector.OL_LightDirector
---@class TG.Script_OLLightDirector_OL_LightDirector
---@field BoundPC any
---@field BoundPreset TG.Script_OLLightDirector_LD_Preset
---@field CachedTimeOfDaySubsystem any
---@field CameraFollowMeshes any
---@field CameraFollower TG.Script_OLLightDirector_LD_TargetFollowerComponent
---@field CelestialRotation TG.Script_OLLightDirector_LD_CelestialRotationComponent
---@field ClosestPreset any
---@field DebugIsDay boolean
---@field DebugMoonAlpha number
---@field DebugMoonPitch number
---@field DebugSunAlpha number
---@field DebugSunPitch number
---@field ExponentialHeightFog any
---@field FogFollower TG.Script_OLLightDirector_LD_TargetFollowerComponent
---@field Moon TG.Script_OLLightDirector_LD_DirectionalLightComponent
---@field MoonSceneLight TG.Script_OLLightDirector_LD_DirectionalLightComponent
---@field PostProcess TG.Script_OLLightDirector_LD_TrackingPostProcessComponent
---@field Preset TG.Script_OLLightDirector_LD_Preset
---@field Root any
---@field SkyAtmosphere any
---@field SkyLight any
---@field SkySphere TG.Script_OLLightDirector_LD_SkySphereComponent
---@field Sun TG.Script_OLLightDirector_LD_DirectionalLightComponent
---@field SunSceneLight TG.Script_OLLightDirector_LD_DirectionalLightComponent
---@field TotalTime number
---@field TrackingSource TG.Script_OLLightDirector_LD_TrackingSourceComponent
---@field GetTrackingSource fun(self: TG.Script_OLLightDirector_OL_LightDirector): TG.Script_OLLightDirector_LD_TrackingSourceComponent
---@field HandlePossessedPawnChanged fun(self: TG.Script_OLLightDirector_OL_LightDirector, OldPawn: any, NewPawn: any)
---@field RefreshCameraFollowMeshes fun(self: TG.Script_OLLightDirector_OL_LightDirector)
---@field RegisterPlayerController fun(self: TG.Script_OLLightDirector_OL_LightDirector, InPC: any)
---@field SetTrackingTarget fun(self: TG.Script_OLLightDirector_OL_LightDirector, Pawn: any)
---@field UnregisterPlayerController fun(self: TG.Script_OLLightDirector_OL_LightDirector, InPC: any)
local declaration = {}
end

do
--- /Script/OLLightDirector.OL_LightDirectorSubsystem
---@class TG.Script_OLLightDirector_OL_LightDirectorSubsystem
---@field FocusTarget any
---@field LightDirector any
---@field OnLightDirectorRegistered any
---@field OverrideVolumes any
---@field PendingPCs any
---@field GetDirector fun(self: TG.Script_OLLightDirector_OL_LightDirectorSubsystem): TG.Script_OLLightDirector_OL_LightDirector
---@field GetFocusTarget fun(self: TG.Script_OLLightDirector_OL_LightDirectorSubsystem): any
---@field SetDistantFocusEnabled fun(self: TG.Script_OLLightDirector_OL_LightDirectorSubsystem, bEnabled: boolean)
---@field SetDistantFocusWeight fun(self: TG.Script_OLLightDirector_OL_LightDirectorSubsystem, Weight: number)
---@field SetFocusTarget fun(self: TG.Script_OLLightDirector_OL_LightDirectorSubsystem, Target: any)
local declaration = {}
end
