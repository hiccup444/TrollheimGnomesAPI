-- Run from the kit root with Lua 5.4.
local base = "Binaries/Win64/ue4ss/Mods/shared/"
package.path = base .. "?.lua;" .. base .. "?/?.lua;" .. package.path
package.loaded.UEHelpers = {}
local api = require("TrollheimAPI.gameplay")
local world, subsystem, asset, replicated = {IsValid=function() return true end}, nil, nil, nil
local isGameplay = true
function StaticFindObject(name)
    assert(name == "/Script/VallhundGame.Default__OL_WorldFunctionLibrary")
    return {IsValid=function() return true end, IsInMainLevel=function(_,w) return w == world and isGameplay end}
end
local queries = {tag=0, asset=0, replication=0, status=0}
function api.worldSubsystem(w, class)
    assert(class == "/Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystem")
    if w == world then return subsystem end
end
local function text(value)
    return {ToString=function() return value end}
end
local function tag(name)
    return {TagName=text(name)}
end
local selected = tag("None")
local function readStatus(t, value)
    assert(t == selected)
    queries.status = queries.status + 1
    return value
end
assert(api.quests.snapshot(nil) == nil and api.quests.snapshot(world) == nil)
subsystem = {
    GetCurrentlyTrackedQuest=function()
        queries.tag = queries.tag + 1
        return selected
    end,
    GetQuestAssetByTag=function(_, t)
        assert(t == selected)
        queries.asset = queries.asset + 1
        return asset
    end,
    GetQuestReplicationActor=function(_, w)
        assert(w == world)
        queries.replication = queries.replication + 1
        return replicated
    end
}
assert(api.quests.snapshot(world) == nil and queries.tag == 0)
subsystem.bInitialized = true
assert(api.quests.snapshot(world) == nil and queries.tag == 0)
subsystem.bQuestsLoaded = true
assert(next(api.quests.snapshot(world)) == nil)
assert(queries.tag == 1 and queries.asset == 0 and queries.replication == 0)
selected = tag("Quest.Camp")
local old = api.quests.snapshot(world).tracked
assert(old.tag == "Quest.Camp" and old.title == nil and old.active == nil and old.completed == nil)
assert(queries.asset == 1 and queries.replication == 1)
local label = "Make camp"
asset = {IsValid=function(self) return not self.expired end, GetQuestName=function() return text(label) end}
replicated = {
    IsValid=function(self) return not self.expired end,
    IsQuestActive=function(_,t) return readStatus(t, true) end,
    IsQuestCompleted=function(_,t) return readStatus(t, false) end,
    IsQuestReadyForTurnIn=function(_,t) return readStatus(t, false) end
}
local current = api.quests.snapshot(world).tracked
assert(current.title == label and current.active == true and current.completed == false and current.readyForTurnIn == false)
assert(queries.status == 3 and old.title == nil and old.active == nil)
subsystem.bInitialized = false
local before = queries.replication
local guest = api.quests.snapshot(world).tracked
assert(guest.tag == current.tag and guest.active == true and guest.completed == false)
assert(queries.replication == before + 1)
isGameplay = false
assert(api.quests.snapshot(world) == nil and queries.replication == before + 1)
isGameplay = true
selected, label = tag("Quest.Hearth"), ""
replicated.expired = true
assert(api.quests.snapshot(world) == nil)
subsystem.bInitialized = true
local nextQuest = api.quests.snapshot(world).tracked
assert(nextQuest.tag == "Quest.Hearth" and nextQuest.title == nil and nextQuest.readyForTurnIn == nil)
assert(queries.status == 6 and current.tag == "Quest.Camp" and current.title == "Make camp")
selected = tag("None")
assert(api.quests.snapshot(world).tracked == nil)
print("Tracked quest snapshot fixtures passed")
