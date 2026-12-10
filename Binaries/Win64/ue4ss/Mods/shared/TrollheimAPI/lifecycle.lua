local core = require("TrollheimAPI.core")
local API = core.api

-- A controller can possess a loading pawn before the player's gnome is available.
---@class TrollheimPlayableGnome : TG.Script_Angelscript_SprygGnomePlayer, TG.Script_VallhundGame_OL_CharacterBase

---@class TrollheimReadySession
---@field phase 'ready'
---@field world any
---@field controller any
---@field pawn TrollheimPlayableGnome

---@class TrollheimWaitingSession
---@field phase 'awaiting_world'|'awaiting_controller'|'awaiting_player'
---@field world? any
---@field controller? any
---@field pawn? nil

---@alias TrollheimSession TrollheimReadySession|TrollheimWaitingSession
---@return TrollheimSession
function API.session()
    local world = API.world()
    if not world then return {phase = "awaiting_world"} end
    local controller = API.controller(world)
    if not controller then return {phase = "awaiting_controller", world = world} end
    local pawn = API.pawn(controller)
    if not API.isA(pawn, "/Script/Angelscript.SprygGnomePlayer") then
        return {phase = "awaiting_player", world = world, controller = controller}
    end
    return {phase = "ready", world = world, controller = controller, pawn = pawn}
end

-- Return an optional teardown from enter. Old actors can already be gone at teardown.
---@param enter fun(session:TrollheimReadySession): fun()?
---@param intervalMs? integer
---@return fun() stop
function API.onPlayerReady(enter, intervalMs)
    assert(type(enter) == "function", "expected a setup callback")
    local delay = intervalMs or 500
    assert(math.type(delay) == "integer" and delay > 0, "expected a positive interval")
    local worldRef, controllerRef, pawnRef, teardown, stopped
    local function leave()
        local cleanup = teardown
        worldRef, controllerRef, pawnRef, teardown = nil, nil, nil, nil
        if cleanup then
            local ok, err = pcall(cleanup)
            if not ok then print("[TrollheimAPI] Player cleanup failed: " .. tostring(err) .. "\n") end
        end
    end
    local timer = LoopInGameThreadWithDelay(delay, function()
        if stopped then return end
        local session = API.session()
        if session.phase ~= "ready" then leave(); return end
        if core.weakMatches(worldRef, session.world) and core.weakMatches(controllerRef, session.controller)
            and core.weakMatches(pawnRef, session.pawn) then return end
        leave()
        if stopped then return end
        worldRef = core.weakObject(session.world)
        controllerRef = core.weakObject(session.controller)
        pawnRef = core.weakObject(session.pawn)
        if not (worldRef and controllerRef and pawnRef) then return end
        local ok, result = pcall(enter, session)
        if not ok then
            print("[TrollheimAPI] Player setup failed: " .. tostring(result) .. "\n")
        elseif type(result) == "function" then
            teardown = result
            if stopped then leave() end
        end
    end)
    return function()
        if stopped then return end
        stopped = true
        CancelDelayedAction(timer)
        leave()
    end
end

-- Hooks follow UE4SS callback timing and argument conventions.
function API.hook(path, callback, post)
    assert(type(callback) == "function", "expected a hook callback")
    if not API.resolve(path) then return nil, "Function is not loaded: " .. path end
    local ok, beforeId, afterId
    if post then ok, beforeId, afterId = pcall(RegisterHook, path, callback, post)
    else ok, beforeId, afterId = pcall(RegisterHook, path, callback) end
    if not ok then return nil, tostring(beforeId) end
    local active = true
    return function()
        if active then
            UnregisterHook(path, beforeId, afterId)
            active = false
        end
    end
end

-- The initial callback and subsequent changes run on the game thread.
-- A nil world marks a transition without a viewport world.
function API.watchWorld(callback, intervalMs)
    assert(type(callback) == "function", "expected a world callback")
    local previous, initialized
    local delay = intervalMs or 500
    assert(math.type(delay) == "integer" and delay > 0, "expected a positive interval in milliseconds")
    local active = true
    local handle = LoopInGameThreadWithDelay(delay, function()
        if not active then return end
        local world = API.world()
        local changed
        previous, changed = core.trackObject(previous, world)
        if not initialized or changed then
            initialized = true
            callback(world)
        end
    end)
    return function()
        if active then active = false; CancelDelayedAction(handle) end
    end
end

return API
