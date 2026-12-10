local diag = require("TrollheimAPI.diagnostics")
local scheduleTimer, cancelTimer = diag.timers("observe", false)
local api = require("TrollheimAPI.gameplay")
require("TrollheimAPI.lifecycle")

local track = require("TrollheimAPI.core").trackObject
local alive = require("TrollheimAPI.alive")

---@class TrollheimObserveOptions
---@field intervalMs? integer Milliseconds between samples, default 500.
---@field alive? boolean
---@field timeOfDay? boolean
---@field inventory? boolean
---@field party? boolean
---@field partyChanges? boolean
---@field partyDeltas? boolean Compare player states visible in this machine's complete roster samples. Includes partyChanges.
---@field map? boolean
---@field components? string[]
---@field quests? boolean Include the selected journal quest.

---@class TrollheimGameplayFrame
---@field session TrollheimSession
---@field worldChanged boolean
---@field playerChanged boolean
---@field authority? boolean
---@field alive? boolean
---@field timeOfDay? TrollheimTimeOfDay
---@field inventory? TrollheimInventorySummary
---@field players? TrollheimObservedPlayer[]
---@field partyChanged? boolean
---@field partyDeltas? {joined:TrollheimPartyMember[], left:TrollheimPartyMember[]} Absent until two comparable samples exist. Can be present when partyChanged is false.
---@field components? table<string, any>
---@field quests? TrollheimQuestSnapshot

---@class TrollheimObservedPlayer : TrollheimPartyPlayer
---@field uv? {X:number, Y:number}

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
    local trackParty, commitParty
    if options.partyChanges or options.partyDeltas then
        trackParty, commitParty = require("TrollheimAPI.party_changes")(options.partyDeltas)
    end
    local components = {}
    for _, name in ipairs(options.components or {}) do
        components[name] = assert(api.components[name], "unknown player component: " .. tostring(name))
    end
    local lastWorld, lastController, lastPawn, lastPhase
    sample = diag.callback("observe",sample)
    local release
    local timer, stopped, lastError
    local function stop()
        if stopped then return end
        stopped = true
        if release then release() end
        trackParty, commitParty = nil, nil
        cancelTimer(timer)
    end
    timer = scheduleTimer(interval, function()
        if stopped then return end
        local ok, frame = pcall(function()
            local s = api.session()
            local world, worldChanged = track(lastWorld, s.world)
            local controller, controllerChanged = track(lastController, s.controller)
            local pawn, pawnChanged = track(lastPawn, s.pawn)
            worldChanged = worldChanged or lastPhase == nil
            local frame = {session=s, worldChanged=worldChanged, playerChanged=worldChanged
                or controllerChanged or pawnChanged or s.phase ~= lastPhase}
            if s.phase == "ready" then
                if wantAlive then frame.alive = alive(s.pawn) end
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
                frame.players, frame.partyChanged, frame.partyDeltas = trackParty(s.world)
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
            if commitParty then commitParty() end
            lastWorld, lastController, lastPawn, lastPhase = world, controller, pawn, s.phase
            return frame
        end)
        if not ok then
            diag.count("observe","errors")
            local reason = tostring(frame)
            if reason ~= lastError then print("[TrollheimAPI] Retrying gameplay sample: " .. reason .. "\n") end
            lastError = reason
            return
        end
        lastError = nil
        local delivered, message = pcall(sample, frame)
        if not delivered then
            stop()
            print("[TrollheimAPI] Stopped gameplay observer: " .. tostring(message) .. "\n")
        end
    end)
    release = diag.lease("observe", diag.observerKey(options))
    return stop
end

return observe
