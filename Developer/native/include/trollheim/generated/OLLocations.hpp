#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLLocations
{
struct type_OL_ExclusionZone
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_ExclusionZone";
    inline static constexpr wchar_t field_Points[] = L"Points";
    inline static constexpr wchar_t field_Transform[] = L"Transform";
};

struct type_OL_Location
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_Location";
    inline static constexpr wchar_t fn_GetFragment[] = L"/Script/OLLocations.OL_Location:GetFragment";
    inline static constexpr wchar_t fn_GetGenStreamingDynamic[] = L"/Script/OLLocations.OL_Location:GetGenStreamingDynamic";
    inline static constexpr wchar_t fn_GetLevel[] = L"/Script/OLLocations.OL_Location:GetLevel";
    inline static constexpr wchar_t fn_GetLocationAsset[] = L"/Script/OLLocations.OL_Location:GetLocationAsset";
    inline static constexpr wchar_t fn_GetLocationBounds[] = L"/Script/OLLocations.OL_Location:GetLocationBounds";
    inline static constexpr wchar_t fn_GetLocationDisplayName[] = L"/Script/OLLocations.OL_Location:GetLocationDisplayName";
    inline static constexpr wchar_t fn_GetLocationName[] = L"/Script/OLLocations.OL_Location:GetLocationName";
    inline static constexpr wchar_t fn_GetLocationsWorldSubsystem[] = L"/Script/OLLocations.OL_Location:GetLocationsWorldSubsystem";
    inline static constexpr wchar_t fn_GetStreamingDynamic[] = L"/Script/OLLocations.OL_Location:GetStreamingDynamic";
    inline static constexpr wchar_t fn_GetTransform[] = L"/Script/OLLocations.OL_Location:GetTransform";
    inline static constexpr wchar_t fn_GetWorldPosition[] = L"/Script/OLLocations.OL_Location:GetWorldPosition";
    inline static constexpr wchar_t fn_HasAuthority[] = L"/Script/OLLocations.OL_Location:HasAuthority";
    inline static constexpr wchar_t fn_IsAlwaysLoaded[] = L"/Script/OLLocations.OL_Location:IsAlwaysLoaded";
    inline static constexpr wchar_t fn_IsGenLoaded[] = L"/Script/OLLocations.OL_Location:IsGenLoaded";
    inline static constexpr wchar_t fn_IsLoaded[] = L"/Script/OLLocations.OL_Location:IsLoaded";
    inline static constexpr wchar_t fn_IsPinned[] = L"/Script/OLLocations.OL_Location:IsPinned";
    inline static constexpr wchar_t fn_OnGenLevelLoaded[] = L"/Script/OLLocations.OL_Location:OnGenLevelLoaded";
    inline static constexpr wchar_t fn_OnLevelLoaded[] = L"/Script/OLLocations.OL_Location:OnLevelLoaded";
    inline static constexpr wchar_t field_GenStreamingDynamic[] = L"GenStreamingDynamic";
    inline static constexpr wchar_t field_LocationAsset[] = L"LocationAsset";
    inline static constexpr wchar_t field_OnActivated[] = L"OnActivated";
    inline static constexpr wchar_t field_StreamingDynamic[] = L"StreamingDynamic";
    inline static constexpr wchar_t field_TempActors[] = L"TempActors";
};

struct type_OL_LocationFragment
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_LocationFragment";
};

struct type_OL_LocationGenSource
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_LocationGenSource";
};

struct type_OL_LocationPrimaryDataAsset
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_LocationPrimaryDataAsset";
    inline static constexpr wchar_t fn_HasAnyLevel[] = L"/Script/OLLocations.OL_LocationPrimaryDataAsset:HasAnyLevel";
    inline static constexpr wchar_t fn_IsMigrated[] = L"/Script/OLLocations.OL_LocationPrimaryDataAsset:IsMigrated";
    inline static constexpr wchar_t fn_UsesSplitLevels[] = L"/Script/OLLocations.OL_LocationPrimaryDataAsset:UsesSplitLevels";
    inline static constexpr wchar_t field_AlwaysLoaded[] = L"AlwaysLoaded";
    inline static constexpr wchar_t field_Biomes[] = L"Biomes";
    inline static constexpr wchar_t field_ContentLevel[] = L"ContentLevel";
    inline static constexpr wchar_t field_DisplayName[] = L"DisplayName";
    inline static constexpr wchar_t field_DistanceToSimilar[] = L"DistanceToSimilar";
    inline static constexpr wchar_t field_Fragments[] = L"Fragments";
    inline static constexpr wchar_t field_GenLevel[] = L"GenLevel";
    inline static constexpr wchar_t field_Level[] = L"Level";
    inline static constexpr wchar_t field_LevelBounds[] = L"LevelBounds";
    inline static constexpr wchar_t field_MaxAmount[] = L"MaxAmount";
    inline static constexpr wchar_t field_MinDistanceFromCenter[] = L"MinDistanceFromCenter";
    inline static constexpr wchar_t field_MinZ[] = L"MinZ";
    inline static constexpr wchar_t field_Name[] = L"Name";
    inline static constexpr wchar_t field_OverrideLevelBounds[] = L"OverrideLevelBounds";
    inline static constexpr wchar_t field_SlopeTolerance[] = L"SlopeTolerance";
    inline static constexpr wchar_t field_StreamingDistance[] = L"StreamingDistance";
    inline static constexpr wchar_t field_Tags[] = L"Tags";
    inline static constexpr wchar_t field_TargetDistanceFromStart[] = L"TargetDistanceFromStart";
    inline static constexpr wchar_t field_Thumbnail[] = L"Thumbnail";
    inline static constexpr wchar_t field_ThumbnailSize[] = L"ThumbnailSize";
    inline static constexpr wchar_t field_UseMinDistanceFromCenter[] = L"UseMinDistanceFromCenter";
    inline static constexpr wchar_t field_UseMinZ[] = L"UseMinZ";
    inline static constexpr wchar_t field_UseTargetDistanceFromStart[] = L"UseTargetDistanceFromStart";
};

