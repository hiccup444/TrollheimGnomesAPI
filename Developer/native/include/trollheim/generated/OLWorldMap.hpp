#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLWorldMap
{
struct type_EOL_MarkerEventType
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.EOL_MarkerEventType";
    inline static constexpr auto value_Added = 0;
    inline static constexpr auto value_Changed = 1;
    inline static constexpr auto value_Removed = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_OL_FeatureLayoutContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_FeatureLayoutContext";
    inline static constexpr wchar_t field_CanvasPosition[] = L"CanvasPosition";
    inline static constexpr wchar_t field_CanvasSize[] = L"CanvasSize";
    inline static constexpr wchar_t field_MapSize[] = L"MapSize";
    inline static constexpr wchar_t field_Marker[] = L"Marker";
    inline static constexpr wchar_t field_ReferenceZoom[] = L"ReferenceZoom";
    inline static constexpr wchar_t field_Zoom[] = L"Zoom";
};

struct type_OL_MapManager
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MapManager";
    inline static constexpr wchar_t fn_AddMarker[] = L"/Script/OLWorldMap.OL_MapManager:AddMarker";
    inline static constexpr wchar_t fn_AddOnMarkerEvent[] = L"/Script/OLWorldMap.OL_MapManager:AddOnMarkerEvent";
    inline static constexpr wchar_t fn_FindMarker[] = L"/Script/OLWorldMap.OL_MapManager:FindMarker";
    inline static constexpr wchar_t fn_GenerateMap[] = L"/Script/OLWorldMap.OL_MapManager:GenerateMap";
    inline static constexpr wchar_t fn_GetActiveTags[] = L"/Script/OLWorldMap.OL_MapManager:GetActiveTags";
    inline static constexpr wchar_t fn_GetMapBounds[] = L"/Script/OLWorldMap.OL_MapManager:GetMapBounds";
    inline static constexpr wchar_t fn_GetMapMaterial[] = L"/Script/OLWorldMap.OL_MapManager:GetMapMaterial";
    inline static constexpr wchar_t fn_GetMapSize[] = L"/Script/OLWorldMap.OL_MapManager:GetMapSize";
    inline static constexpr wchar_t fn_GetMarkerArchetypes[] = L"/Script/OLWorldMap.OL_MapManager:GetMarkerArchetypes";
    inline static constexpr wchar_t fn_GetMarkerCount[] = L"/Script/OLWorldMap.OL_MapManager:GetMarkerCount";
    inline static constexpr wchar_t fn_GetMarkers[] = L"/Script/OLWorldMap.OL_MapManager:GetMarkers";
    inline static constexpr wchar_t fn_GetPixelSize[] = L"/Script/OLWorldMap.OL_MapManager:GetPixelSize";
    inline static constexpr wchar_t fn_GetResolution[] = L"/Script/OLWorldMap.OL_MapManager:GetResolution";
    inline static constexpr wchar_t fn_GetTexturePositionFromUVPosition[] = L"/Script/OLWorldMap.OL_MapManager:GetTexturePositionFromUVPosition";
    inline static constexpr wchar_t fn_GetTexturePositionFromWorldLocation[] = L"/Script/OLWorldMap.OL_MapManager:GetTexturePositionFromWorldLocation";
    inline static constexpr wchar_t fn_GetUVPositionFromWorldLocation[] = L"/Script/OLWorldMap.OL_MapManager:GetUVPositionFromWorldLocation";
    inline static constexpr wchar_t fn_HasMarker[] = L"/Script/OLWorldMap.OL_MapManager:HasMarker";
    inline static constexpr wchar_t fn_IsGenerated[] = L"/Script/OLWorldMap.OL_MapManager:IsGenerated";
    inline static constexpr wchar_t fn_RemoveMarker[] = L"/Script/OLWorldMap.OL_MapManager:RemoveMarker";
    inline static constexpr wchar_t fn_RemoveOnMarkerEvent[] = L"/Script/OLWorldMap.OL_MapManager:RemoveOnMarkerEvent";
    inline static constexpr wchar_t fn_UpdateMarkerLocation[] = L"/Script/OLWorldMap.OL_MapManager:UpdateMarkerLocation";
    inline static constexpr wchar_t fn_UpdateMarkerRotation[] = L"/Script/OLWorldMap.OL_MapManager:UpdateMarkerRotation";
    inline static constexpr wchar_t field_MapMaterial[] = L"MapMaterial";
    inline static constexpr wchar_t field_MapMaterialInstance[] = L"MapMaterialInstance";
    inline static constexpr wchar_t field_MapWorldSize[] = L"MapWorldSize";
    inline static constexpr wchar_t field_Markers[] = L"Markers";
    inline static constexpr wchar_t field_PersistentMarkers[] = L"PersistentMarkers";
    inline static constexpr wchar_t field_Resolution[] = L"Resolution";
};

