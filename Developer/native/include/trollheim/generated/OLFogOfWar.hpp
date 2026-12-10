#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLFogOfWar
{
struct type_OL_FogOfWarBuffer
{
    inline static constexpr wchar_t path[] = L"/Script/OLFogOfWar.OL_FogOfWarBuffer";
};

struct type_OL_FogOfWarGenSource
{
    inline static constexpr wchar_t path[] = L"/Script/OLFogOfWar.OL_FogOfWarGenSource";
    inline static constexpr wchar_t fn_GetIsPositionDirty[] = L"/Script/OLFogOfWar.OL_FogOfWarGenSource:GetIsPositionDirty";
    inline static constexpr wchar_t fn_GetPosition[] = L"/Script/OLFogOfWar.OL_FogOfWarGenSource:GetPosition";
    inline static constexpr wchar_t fn_InitializeFrom[] = L"/Script/OLFogOfWar.OL_FogOfWarGenSource:InitializeFrom";
    inline static constexpr wchar_t fn_Invalidate[] = L"/Script/OLFogOfWar.OL_FogOfWarGenSource:Invalidate";
    inline static constexpr wchar_t fn_InvalidateDirty[] = L"/Script/OLFogOfWar.OL_FogOfWarGenSource:InvalidateDirty";
    inline static constexpr wchar_t fn_OnGenSourceViewActorEndPlay[] = L"/Script/OLFogOfWar.OL_FogOfWarGenSource:OnGenSourceViewActorEndPlay";
    inline static constexpr wchar_t field_DistanceForUpdate[] = L"DistanceForUpdate";
    inline static constexpr wchar_t field_GenSourceViewActor[] = L"GenSourceViewActor";
};

struct type_OL_FogOfWarSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystem";
    inline static constexpr wchar_t fn_ApplyFogOfWarToMaterial[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystem:ApplyFogOfWarToMaterial";
    inline static constexpr wchar_t fn_GetFogOfWarTexture[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystem:GetFogOfWarTexture";
    inline static constexpr wchar_t fn_GetSubsystem[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystem:GetSubsystem";
    inline static constexpr wchar_t fn_InitializeFogOfWar[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystem:InitializeFogOfWar";
    inline static constexpr wchar_t fn_IsFogOfWarRevealed[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystem:IsFogOfWarRevealed";
    inline static constexpr wchar_t fn_IsUVPositionRevealed[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystem:IsUVPositionRevealed";
    inline static constexpr wchar_t fn_IsWorldPositionRevealed[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystem:IsWorldPositionRevealed";
    inline static constexpr wchar_t fn_ModifyFogOfWar[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystem:ModifyFogOfWar";
    inline static constexpr wchar_t fn_PauseFogOfWar[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystem:PauseFogOfWar";
    inline static constexpr wchar_t fn_ResumeFogOfWar[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystem:ResumeFogOfWar";
    inline static constexpr wchar_t field_FogOfWarTexture[] = L"FogOfWarTexture";
    inline static constexpr wchar_t field_RegisteredGenSources[] = L"RegisteredGenSources";
};

struct type_OL_FogOfWarSubsystemActor
{
    inline static constexpr wchar_t path[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystemActor";
    inline static constexpr wchar_t fn_OnRep_FogOfWar[] = L"/Script/OLFogOfWar.OL_FogOfWarSubsystemActor:OnRep_FogOfWar";
    inline static constexpr wchar_t field_Buffer[] = L"Buffer";
    inline static constexpr wchar_t field_MapSize[] = L"MapSize";
};

}