struct type_OL_LocationSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_LocationSettings";
    inline static constexpr wchar_t field_EditorStreamingRadius[] = L"EditorStreamingRadius";
};

struct type_OL_LocationTypeData
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_LocationTypeData";
    inline static constexpr wchar_t field_Locations[] = L"Locations";
};

struct type_OL_LocationsCheatManagerExtension
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_LocationsCheatManagerExtension";
    inline static constexpr wchar_t fn_LoadAllLocations[] = L"/Script/OLLocations.OL_LocationsCheatManagerExtension:LoadAllLocations";
    inline static constexpr wchar_t fn_LoadClosestLocation[] = L"/Script/OLLocations.OL_LocationsCheatManagerExtension:LoadClosestLocation";
    inline static constexpr wchar_t fn_TeleportToClosestLocation[] = L"/Script/OLLocations.OL_LocationsCheatManagerExtension:TeleportToClosestLocation";
    inline static constexpr wchar_t fn_TeleportToLocation[] = L"/Script/OLLocations.OL_LocationsCheatManagerExtension:TeleportToLocation";
    inline static constexpr wchar_t fn_UnloadAllLocations[] = L"/Script/OLLocations.OL_LocationsCheatManagerExtension:UnloadAllLocations";
    inline static constexpr wchar_t fn_UnloadClosestLocation[] = L"/Script/OLLocations.OL_LocationsCheatManagerExtension:UnloadClosestLocation";
};

struct type_OL_LocationsFinderContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_LocationsFinderContext";
};

struct type_OL_LocationsPlacer
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_LocationsPlacer";
    inline static constexpr wchar_t field_ForcePlaceLocations[] = L"ForcePlaceLocations";
    inline static constexpr wchar_t field_LocationsToPlace[] = L"LocationsToPlace";
};

struct type_OL_LocationsWorldSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem";
    inline static constexpr wchar_t fn_AddNewLocation[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:AddNewLocation";
    inline static constexpr wchar_t fn_Get[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:Get";
    inline static constexpr wchar_t fn_GetActiveLocations[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:GetActiveLocations";
    inline static constexpr wchar_t fn_GetAllLocations[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:GetAllLocations";
    inline static constexpr wchar_t fn_GetFirstLocationFromAsset[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:GetFirstLocationFromAsset";
    inline static constexpr wchar_t fn_GetFirstLocationOfTypeFromPosition[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:GetFirstLocationOfTypeFromPosition";
    inline static constexpr wchar_t fn_GetLocationsByName[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:GetLocationsByName";
    inline static constexpr wchar_t fn_GetLocationsFromAsset[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:GetLocationsFromAsset";
    inline static constexpr wchar_t fn_GetLocationsInBiome[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:GetLocationsInBiome";
    inline static constexpr wchar_t fn_GetLocationsWithTags[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:GetLocationsWithTags";
    inline static constexpr wchar_t fn_GetLocationsWithinRadius[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:GetLocationsWithinRadius";
    inline static constexpr wchar_t fn_GetPendingGenerationLoadCount[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:GetPendingGenerationLoadCount";
    inline static constexpr wchar_t fn_IsCloseToLocationType[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:IsCloseToLocationType";
    inline static constexpr wchar_t fn_IsIntersectingWithAnyLocation[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:IsIntersectingWithAnyLocation";
    inline static constexpr wchar_t fn_PinLegacyLocations[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:PinLegacyLocations";
    inline static constexpr wchar_t fn_RemoveLocation[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:RemoveLocation";
    inline static constexpr wchar_t fn_UnpinAllLocations[] = L"/Script/OLLocations.OL_LocationsWorldSubsystem:UnpinAllLocations";
    inline static constexpr wchar_t field_GenSources[] = L"GenSources";
    inline static constexpr wchar_t field_LoadingGenerationLocations[] = L"LoadingGenerationLocations";
    inline static constexpr wchar_t field_LoadingLocations[] = L"LoadingLocations";
    inline static constexpr wchar_t field_RegisteredLocations[] = L"RegisteredLocations";
    inline static constexpr wchar_t field_Settings[] = L"Settings";
};

struct type_OL_ManagedLocationComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLLocations.OL_ManagedLocationComponent";
    inline static constexpr wchar_t field_Locations[] = L"Locations";
    inline static constexpr wchar_t field_LocationsSubsystem[] = L"LocationsSubsystem";
};

}
