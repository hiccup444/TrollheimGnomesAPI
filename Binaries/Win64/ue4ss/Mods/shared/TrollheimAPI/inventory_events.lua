local diag = require("TrollheimAPI.diagnostics")
local scheduleTimer, cancelTimer = diag.timers("events.inventory", true)
local api = require("TrollheimAPI.gameplay")
local core = require("TrollheimAPI.core")
local subscribers = {}
local previousPawn, previousBag, previousRevision, timer

local function reset()
    if timer then cancelTimer(timer); timer = nil end
    previousPawn, previousBag, previousRevision = nil, nil, nil
end

local function stop(sub)
    if sub.release then sub.release() end
    subscribers[sub] = nil
    sub.callback = nil
    if not next(subscribers) then reset() end
end

local function sample()
    local pawn = api.session().pawn
    local bag = pawn and api.components.backpack(pawn)
    if not bag then
        previousPawn, previousBag, previousRevision = nil, nil, nil
        return
    end
    -- Unreal advances this counter on local edits and received fast-array deltas.
    local revision = bag.InventoryList.ArrayReplicationKey
    assert(math.type(revision) == "integer", "Backpack replication revision is unavailable")
    local pawnChanged, bagChanged
    previousPawn, pawnChanged = core.trackObject(previousPawn, pawn)
    previousBag, bagChanged = core.trackObject(previousBag, bag)
    local changed = revision ~= previousRevision and not pawnChanged and not bagChanged
    previousRevision = revision
    if not changed then return end

    -- A callback can stop another listener or register a new one.
    local receivers = {}
    for sub in pairs(subscribers) do receivers[#receivers+1] = sub end
    for _, sub in ipairs(receivers) do
        if not core.live(bag) or not core.live(pawn) then break end
        if subscribers[sub] then
            local ok, reason = pcall(sub.callback, pawn, bag)
            if not ok then
                stop(sub)
                print("[TrollheimAPI] Backpack subscriber stopped: " .. tostring(reason) .. "\n")
            end
        end
    end
end

---@param callback fun(pawn: TG.Script_Angelscript_SprygGnomePlayer, backpack: TG.Script_VallhundGame_OL_InventoryComponent)
---@return fun()? stop
---@return string? error
local function listen(callback)
    assert(type(callback) == "function", "expected an inventory callback")
    local sub = {callback=diag.callback("events.inventory",callback), release=diag.lease("events.inventory","listener:250")}
    subscribers[sub] = true
    if not timer then
        local handle, lastError
        local ok, result = pcall(scheduleTimer, 250, function()
            if timer ~= handle then return end
            local sampled, reason = pcall(sample)
            if not sampled then diag.count("events.inventory","errors") end
            if sampled then
                lastError = nil
            elseif lastError ~= tostring(reason) then
                lastError = tostring(reason)
                print("[TrollheimAPI] Retrying backpack sample: " .. lastError .. "\n")
            end
        end)
        if not ok or not result then
            stop(sub)
            return nil, tostring(result or "Could not schedule backpack listener")
        end
        timer, handle = result, result
    end
    return function() stop(sub) end
end

return listen
