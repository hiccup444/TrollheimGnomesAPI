-- Run from the kit root with Lua 5.4.
local lib = "Binaries/Win64/ue4ss/Mods/shared/TrollheimAPI/"
package.path = "Binaries/Win64/ue4ss/Mods/shared/?.lua;" .. package.path
local timers, reads, active = {}, 0, 0
function LoopInGameThreadWithDelay(ms, fn)
    assert(ms == 1000)
    local id = #timers + 1
    timers[id] = {fn=fn}
    active = active + 1
    return id
end
function CancelDelayedAction(id)
    assert(not timers[id].cancelled)
    timers[id].cancelled = true
    active = active - 1
end
local world, selection
local api = {world=function() return world end, quests={snapshot=function(w)
    assert(w == world and w)
    reads = reads + 1
    return selection
end}, scope=dofile(lib .. "scope.lua")}
package.loaded["TrollheimAPI.gameplay"] = api
package.loaded["TrollheimAPI.core"] = {live=function(o) return o end,
    trackObject=function(before, current) return current, before ~= current end}
local subscribe = require("TrollheimAPI.quest_events")
local function tick() timers[#timers].fn() end
local good, other = {}, {}
local stop = assert(subscribe(function(a,b) good[#good+1] = {a,b} end))
local stopOther = assert(subscribe(function(a,b)
    other[#other+1] = true
    if a.tracked then a.tracked.tag = "Mutated" end
    if b.tracked then b.tracked.completed = "Mutated" end
end))
tick()
assert(active == 1 and reads == 0)
world = {address=100,GameState={}}
tick()
selection = {}
tick()
assert(reads == 2 and #good == 0)
selection = {tracked={tag="Quest.Camp",title="Camp",completed=false,active=true}}
tick(); tick()
assert(reads == 4 and #good == 1 and #other == 1)
assert(not good[1][1].tracked and good[1][2].tracked.completed == false)
selection = nil
tick()
assert(#good == 1)
local late, stopLate = 0
stopLate = assert(subscribe(function() late=late+1 end))
selection = {tracked={tag="Quest.Camp", title="Camp", active=true, completed=false, readyForTurnIn=true}}
tick()
assert(#good == 2 and not good[2][1].tracked.readyForTurnIn and good[2][2].tracked.readyForTurnIn and late == 0)
selection = {tracked={tag="Quest.Camp", title="Camp"}}
tick()
assert(#good == 3 and good[3][1].tracked.active and good[3][2].tracked.active == nil and late == 1)
local failures = 0
local stopBad = assert(subscribe(function() failures=failures+1; error("deliberate quest fixture") end))
tick()
selection = {}
tick()
assert(failures == 1 and #good == 4 and good[4][1].tracked.tag == "Quest.Camp" and not good[4][2].tracked)
world = {address=100,GameState={}}
selection = {tracked={tag="Quest.Birch"}}
tick()
assert(#good == 4 and late == 2)
world = nil
tick()
world = {address=100,GameState={}}
tick()
selection = {tracked={tag="Quest.Ash"}}
tick()
assert(#good == 5 and good[5][1].tracked.tag == "Quest.Birch" and good[5][2].tracked.tag == "Quest.Ash")
local originalState = world.GameState
world.GameState = nil
selection = {tracked={tag="Quest.Camp"}}
tick()
world.GameState = originalState
tick()
assert(#good == 6 and good[6][1].tracked.tag == "Quest.Ash" and good[6][2].tracked.tag == "Quest.Camp")
world.GameState = nil
tick()
world.GameState = {}
selection = {tracked={tag="Quest.Hearth"}}
tick()
assert(#good == 6, "quest changes crossed a GameState replacement")
stopBad(); stopLate(); stopOther(); stop(); stop()
assert(active == 0 and #timers == 1)
local obsolete = timers[1].fn
local restart
local one = assert(subscribe(function()
    restart = assert(subscribe(function() error("late listener fired too early") end))
end))
local count = reads
obsolete()
assert(reads == count)
tick()
selection = {}
tick()
assert(restart)
one(); restart()
assert(active == 0)

local owner, frame, wire = 1, nil, {}
local stops = 0
api.events = {onTrackedQuestChanged=function(fn)
    frame = fn
    return function() stops = stops + 1 end
end}
package.loadlib = function(_, export)
    if export == "TrollheimEventOptionsV1" then return function(g) return false,false,g == owner end end
    assert(export == "TrollheimEventDeliverV1")
    return function(g, name, ...)
        assert(g == owner and name == "trackedQuestChanged")
        wire[#wire+1] = table.pack(...)
        return true
    end
end
local scope = api.scope()
local register = require("TrollheimAPI.native_events")(api, scope, "/Mods/", {})
assert(active == 0)
register("QuestEvents", 1)
register("QuestEvents", 1)
local first = frame
local current = {tracked={tag="Quest.Ash", title="Ash", completed=false, readyForTurnIn=true}}
first({}, current)
local row = wire[1]
assert(row.n == 10 and row[1] == "" and row[3] == -1 and row[6] == "Quest.Ash" and row[7] == "Ash")
assert(row[8] == -1 and row[9] == 0 and row[10] == 1)
owner = 2
register("QuestEvents", 2)
register("QuestEvents", 1)
first(current, {})
assert(#wire == 1 and stops == 1 and active == 1)
frame(current, {})
assert(wire[2][1] == "Quest.Ash" and wire[2][6] == "")
owner = nil
tick()
assert(active == 0 and stops == 2)
scope:close()
register("QuestEvents", 3)
assert(active == 0 and stops == 2)
print("Tracked quest changes, status, clear, travel, isolated delivery and native registrations passed")