struct type_OL_MapMarker
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MapMarker";
    inline static constexpr wchar_t field_Archetype[] = L"Archetype";
    inline static constexpr wchar_t field_CategoryTag[] = L"CategoryTag";
    inline static constexpr wchar_t field_DisplayName[] = L"DisplayName";
    inline static constexpr wchar_t field_Features[] = L"Features";
    inline static constexpr wchar_t field_Handle[] = L"Handle";
    inline static constexpr wchar_t field_Location[] = L"Location";
    inline static constexpr wchar_t field_Payloads[] = L"Payloads";
    inline static constexpr wchar_t field_Rotation[] = L"Rotation";
};

struct type_OL_MapUserComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MapUserComponent";
    inline static constexpr wchar_t fn_AddMapToStack[] = L"/Script/OLWorldMap.OL_MapUserComponent:AddMapToStack";
    inline static constexpr wchar_t fn_AddOnTopMapChangedDynamic[] = L"/Script/OLWorldMap.OL_MapUserComponent:AddOnTopMapChangedDynamic";
    inline static constexpr wchar_t fn_GetStackSize[] = L"/Script/OLWorldMap.OL_MapUserComponent:GetStackSize";
    inline static constexpr wchar_t fn_GetTopMap[] = L"/Script/OLWorldMap.OL_MapUserComponent:GetTopMap";
    inline static constexpr wchar_t fn_IsMapOnStack[] = L"/Script/OLWorldMap.OL_MapUserComponent:IsMapOnStack";
    inline static constexpr wchar_t fn_RemoveMapFromStack[] = L"/Script/OLWorldMap.OL_MapUserComponent:RemoveMapFromStack";
    inline static constexpr wchar_t field_MapStack[] = L"MapStack";
};

struct type_OL_MarkerArchetype
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MarkerArchetype";
    inline static constexpr wchar_t field_CategoryTag[] = L"CategoryTag";
    inline static constexpr wchar_t field_DisplayName[] = L"DisplayName";
    inline static constexpr wchar_t field_Features[] = L"Features";
    inline static constexpr wchar_t field_SortOrder[] = L"SortOrder";
    inline static constexpr wchar_t field_bDebugMode[] = L"bDebugMode";
};

struct type_OL_MarkerArray
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MarkerArray";
    inline static constexpr wchar_t field_HandleToIndex[] = L"HandleToIndex";
    inline static constexpr wchar_t field_Items[] = L"Items";
    inline static constexpr wchar_t field_OwningManager[] = L"OwningManager";
};

struct type_OL_MarkerEventDelegateHandle
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MarkerEventDelegateHandle";
};

struct type_OL_MarkerFeature
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MarkerFeature";
    inline static constexpr wchar_t fn_ReceiveHoverChanged[] = L"/Script/OLWorldMap.OL_MarkerFeature:ReceiveHoverChanged";
    inline static constexpr wchar_t field_Handle[] = L"Handle";
    inline static constexpr wchar_t field_MarkerWidget[] = L"MarkerWidget";
    inline static constexpr wchar_t field_OwnedWidgets[] = L"OwnedWidgets";
};

struct type_OL_MarkerFeature_VisibilityBase
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MarkerFeature_VisibilityBase";
};

struct type_OL_MarkerHandle
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MarkerHandle";
    inline static constexpr wchar_t field_ID[] = L"ID";
};

