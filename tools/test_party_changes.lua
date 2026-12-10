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
assert(#frame.players == 1 and frame.partyChanged == true and pins == 1)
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
