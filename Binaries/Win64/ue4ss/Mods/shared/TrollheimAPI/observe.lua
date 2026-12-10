local api = require("TrollheimAPI.gameplay")
require("TrollheimAPI.lifecycle")

local track = require("TrollheimAPI.core").trackObject

---@class TrollheimObserveOptions
---@field intervalMs? integer Milliseconds between samples, default 500.
---@field alive? boolean
---@field timeOfDay? boolean
---@field inventory? boolean
---@field party? boolean
---@field partyChanges? boolean
---@field map? boolean
---@field components? string[]
---@field quests? boolean Include the selected journal quest.

---@class TrollheimGameplayFrame
---@field session {phase:string, world?:any, controller?:any, pawn?:any}
---@field worldChanged boolean
---@field playerChanged boolean
---@field authority? boolean
---@field alive? boolean
---@field timeOfDay? TrollheimTimeOfDay
---@field inventory? {count:integer, weight:number, full:boolean}
---@field players? {name:string, id?:integer, isLocal?:boolean, position?:{X:number,Y:number,Z:number}, uv?:{X:number,Y:number}}[]
---@field partyChanged? boolean
---@field components? table<string, any>
---@field quests? TrollheimQuestSnapshot

---@param options TrollheimObserveOptions
---@param sample fun(frame:TrollheimGameplayFrame)
---@return fun()
local function observe(options, sample)
    assert(type(options) == "table" and type(sample) == "function", "expected options and a sample callback")
    local interval = options.intervalMs or 500
    assert(math.type(interval) == "integer" and interval > 0, "expected a positive interval in milliseconds")
    local wantPack, wantMap = options.inventory, options.map
    local wantAlive, wantTime = options.alive, options.timeOfDay
    local wantQuests = options.quests
    local wantParty = options.party or wantMap
    local trackParty = options.partyChanges and require("TrollheimAPI.party_changes")()
    local components = {}
    for _, name in ipairs(options.components or {}) do
        components[name] = assert(api.components[name], "unknown player component: " .. tostring(name))
    end
    local lastWorld, lastController, lastPawn, lastPhase
    local timer, stopped
    local function stop()
        if stopped then return end
        stopped = true
        trackParty = nil
        CancelDelayedAction(timer)
    end
    timer = LoopInGameThreadWithDelay(interval, function()
        if stopped then return end
        local ok, message = pcall(function()
            local s = api.session()
            local worldChanged, controllerChanged, pawnChanged
            lastWorld, worldChanged = track(lastWorld, s.world)
            lastController, controllerChanged = track(lastController, s.controller)
            lastPawn, pawnChanged = track(lastPawn, s.pawn)
            worldChanged = worldChanged or lastPhase == nil
            local frame = {session=s, worldChanged=worldChanged, playerChanged=worldChanged
                or controllerChanged or pawnChanged or s.phase ~= lastPhase}
            lastPhase = s.phase
            if s.phase == "ready" then
                if wantAlive then frame.alive = not s.pawn:GetIsDead() end
                if wantTime then frame.timeOfDay = api.time.snapshot(s.world) end
                if wantQuests then frame.quests = api.quests.snapshot(s.world) end
                local state = s.world.GameState
                if state and state:IsValid() then frame.authority = state:HasAuthority() end
                if next(components) then
                    frame.components = {}
                    for name, lookup in pairs(components) do frame.components[name] = lookup(s.pawn) end
                end
                if wantPack then frame.inventory = api.inventory.summary(s.pawn) end
            end
            if trackParty then
                frame.players, frame.partyChanged = trackParty(s.world)
            elseif wantParty and s.phase == "ready" then
                frame.players = api.players.list(s.world)
            end
            if wantMap and frame.players and s.phase == "ready" then
                local manager = api.map.manager(s.world, s.controller)
                if manager and manager:IsGenerated() then
                    for _, player in ipairs(frame.players) do
                        if player.position then
                            local uv = manager:GetUVPositionFromWorldLocation(player.position)
                            player.uv = {X=uv.X, Y=uv.Y}
                        end
                    end
                end
            end
            sample(frame)
        end)
        if not ok then
            stop()
            print("[TrollheimAPI] Stopped gameplay observer: " .. tostring(message) .. "\n")
        end
    end)
    return stop
end

return observe
