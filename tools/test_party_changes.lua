-- Run in Lua 5.4 from the kit root.
local shared = "Binaries/Win64/ue4ss/Mods/shared/"
package.path = shared .. "?.lua;" .. shared .. "?/?.lua;" .. package.path
package.loaded.UEHelpers = {}
local classes, slots = {}, {}
local pins, scans, registrations, cancellations = 0, 0, 0, 0
local function object(address, fields)
    local value = fields or {}
    slots[address] = value
    function value:GetAddress() return address end
    -- A raw wrapper can still resolve its address after the slot is reused.
    function value:IsValid() return slots[address] ~= nil end
    return value
end
function StaticFindObject(path) return classes[path] end
classes["/Script/Engine.Default__KismetSystemLibrary"] = object(1, {
    Conv_ObjectToSoftObjectReference=function(_, value)
        return {GetWeakPtr=function()
            if value.GetPlayerName then pins = pins + 1 end
            return {Get=function()
                if slots[value:GetAddress()] == value then return value end
            end}
        end}
    end
})
classes["/Script/VallhundGame.Default__OL_WorldFunctionLibrary"] = object(2, {
    IsInMainLevel=function(_, world) return world.main end
})
classes["/Script/Engine.Default__GameplayStatics"] = object(3, {
    GetNumLocalPlayerControllers=function() return 0 end
})
local members = {}
local function gameState(address)
    return object(address, {HasAuthority=function() return true end,
        PlayerArray={ForEach=function(_, cb)
            scans = scans + 1
            for i, member in ipairs(members) do cb(i, {get=function() return member end}) end
        end}
    })
end
local function player(address, id)
    return object(address, {PlayerId=id, GetPawn=function(self) return self.pawn end,
        GetPlayerName=function(self) return {ToString=function() return self.label or "Moss" end} end})
