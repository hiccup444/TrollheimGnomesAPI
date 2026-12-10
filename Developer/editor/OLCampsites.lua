---@meta
do
--- /Script/OLCampsites.OL_CampsiteAnchorActor
---@class TG.Script_OLCampsites_OL_CampsiteAnchorActor
---@field ActiveCampsiteData TG.Script_OLCampsites_OL_CampsiteData
---@field SceneRoot any
---@field SpawnedActors any
---@field StreamingSettings TG.Script_OLCampsites_OL_CampsiteStreamingSettings
---@field SupportedCampsiteTags any
---@field OnRep_ActiveCampsiteData fun(self: TG.Script_OLCampsites_OL_CampsiteAnchorActor)
local declaration = {}
end

do
--- /Script/OLCampsites.OL_CampsiteData
---@class TG.Script_OLCampsites_OL_CampsiteData
---@field CampsiteTag any
---@field Occupants any
---@field SelectionWeight number
local declaration = {}
end

do
--- /Script/OLCampsites.OL_CampsiteDataList
---@class TG.Script_OLCampsites_OL_CampsiteDataList
---@field Datas any
local declaration = {}
end

do
--- /Script/OLCampsites.OL_CampsiteOccupantSpec
---@class TG.Script_OLCampsites_OL_CampsiteOccupantSpec
local declaration = {}
end

do
--- /Script/OLCampsites.OL_CampsiteStreamingSettings
---@class TG.Script_OLCampsites_OL_CampsiteStreamingSettings
---@field CanGoDormant boolean
---@field ClaimRadius number
---@field DormancyDuration number
---@field ReleaseRadius number
local declaration = {}
end

do
--- /Script/OLCampsites.OL_CampsiteSubsystem
---@class TG.Script_OLCampsites_OL_CampsiteSubsystem
---@field CampsiteDatasByTag any
---@field PendingClaims any
---@field RegisteredAnchorActors any
local declaration = {}
end

do
--- /Script/OLCampsites.OL_TaggedSceneComponent
---@class TG.Script_OLCampsites_OL_TaggedSceneComponent
---@field SocketTag any
---@field GetSocketTag fun(self: TG.Script_OLCampsites_OL_TaggedSceneComponent): any
local declaration = {}
end

do
--- /Script/OLCampsites.PendingCampsiteClaim
---@class TG.Script_OLCampsites_PendingCampsiteClaim
---@field AnchorActor any
---@field CampsiteData any
---@field Tag any
local declaration = {}
end
