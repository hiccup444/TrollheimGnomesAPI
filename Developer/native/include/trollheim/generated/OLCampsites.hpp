#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLCampsites
{
struct type_OL_CampsiteAnchorActor
{
    inline static constexpr wchar_t path[] = L"/Script/OLCampsites.OL_CampsiteAnchorActor";
    inline static constexpr wchar_t fn_OnRep_ActiveCampsiteData[] = L"/Script/OLCampsites.OL_CampsiteAnchorActor:OnRep_ActiveCampsiteData";
    inline static constexpr wchar_t field_ActiveCampsiteData[] = L"ActiveCampsiteData";
    inline static constexpr wchar_t field_SceneRoot[] = L"SceneRoot";
    inline static constexpr wchar_t field_SpawnedActors[] = L"SpawnedActors";
    inline static constexpr wchar_t field_StreamingSettings[] = L"StreamingSettings";
    inline static constexpr wchar_t field_SupportedCampsiteTags[] = L"SupportedCampsiteTags";
};

struct type_OL_CampsiteData
{
    inline static constexpr wchar_t path[] = L"/Script/OLCampsites.OL_CampsiteData";
    inline static constexpr wchar_t field_CampsiteTag[] = L"CampsiteTag";
    inline static constexpr wchar_t field_Occupants[] = L"Occupants";
    inline static constexpr wchar_t field_SelectionWeight[] = L"SelectionWeight";
};

struct type_OL_CampsiteDataList
{
    inline static constexpr wchar_t path[] = L"/Script/OLCampsites.OL_CampsiteDataList";
    inline static constexpr wchar_t field_Datas[] = L"Datas";
};

struct type_OL_CampsiteOccupantSpec
{
    inline static constexpr wchar_t path[] = L"/Script/OLCampsites.OL_CampsiteOccupantSpec";
};

struct type_OL_CampsiteStreamingSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLCampsites.OL_CampsiteStreamingSettings";
    inline static constexpr wchar_t field_CanGoDormant[] = L"CanGoDormant";
    inline static constexpr wchar_t field_ClaimRadius[] = L"ClaimRadius";
    inline static constexpr wchar_t field_DormancyDuration[] = L"DormancyDuration";
    inline static constexpr wchar_t field_ReleaseRadius[] = L"ReleaseRadius";
};

struct type_OL_CampsiteSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLCampsites.OL_CampsiteSubsystem";
    inline static constexpr wchar_t field_CampsiteDatasByTag[] = L"CampsiteDatasByTag";
    inline static constexpr wchar_t field_PendingClaims[] = L"PendingClaims";
    inline static constexpr wchar_t field_RegisteredAnchorActors[] = L"RegisteredAnchorActors";
};

struct type_OL_TaggedSceneComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLCampsites.OL_TaggedSceneComponent";
    inline static constexpr wchar_t fn_GetSocketTag[] = L"/Script/OLCampsites.OL_TaggedSceneComponent:GetSocketTag";
    inline static constexpr wchar_t field_SocketTag[] = L"SocketTag";
};

struct type_PendingCampsiteClaim
{
    inline static constexpr wchar_t path[] = L"/Script/OLCampsites.PendingCampsiteClaim";
    inline static constexpr wchar_t field_AnchorActor[] = L"AnchorActor";
    inline static constexpr wchar_t field_CampsiteData[] = L"CampsiteData";
    inline static constexpr wchar_t field_Tag[] = L"Tag";
};

}
