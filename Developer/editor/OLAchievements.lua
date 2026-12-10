---@meta
do
--- /Script/OLAchievements.EOL_StatType
---@class TG.Script_OLAchievements_EOL_StatType
---@field Integer integer
---@field Float integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLAchievements.OL_AchievementBlueprintFunctionLibrary
---@class TG.Script_OLAchievements_OL_AchievementBlueprintFunctionLibrary
---@field AddProgressToAchievement fun(self: TG.Script_OLAchievements_OL_AchievementBlueprintFunctionLibrary, PlayerController: any, AchievementTag: any, AmountToAdd: number)
---@field UnlockAchievement fun(self: TG.Script_OLAchievements_OL_AchievementBlueprintFunctionLibrary, PlayerController: any, AchievementTag: any)
local declaration = {}
end

do
--- /Script/OLAchievements.OL_AchievementDefinition
---@class TG.Script_OLAchievements_OL_AchievementDefinition
---@field AchievementID string
---@field AchievementTag any
local declaration = {}
end

do
--- /Script/OLAchievements.OL_AchievementEntry
---@class TG.Script_OLAchievements_OL_AchievementEntry
---@field Definition TG.Script_OLAchievements_OL_AchievementDefinition
local declaration = {}
end

do
--- /Script/OLAchievements.OL_AchievementSubsystem
---@class TG.Script_OLAchievements_OL_AchievementSubsystem
---@field SteamUserStats TG.Script_OLAchievements_OL_SteamUserStats
---@field AddProgressToAchievement fun(self: TG.Script_OLAchievements_OL_AchievementSubsystem, PlayerState: any, AchievementTag: any, AmountToAdd: number)
---@field GetAchievementStat fun(self: TG.Script_OLAchievements_OL_AchievementSubsystem, PlayerState: any, AchievementTag: any): number
---@field GetSteamUserStats fun(self: TG.Script_OLAchievements_OL_AchievementSubsystem): TG.Script_OLAchievements_OL_SteamUserStats
---@field UnlockAchievement fun(self: TG.Script_OLAchievements_OL_AchievementSubsystem, PlayerState: any, AchievementTag: any)
local declaration = {}
end

do
--- /Script/OLAchievements.OL_PlayerAchievementsRecord
---@class TG.Script_OLAchievements_OL_PlayerAchievementsRecord
local declaration = {}
end

do
--- /Script/OLAchievements.OL_StatDefinition
---@class TG.Script_OLAchievements_OL_StatDefinition
---@field StatID string
---@field StatTag any
---@field StatType integer
local declaration = {}
end

do
--- /Script/OLAchievements.OL_SteamUserStats
---@class TG.Script_OLAchievements_OL_SteamUserStats
---@field OnStatsStored any
---@field AddToFloatStat fun(self: TG.Script_OLAchievements_OL_SteamUserStats, StatID: string, AmountToAdd: number): boolean
---@field AddToIntStat fun(self: TG.Script_OLAchievements_OL_SteamUserStats, StatID: string, AmountToAdd: integer): boolean
---@field IsAvailable fun(self: TG.Script_OLAchievements_OL_SteamUserStats): boolean
---@field IsStorePending fun(self: TG.Script_OLAchievements_OL_SteamUserStats): boolean
---@field SetFloatStat fun(self: TG.Script_OLAchievements_OL_SteamUserStats, StatID: string, Value: number): boolean
---@field SetIntStat fun(self: TG.Script_OLAchievements_OL_SteamUserStats, StatID: string, Value: integer): boolean
---@field StoreStats fun(self: TG.Script_OLAchievements_OL_SteamUserStats): boolean
---@field TryGetFloatStat fun(self: TG.Script_OLAchievements_OL_SteamUserStats, StatID: string, OutValue: number): boolean
---@field TryGetIntStat fun(self: TG.Script_OLAchievements_OL_SteamUserStats, StatID: string, OutValue: integer): boolean
local declaration = {}
end