end
local room, menu = object(4, {main=true,GameState=gameState(5)}), object(6, {main=false})
local first, second = player(10, -1), player(11, -1)
members = {first}
local session, tick = {phase="awaiting_player",world=menu}
function LoopInGameThreadWithDelay(_, fn) registrations=registrations+1; tick=fn; return registrations end
function CancelDelayedAction(id) assert(id==1); cancellations=cancellations+1 end
local api = require("TrollheimAPI")
api.session = function() return session end
api.map.manager = function() end
local frame, samples = nil, 0
local stop = api.observe({partyChanges=true, map=true}, function(f) frame=f; samples=samples+1 end)
tick()
assert(not frame.players and frame.partyChanged == nil and scans == 0)
session.world = room
tick()
assert(#frame.players == 1 and frame.partyChanged == true and pins == 1 and frame.partyDeltas == nil)
tick()
assert(frame.partyChanged == false and pins == 1)
members = {first,second}
tick()
assert(frame.partyChanged and #frame.players==2 and pins==2)
assert(frame.players[1].name==frame.players[2].name and not frame.players[2].position)
members = {second,first}
first.PlayerId, second.PlayerId, second.label = 15,15,"Twig"
session.phase, session.pawn = "ready", object(12)
tick()
assert(frame.partyChanged==false and frame.players[1].id==nil and pins==2)
second.PlayerId, session.pawn = 16,object(13)
tick()
assert(frame.playerChanged and frame.partyChanged==false and frame.players[1].id==16 and pins==2)
session.phase, session.pawn = "awaiting_player", nil
members = {second,false}
tick()
assert(frame.partyChanged==nil and #frame.players==1)
local gs = room.GameState
room.GameState = nil; tick()
assert(frame.partyChanged==nil and frame.players==nil)
room.GameState, members = gs, {second, first}
tick()
assert(frame.partyChanged==false and pins==2)
-- Restore a new player state into the same address between samples.
first = player(10,15)
members = {first,second}
tick()
assert(frame.partyChanged and pins==3)
members={first}; tick()
assert(frame.partyChanged and #frame.players==1 and pins==3)
members={}; tick(); assert(frame.partyChanged and #frame.players==0)
tick(); assert(frame.partyChanged==false)
-- A new world can also reuse its predecessor's address with an identical roster.
session.world = object(4,{main=true, GameState=gameState(7)})
tick(); assert(frame.worldChanged and frame.partyChanged and pins==3)
session.world = menu
tick(); assert(frame.partyChanged==nil and not frame.players)
local before = samples
stop(); stop(); tick()
assert(cancellations==1 and registrations==1 and samples==before and scans==12)
print("Party change snapshots, serial reuse, incomplete replication and travel passed")

local host, one, two = player(20, 5), player(21, 5), player(22, 78)
host.label, one.label, two.label = "Host", "Moss", "Moss"
local pc = object(23)
local statics = classes["/Script/Engine.Default__GameplayStatics"]
statics.GetNumLocalPlayerControllers = function() return 1 end
statics.GetPlayerController = function() return pc end
function CancelDelayedAction(id) assert(id == 2); cancellations = cancellations + 1 end
local breakMap = false
host.pawn = object(29, {K2_GetActorLocation=function() return {X=1,Y=2,Z=3} end})
local manager = {
    IsGenerated=function() return true end,
    GetUVPositionFromWorldLocation=function()
        if breakMap then error("map is rebuilding") end
        return {X=0.25,Y=0.5}
    end
}
api.map.manager = function() return manager end
local stopDeltas = api.observe({partyDeltas=true,map=true}, function(f) frame=f end)
local function read()
    local beforeScan = scans
    tick()
    assert(scans == beforeScan + 1, "expected one roster scan")
    return frame.partyDeltas
end
room = object(24, {main=true, GameState=gameState(25)})
session = {phase="awaiting_player", world=room}
members = {}
assert(read() == nil and frame.partyChanged)
members = {host}; assert(read() == nil)
pc.PlayerState = host; assert(read() == nil)
local baseline = read()
assert(#baseline.joined == 0 and #baseline.left == 0)
members = {host, one, two}
local joined = read()
assert(frame.partyChanged and #joined.joined == 2 and #joined.left == 0)
assert(joined.joined[1].name == "Moss" and joined.joined[2].name == "Moss")
assert(joined.joined[1].id == nil and joined.joined[2].id == 78 and joined.joined[1].isLocal == false)
joined.joined[1].name, frame.players[2].name = "changed by caller", "also changed"
members = {host,two}
local lost = read()
assert(#lost.left == 1 and lost.left[1].name == "Moss" and lost.left[1].id == nil)
members = {host,one,two}; read()
one.label, one.PlayerId = "Birch", 7
local renamed = read()
assert(not frame.partyChanged and #renamed.joined == 0 and #renamed.left == 0)
frame.players[2].name = "changed again"
members={host, false, two}; assert(read() == nil)
members={one, two}; assert(read() == nil)
members={host, one, one, two}; assert(read() == nil)
members={host, one, two}
session.pawn, session.phase = object(26), "ready"
local restored = read()
assert(#restored.joined == 0 and #restored.left == 0)
local replacement = player(21,7)
replacement.label = "Birch"
members={host,replacement,two}
local delivered = frame
breakMap = true; tick(); tick()
assert(frame == delivered, "failed projection delivered an incomplete frame")
breakMap = false
local replaced = read()
assert(#replaced.joined==1 and #replaced.left==1 and replaced.joined[1].name=="Birch")
assert(replaced.left[1].name=="Birch" and replaced.left[1].id==7 and replaced.left[1].isLocal==false)
local nextDelta=read()
assert(not frame.partyChanged and #nextDelta.joined==0 and #nextDelta.left==0)
members={host}; local both = read()
assert(#both.joined==0 and #both.left==2 and both.left[2].id==78)
room.GameState = gameState(25)
members={host,two}; assert(read()==nil)
local fresh=read(); assert(#fresh.joined==0 and #fresh.left==0)
local late=player(28, 22)
late.label="Late"
pc.PlayerState=nil
members={host,two,late}; assert(read()==nil and frame.partyChanged)
pc.PlayerState=host
local catchesUp=read()
assert(not frame.partyChanged and #catchesUp.joined==1 and catchesUp.joined[1].name=="Late")
session.world = object(24,{main=true,GameState=gameState(27)})
members={host}; assert(read()==nil and frame.worldChanged)
session.world=menu; tick(); assert(frame.partyDeltas==nil)
stopDeltas()
assert(registrations==2 and cancellations==2)
print("Party deltas preserve identity, metadata, local readiness and snapshot ownership")
