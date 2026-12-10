local api = require("TrollheimAPI.gameplay")
local core = require("TrollheimAPI.core")

local function same(a, b)
    if not a or not b then return a == b end
    return a.tag == b.tag and a.title == b.title and a.active == b.active
        and a.completed == b.completed and a.readyForTurnIn == b.readyForTurnIn
end

local function copy(snapshot)
    local q = snapshot.tracked
    if not q then return {} end
    return {tracked={tag=q.tag, title=q.title, active=q.active,
        completed=q.completed, readyForTurnIn=q.readyForTurnIn}}
end

local function makeSampler()
    local previousWorld, previousState, previous
    return function()
        local world = api.world()
        local changed
        previousWorld, changed = core.trackObject(previousWorld, world)
        if changed then previousState, previous = nil, nil end
        if not previousWorld then return end
        local state = core.live(world.GameState)
        if not state then return end
        previousState, changed = core.trackObject(previousState, state)
        if changed then previous = nil end
        if not previousState then return end
        local current = api.quests.snapshot(world)
        if not current then return end
        local before = previous
        previous = current
        if before and not same(before.tracked, current.tracked) then return true, before, current end
        return true
    end
end

local subscribe = require("TrollheimAPI.sampled_changes")("tracked quest", 1000, makeSampler,
    function(callback, before, current) callback(copy(before), copy(current)) end)

---@param callback fun(previous:TrollheimQuestSnapshot, current:TrollheimQuestSnapshot)
---@return fun()? stop
---@return string? error
local function listen(callback)
    return subscribe(callback)
end
return listen
