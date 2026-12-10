local api = require("TrollheimAPI.gameplay")
local core = require("TrollheimAPI.core")
local subscribers = {}
local timer, previousWorld, previousState, previous
local samples = 0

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

local function stop(sub)
    subscribers[sub] = nil
    if not next(subscribers) then
        local old = timer
        timer, previousWorld, previousState, previous, samples = nil, nil, nil, nil, 0
        if old and old.id then CancelDelayedAction(old.id) end
    end
end

local function sample()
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
    samples = samples + 1
    local before = previous
    previous = current
    if not before or same(before.tracked, current.tracked) then return end

    local receivers = {}
    for sub in pairs(subscribers) do
        if samples > sub.baseline then receivers[#receivers+1] = sub end
    end
    for _, sub in ipairs(receivers) do
        if subscribers[sub] then
            local ok, reason = pcall(sub.callback, copy(before), copy(current))
            if not ok then
                stop(sub)
                print("[TrollheimAPI] Quest subscriber stopped: " .. tostring(reason) .. "\n")
            end
        end
    end
end

---@param callback fun(previous:TrollheimQuestSnapshot, current:TrollheimQuestSnapshot)
---@return fun()? stop
---@return string? error
local function listen(callback)
    assert(type(callback) == "function", "expected a tracked quest callback")
    local sub = {callback=callback, baseline=samples + 1}
    subscribers[sub] = true
    if not timer then
        local owner = {}
        timer = owner
        local ok, id = pcall(LoopInGameThreadWithDelay, 1000, function()
            if timer ~= owner then return end
            local sampled, reason = pcall(sample)
            if sampled then owner.error = nil
            elseif owner.error ~= tostring(reason) then
                owner.error = tostring(reason)
                print("[TrollheimAPI] Could not read tracked quest: " .. owner.error .. "\n")
            end
        end)
        if not ok or not id then stop(sub); return nil, tostring(id or "Could not schedule quest listener") end
        owner.id = id
    end
    return function() stop(sub) end
end

return listen
