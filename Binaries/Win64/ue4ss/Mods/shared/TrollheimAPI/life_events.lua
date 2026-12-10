local api = require("TrollheimAPI.gameplay")
local core = require("TrollheimAPI.core")
local alive = require("TrollheimAPI.alive")

local function makeSampler()
    local world, state, controller, pawn, previous
    return function()
        local s = api.session()
        if s.phase ~= "ready" then
            world, state, controller, pawn, previous = nil, nil, nil, nil, nil
            return
        end
        if not core.weakMatches(world, s.world) then
            world, state, controller, pawn, previous = nil, nil, nil, nil, nil
            local worlds = core.definition("/Script/VallhundGame.Default__OL_WorldFunctionLibrary")
            if not worlds or not worlds:IsInMainLevel(s.world) then return end
            world = core.weakObject(s.world)
            if not world then return end
        end
        local changedController, changedPawn, changedState
        controller, changedController = core.trackObject(controller, s.controller)
        pawn, changedPawn = core.trackObject(pawn, s.pawn)
        if changedController or changedPawn then previous = nil end
        if not controller or not pawn then return end
        local gameState = core.live(s.world.GameState)
        if not gameState then return end
        state, changedState = core.trackObject(state, gameState)
        if changedState then previous = nil end
        if not state then return end
        local current = alive(s.pawn)
        if current == nil then return end
        local before = previous
        previous = current
        if before ~= nil and before ~= current then return true, before, current, pawn end
        return true
    end
end

local subscribe = require("TrollheimAPI.sampled_changes")("local gnome life", 500, makeSampler,
    function(callback, before, after, pawn)
        local player = core.live(pawn:Get())
        if player then callback(player, before, after) end
    end)

---@param callback fun(pawn:TrollheimPlayableGnome, wasAlive:boolean, isAlive:boolean)
---@return fun()? stop
---@return string? error
local function listen(callback)
    return subscribe(callback)
end
return listen
