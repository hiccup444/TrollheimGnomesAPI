-- Run from the kit root with Lua 5.4.
local base = "Binaries/Win64/ue4ss/Mods/shared/"
package.path = base .. "?.lua;" .. package.path
local timers, active = {}, 0
function LoopInGameThreadWithDelay(ms, callback)
    assert(ms == 500 or ms == 1000)
    timers[#timers+1] = {callback=callback, ms=ms}
    active = active + 1
    return #timers
end
function CancelDelayedAction(id)
    assert(not timers[id].stopped)
    timers[id].stopped = true
    active = active - 1
end
local function tick()
    for _, timer in ipairs(timers) do if not timer.stopped then timer.callback() end end
end
local slots, reads, sessions = {}, 0, 0
local function object(id)
    local o = {GetAddress=function() return id end, IsValid=function() return true end}
    slots[id] = o
    return o
end
local function gnome(id, dead)
    local p = object(id)
    p.dead = dead
    function p:GetIsDead() reads = reads+1; return self.dead end
    return p
end
local kismet, worlds = object(-1), object(-2)
function kismet:Conv_ObjectToSoftObjectReference(o)
    return {GetWeakPtr=function() return {Get=function() if slots[o:GetAddress()] == o then return o end end} end}
end
function worlds:IsInMainLevel(w) return w.playing end
function StaticFindObject(path)
    if path:find("KismetSystemLibrary",1,true) then return kismet end
    if path:find("OL_WorldFunctionLibrary",1,true) then return worlds end
    error(path)
end
local s = {phase="awaiting_world"}
local api = {session=function() sessions=sessions+1; return s end, scope=dofile(base.."TrollheimAPI/scope.lua")}
package.loaded.UEHelpers = {}
package.loaded["TrollheimAPI.gameplay"] = api
local onLifeChanged = require("TrollheimAPI.events").onLifeChanged
assert(active==0 and sessions==0 and reads==0)
local events, received = {}, 0
local stop = assert(onLifeChanged(function(p,a,b)
    assert(p == s.pawn and type(a)=="boolean" and type(b)=="boolean" and a~=b)
    events[#events+1] = {p,a,b}
end))
local extras = {}
for i=1,32 do extras[i]=assert(onLifeChanged(function() received=received+1 end)) end
tick()
assert(active==1 and reads==0 and sessions==1)
local world, controller, pawn = object(1),object(2),gnome(3,false)
world.GameState = object(4)
s = {phase="ready",world=world,controller=controller,pawn=pawn}
tick()
assert(reads==0 and #events==0, "menu preview pawn was read")
world.playing=true
tick()
assert(reads==1 and #events==0)
local late, stopLate = 0
stopLate=assert(onLifeChanged(function() late=late+1 end))
pawn.dead=true
tick()
assert(reads==2 and #events==1 and events[1][2] and not events[1][3] and received==32 and late==0)
tick()
pawn.dead=nil
tick()
assert(#events==1 and late==0, "an unknown death flag was interpreted as a revive")
pawn.dead=false
tick()
assert(#events==2 and not events[2][2] and events[2][3] and late==1)
local stopBad=assert(onLifeChanged(function() error("deliberate life callback failure") end))
tick()
pawn.dead=true
tick()
assert(#events==3 and late==2)
local oldPawn = pawn
pawn = gnome(3,false)
s.pawn = pawn
tick()
assert(#events==3, "replacement pawn sharing the old address looked like a revive")
pawn.dead=true
tick()
assert(#events==4 and events[4][1] ~= oldPawn and events[4][2] and not events[4][3])
local state = world.GameState
world.GameState = nil
pawn.dead=false
tick()
assert(#events==4)
world.GameState = state
tick()
assert(#events==5 and events[5][3])
world.GameState = object(4)
pawn.dead=true
tick()
assert(#events==5)
s.controller = object(2); pawn.dead=false
tick()
assert(#events==5)
s.phase = "awaiting_player"
tick()
s.phase = "ready"; pawn.dead=true
tick()
assert(#events==5, "lost possession synthesized a death")
local newWorld = object(1)
newWorld.playing, newWorld.GameState = true, world.GameState
s.world = newWorld; pawn.dead=false
tick()
assert(#events==5)
for _, close in ipairs(extras) do close() end
stopBad(); stopLate(); stop(); stop()
assert(active==0)
local oldTimer = timers[1]
local position = sessions
tick()
assert(sessions==position)
stop = assert(onLifeChanged(function() error("old event crossed timer generations") end))
oldTimer.callback()
assert(sessions==position)
tick();stop()
assert(active==0 and #timers==2 and #events==5)

-- A scope can keep the stop handle long after the subscriber's HUD is gone.
local weak = setmetatable({}, {__mode="v"})
local function subscribeHud()
    local hud = {}
    weak[1] = hud
    return assert(onLifeChanged(function() return hud end))
end
local stopHud = subscribeHud()
collectgarbage("collect")
assert(weak[1], "subscription lost its live callback")
stopHud()
collectgarbage("collect")
assert(not weak[1], "stopped life subscription retained its callback")
stopHud()

local delivered, ended, listener = {},0,nil
api.events = {onLifeChanged=function(cb)
    listener = cb
    return function() ended=ended+1 end
end}
local owner=3
package.loadlib=function(_, symbol)
    if symbol=="TrollheimEventOptionsV1" then return function(g) return false,false,false,owner==g end end
    assert(symbol=="TrollheimEventDeliverV1")
    return function(g, kind, address, before, after)
        assert(g==owner and kind=="lifeChanged" and address==pawn:GetAddress())
        delivered[#delivered+1] = {before,after}
        return true
    end
end
local scope=api.scope()
local register=require("TrollheimAPI.native_events")(api,scope,"/Mods/",{})
register("LifeQA",owner)
local stale=listener
listener(pawn,true,false);listener(pawn,false,true)
tick()
assert(active==1 and #delivered==2 and delivered[1][1] and delivered[1][2]==false and delivered[2][2])
owner=4
register("LifeQA",owner)
stale(pawn,true,false)
assert(#delivered==2 and ended==1)
listener(pawn,true,false)
owner=nil
tick()
assert(#delivered==3 and ended==2 and active==0)
scope:close()
print("Local life events, shared sampling, serial-safe possession, revive, missing data and native wire passed")