struct type_OL_MarkerRegistrarComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MarkerRegistrarComponent";
    inline static constexpr wchar_t fn_GetActiveHandle[] = L"/Script/OLWorldMap.OL_MarkerRegistrarComponent:GetActiveHandle";
    inline static constexpr wchar_t fn_HasActiveHandle[] = L"/Script/OLWorldMap.OL_MarkerRegistrarComponent:HasActiveHandle";
    inline static constexpr wchar_t fn_Register[] = L"/Script/OLWorldMap.OL_MarkerRegistrarComponent:Register";
    inline static constexpr wchar_t fn_RegisterFromDefaults[] = L"/Script/OLWorldMap.OL_MarkerRegistrarComponent:RegisterFromDefaults";
    inline static constexpr wchar_t fn_TryReconnect[] = L"/Script/OLWorldMap.OL_MarkerRegistrarComponent:TryReconnect";
    inline static constexpr wchar_t fn_Unregister[] = L"/Script/OLWorldMap.OL_MarkerRegistrarComponent:Unregister";
    inline static constexpr wchar_t field_AutoRegisterMarker[] = L"AutoRegisterMarker";
    inline static constexpr wchar_t field_CachedManager[] = L"CachedManager";
    inline static constexpr wchar_t field_MarkerCategory[] = L"MarkerCategory";
    inline static constexpr wchar_t field_RemoveOnEndPlay[] = L"RemoveOnEndPlay";
};

struct type_OL_MarkerSpec
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MarkerSpec";
    inline static constexpr wchar_t field_ArchetypeTag[] = L"ArchetypeTag";
    inline static constexpr wchar_t field_DisplayName[] = L"DisplayName";
    inline static constexpr wchar_t field_IsPersistent[] = L"IsPersistent";
    inline static constexpr wchar_t field_Payloads[] = L"Payloads";
    inline static constexpr wchar_t field_PreferredHandle[] = L"PreferredHandle";
    inline static constexpr wchar_t field_Transform[] = L"Transform";
};

struct type_OL_MarkerWidget
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MarkerWidget";
    inline static constexpr wchar_t fn_ApplyMarkerChange[] = L"/Script/OLWorldMap.OL_MarkerWidget:ApplyMarkerChange";
    inline static constexpr wchar_t fn_DispatchLayout[] = L"/Script/OLWorldMap.OL_MarkerWidget:DispatchLayout";
    inline static constexpr wchar_t fn_GetAttachedFeatures[] = L"/Script/OLWorldMap.OL_MarkerWidget:GetAttachedFeatures";
    inline static constexpr wchar_t fn_GetMarker[] = L"/Script/OLWorldMap.OL_MarkerWidget:GetMarker";
    inline static constexpr wchar_t fn_InitializeFromMarker[] = L"/Script/OLWorldMap.OL_MarkerWidget:InitializeFromMarker";
    inline static constexpr wchar_t fn_SetOverrideShowing[] = L"/Script/OLWorldMap.OL_MarkerWidget:SetOverrideShowing";
    inline static constexpr wchar_t fn_Teardown[] = L"/Script/OLWorldMap.OL_MarkerWidget:Teardown";
    inline static constexpr wchar_t field_AttachedFeatures[] = L"AttachedFeatures";
    inline static constexpr wchar_t field_FeaturesCanvas[] = L"FeaturesCanvas";
    inline static constexpr wchar_t field_Manager[] = L"Manager";
    inline static constexpr wchar_t field_Slots[] = L"Slots";
};

struct type_OL_MarkersBlueprintFunctionLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_MarkersBlueprintFunctionLibrary";
    inline static constexpr wchar_t fn_IsEqualHandle[] = L"/Script/OLWorldMap.OL_MarkersBlueprintFunctionLibrary:IsEqualHandle";
};

struct type_OL_RequestNewMarkerData
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldMap.OL_RequestNewMarkerData";
    inline static constexpr wchar_t field_DisplayName[] = L"DisplayName";
    inline static constexpr wchar_t field_ExistingHandle[] = L"ExistingHandle";
    inline static constexpr wchar_t field_IsPersistent[] = L"IsPersistent";
    inline static constexpr wchar_t field_Location[] = L"Location";
    inline static constexpr wchar_t field_Manager[] = L"Manager";
    inline static constexpr wchar_t field_MarkerArchetypeTag[] = L"MarkerArchetypeTag";
    inline static constexpr wchar_t field_Payloads[] = L"Payloads";
    inline static constexpr wchar_t field_Rotation[] = L"Rotation";
};

}
