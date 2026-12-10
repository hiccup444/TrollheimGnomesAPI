#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLAchievements
{
struct type_EOL_StatType
{
    inline static constexpr wchar_t path[] = L"/Script/OLAchievements.EOL_StatType";
    inline static constexpr auto value_Integer = 0;
    inline static constexpr auto value_Float = 1;
    inline static constexpr auto value_EOL_MAX = 2;
};

struct type_OL_AchievementBlueprintFunctionLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLAchievements.OL_AchievementBlueprintFunctionLibrary";
    inline static constexpr wchar_t fn_AddProgressToAchievement[] = L"/Script/OLAchievements.OL_AchievementBlueprintFunctionLibrary:AddProgressToAchievement";
    inline static constexpr wchar_t fn_UnlockAchievement[] = L"/Script/OLAchievements.OL_AchievementBlueprintFunctionLibrary:UnlockAchievement";
};

struct type_OL_AchievementDefinition
{
    inline static constexpr wchar_t path[] = L"/Script/OLAchievements.OL_AchievementDefinition";
    inline static constexpr wchar_t field_AchievementID[] = L"AchievementID";
    inline static constexpr wchar_t field_AchievementTag[] = L"AchievementTag";
};

struct type_OL_AchievementEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLAchievements.OL_AchievementEntry";
    inline static constexpr wchar_t field_Definition[] = L"Definition";
};

struct type_OL_AchievementSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLAchievements.OL_AchievementSubsystem";
    inline static constexpr wchar_t fn_AddProgressToAchievement[] = L"/Script/OLAchievements.OL_AchievementSubsystem:AddProgressToAchievement";
    inline static constexpr wchar_t fn_GetAchievementStat[] = L"/Script/OLAchievements.OL_AchievementSubsystem:GetAchievementStat";
    inline static constexpr wchar_t fn_GetSteamUserStats[] = L"/Script/OLAchievements.OL_AchievementSubsystem:GetSteamUserStats";
    inline static constexpr wchar_t fn_UnlockAchievement[] = L"/Script/OLAchievements.OL_AchievementSubsystem:UnlockAchievement";
    inline static constexpr wchar_t field_SteamUserStats[] = L"SteamUserStats";
};

struct type_OL_PlayerAchievementsRecord
{
    inline static constexpr wchar_t path[] = L"/Script/OLAchievements.OL_PlayerAchievementsRecord";
};

struct type_OL_StatDefinition
{
    inline static constexpr wchar_t path[] = L"/Script/OLAchievements.OL_StatDefinition";
    inline static constexpr wchar_t field_StatID[] = L"StatID";
    inline static constexpr wchar_t field_StatTag[] = L"StatTag";
    inline static constexpr wchar_t field_StatType[] = L"StatType";
};

struct type_OL_SteamUserStats
{
    inline static constexpr wchar_t path[] = L"/Script/OLAchievements.OL_SteamUserStats";
    inline static constexpr wchar_t fn_AddToFloatStat[] = L"/Script/OLAchievements.OL_SteamUserStats:AddToFloatStat";
    inline static constexpr wchar_t fn_AddToIntStat[] = L"/Script/OLAchievements.OL_SteamUserStats:AddToIntStat";
    inline static constexpr wchar_t fn_IsAvailable[] = L"/Script/OLAchievements.OL_SteamUserStats:IsAvailable";
    inline static constexpr wchar_t fn_IsStorePending[] = L"/Script/OLAchievements.OL_SteamUserStats:IsStorePending";
    inline static constexpr wchar_t fn_SetFloatStat[] = L"/Script/OLAchievements.OL_SteamUserStats:SetFloatStat";
    inline static constexpr wchar_t fn_SetIntStat[] = L"/Script/OLAchievements.OL_SteamUserStats:SetIntStat";
    inline static constexpr wchar_t fn_StoreStats[] = L"/Script/OLAchievements.OL_SteamUserStats:StoreStats";
    inline static constexpr wchar_t fn_TryGetFloatStat[] = L"/Script/OLAchievements.OL_SteamUserStats:TryGetFloatStat";
    inline static constexpr wchar_t fn_TryGetIntStat[] = L"/Script/OLAchievements.OL_SteamUserStats:TryGetIntStat";
    inline static constexpr wchar_t field_OnStatsStored[] = L"OnStatsStored";
};

}
