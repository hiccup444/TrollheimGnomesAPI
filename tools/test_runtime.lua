-- Run with Lua 5.4 from the project root. Fixtures model UE4SS objects, not game logic.
local folder = "Binaries/Win64/ue4ss/Mods/shared/"
package.path = folder .. "?.lua;" .. folder .. "?/?.lua;" .. package.path
local slots = {}
local function object(values)
    local obj = values or {}
    if obj.id then slots[obj.id] = obj end
    function obj:IsValid() return not self.expired end
    function obj:GetAddress() return self.id end
    return obj
end
local missing = object({expired = true})
local current, scheduled, loop, registered, stops = nil, nil, nil, nil, 0
local defs = {}
defs["/Script/Engine.Default__KismetSystemLibrary"] = object({Conv_ObjectToSoftObjectReference=function(_, o)
    return {GetWeakPtr=function() return {Get=function()
        if not o.id or slots[o.id] == o then return o end
    end} end}
end})
local values, commands = {}, {}
ModRef = {
    GetSharedVariable = function(_, k) return values[k] end,
    SetSharedVariable = function(_, k, v) values[k] = v end
}
function RegisterConsoleCommandHandler(command, handler) commands[command] = handler end
function StaticFindObject(path) return defs[path] or missing end
package.preload.UEHelpers = function()
    return { GetGameViewportClient = function() return object({GetWorld = function() return current or missing end}) end }
end
function LoopInGameThreadWithDelay(_, cb) loop = cb; return 77 end
function CancelDelayedAction(handle) assert(handle == 77); stops = stops + 1 end
function RegisterHook(path, cb) registered = {path, cb}; return 3, 5 end
function UnregisterHook(path, a, b) assert(registered[1] == path and a == 3 and b == 5); registered = nil end
function ExecuteInGameThread(cb) scheduled = cb end
local keys = {}
Key = { F7 = 7 }
function RegisterKeyBind(k, cb) keys[k] = cb end

local api = require("TrollheimAPI")
assert(not loop and not registered)
assert(not package.loaded["TrollheimAPI.world_json_decoder"] and not package.loaded["TrollheimAPI.world_json_encoder"])
assert(not api.world() and #api.players.list(nil) == 0)
local changes = {}
local cancel = api.watchWorld(function(w) changes[#changes+1] = w and w.id or "none" end)
loop(); loop()
local cls = object()
defs["/Script/VallhundGame.VallhundGameState"] = cls
local state = object({id=100,authority = false})
function state:IsA(c) return c == cls end
function state:HasAuthority() return self.authority end
local location = {X=100, Y=200, Z=300}
local pawn = object({K2_GetActorLocation=function() return location end})
local gnomeClass = object()
defs["/Script/Angelscript.SprygGnomePlayer"] = gnomeClass
function pawn:IsA(c) return c == gnomeClass end
local pc = object({K2_GetPawn=function() return pawn end})
local localControllers = {pc}
defs["/Script/Engine.Default__GameplayStatics"] = object({GetPlayerController=function(_,w,i)
    assert(w == current); return localControllers[i+1] end,
    GetNumLocalPlayerControllers=function() return #localControllers end})
local function player(address, id, name, p, bot)
    return object({id=address, PlayerId=id,bIsABot=bot,GetPawn=function() return p end,
      GetPlayerName=function() return {ToString=function() return name end} end})
end
local localPlayer = player(101,257,"Fern",pawn,false)
local remote = player(102,258,"Fern",missing,false)
local bot = player(103,259,"Bot",pawn,true)
pc.PlayerState = localPlayer
state.PlayerArray = {ForEach=function(_, cb)
    for i,v in ipairs({localPlayer,remote,bot}) do
        cb(i, {get=function() return v end})
    end
end}
current=object({id=1, GameState=state}); loop(); loop()
local roster=api.players.list(current)
assert(#roster == 2 and roster[1].position.X == 100 and not roster[2].position)
assert(roster[1].name == roster[2].name and roster[1].id == 257 and roster[2].id == 258)
assert(roster[1].isLocal == true and roster[2].isLocal == false)
-- A second producer has independent Lua locals and the same UE4SS shared variables.
local secondAPI=setmetatable({}, {__index=api})
local env=setmetatable({require=function(name)
    if name=="TrollheimAPI.lifecycle" then return secondAPI end
    return require(name)
end},{__index=_G})
local secondList=assert(loadfile(folder.."TrollheimAPI/gameplay.lua","t",env))().players.list
local readArray,reads=state.PlayerArray.ForEach,0
state.PlayerArray.ForEach=function(...) reads=reads+1; return readArray(...) end
local oldClock=os.clock
local sampleTime=5
os.clock=function() return sampleTime end
local opts={maxAgeMs=250,mapMarkers=true}
local identityClass=object()
local registrar=object()
defs["/Script/VallhundGame.OL_VaesenIdentitySubsystem"]=identityClass
defs["/Script/OLWorldMap.OL_MarkerRegistrarComponent"]=registrar
defs["/Script/Engine.Default__SubsystemBlueprintLibrary"]=object({GetWorldSubsystem=function(_,w,c)
    assert(w==current and c==identityClass)
    return object({FindPlayerIdentity=function(_,player)
        return object({GetDisplayName=function() return {ToString=function() return "Gnome "..player.id end} end})
    end})
end})
function pawn:GetComponentByClass(cls)
    assert(cls==registrar)
    return object({GetActiveHandle=function() return {ID=13} end})
end
local firstRows=api.players.list(current,opts)
assert(firstRows[1].markerId==13 and firstRows[2].characterName=="Gnome 102" and not firstRows[2].markerId)
firstRows[1].name="edited"
assert(secondList(current,opts)[1].name=="Fern" and reads==1)
sampleTime=5.26
secondList(current,opts)
assert(reads==2)
api.players.list(current)
assert(reads==3)
local firstWorld=current
current=object({id=firstWorld.id,GameState=state})
api.players.list(current,opts)
assert(reads==4)
current=firstWorld; slots[current.id]=current
os.clock=oldClock
state.PlayerArray.ForEach=readArray
defs["/Script/Engine.Default__SubsystemBlueprintLibrary"].expired=true
remote.PlayerId = 257
roster = api.players.list(current)
assert(roster[1].id == nil and roster[2].id == nil)
remote.PlayerId = -1
localControllers[2] = object({PlayerState=missing})
roster = api.players.list(current)
assert(roster[1].isLocal == true and roster[2].isLocal == nil and roster[2].id == nil)
localControllers[2].PlayerState = remote
assert(api.players.list(current)[2].isLocal == true)
localControllers[2], remote.PlayerId = nil, 258
location.X = 900; assert(roster[1].position.X == 100)
state.MapManager=object({IsGenerated=function() return true end,
    GetUVPositionFromWorldLocation=function(_,loc) return {X=loc.X/1000,Y=loc.Y/1000} end})
assert(api.map.project(current, location).X == .9)
local top = object({IsGenerated=function() return true end,
    GetUVPositionFromWorldLocation=function() return {X=.25,Y=.75} end})
local stack = object({GetTopMap=function() return top end})
local mapUser = "/Script/OLWorldMap.OL_MapUserComponent"
defs[mapUser] = object()
pc.GetWorld = function() return current end
pc.PlayerState.GetComponentByClass = function(_, class)
    assert(class == defs[mapUser])
    return stack
end
assert(api.map.project(current, location, pc).Y == .75)
top.IsGenerated = function() return false end
assert(api.map.project(current, location, pc) == nil)
top.expired = true
assert(api.map.manager(current, pc) == state.MapManager)
top.expired = false
pc.GetWorld = function() return object({id=111}) end
assert(api.map.manager(current, pc) == state.MapManager)
pc.GetWorld = function() return current end
local held=object({GetItemCount=function() return 8 end,GetTotalWeight=function() return 21 end,IsFull=function() return false end})
local packPath="/Script/Angelscript.BackpackInventoryComponent"
defs[packPath]=object()
function pawn:GetComponentByClass(c) return c==defs[packPath] and held or missing end
assert(api.inventory.summary(api.pawn(api.controller())).weight == 21)
local timeClass=object()
defs["/Script/OLTimeOfDay.OL_TimeOfDaySubsystem"]=timeClass
local clock=object({PauseTime=function(self) self.paused=true end,ResumeTime=function(self) self.paused=false end})
local clockActor = missing
function clock:GetActor() return clockActor end
defs["/Script/Engine.Default__SubsystemBlueprintLibrary"]=object({GetWorldSubsystem=function(_,w,c)
    assert(w==current and c==timeClass);return clock end})
assert(not api.time.setPaused(current,true) and not clock.paused)
assert(api.time.snapshot(current) == nil)
local reading = {CurrentTime=1, DaysPassed=4, DayLengthInSeconds=1800}
clockActor = object({HasTimeStarted=false, GetGameTimeOfDay=function() return reading end})
assert(api.time.snapshot(current) == nil)
clockActor.HasTimeStarted = true
local midnight = api.time.snapshot(current)
assert(midnight.fraction == 0 and midnight.daysPassed == 4 and midnight.dayLengthSeconds == 1800)
reading.CurrentTime = .75
assert(api.time.snapshot(current).fraction == .75 and midnight.fraction == 0)
reading.DayLengthInSeconds = 0
assert(api.time.snapshot(current) == nil)
state.authority=true
assert(api.time.setPaused(current,true) and clock.paused)
assert(api.time.setPaused(current,false) and not clock.paused)
local fn="/Script/Angelscript.CraftingComponent:OnItemCrafted"
assert(not api.hook(fn,function() end))
defs[fn]=object()
local off=assert(api.hook(fn,function() end));off();off();assert(not registered)
current=object({id=1,GameState=state});loop()
current=nil;loop();cancel();cancel()
current=object({id=7});loop();current=nil
assert(stops==1 and table.concat(changes,",")=="none,1,1,none")
local entries, exits = 0, 0
local stopReady = api.onPlayerReady(function(session)
    assert(session.phase == "ready" and session.pawn == pawn)
    entries = entries + 1
    return function() exits = exits + 1 end
end)
assert(api.session().phase == "awaiting_world")
loop()
current = object({id=8, GameState=state})
local getPawn = pc.K2_GetPawn
pc.K2_GetPawn = function() return missing end
assert(api.session().phase == "awaiting_player")
loop()
pc.K2_GetPawn = getPawn
loop(); loop()
assert(entries == 1 and exits == 0)
local firstPawn = pawn
pawn = object({id=9, IsA=firstPawn.IsA})
loop()
assert(entries == 2 and exits == 1)
pawn = object({id=9, IsA=firstPawn.IsA})
loop()
assert(entries == 3 and exits == 2)
pawn = firstPawn
current = nil
loop(); stopReady(); stopReady()
assert(exits == 3)
local asset="/Game/Example.BP_Example"
function LoadAsset(p) assert(p==asset);defs[p.."_C"]=object() end
assert(api.assets.blueprintClass(asset)==defs[asset.."_C"])
defs[asset.."_C"] = object()
assert(api.assets.blueprintClass(asset)==defs[asset.."_C"])
dofile("Developer/examples/PackReport/Scripts/main.lua")
keys[Key.F7]();scheduled()
current=object({id=2,GameState=state});keys[Key.F7]();scheduled()
assert(api.settings.read("PackReport","ShowParty") == true)
ModRef.OnUnload()
assert(api.settings.describe("PackReport") == nil)
package.loadlib = function() return nil, "fixture without native bridge" end
local unavailable, reason = api.crafting.onCrafted(function() end)
assert(not unavailable and reason == "fixture without native bridge" and not registered)
local reported = false
local station = object({GetFullName = function() reported = true; return "TestStation" end})
local crafting = object({GetOwner = function() return station end})
local queue, closed = {}, 0
local consumed = 0
function IsInGameThread() return true end
defs[fn] = object({id=15})
crafting.id, slots[22] = 22, crafting
defs["/Game/Station.Component"] = crafting
local exports = {
    Subscribe=function(address) assert(address == 15); consumed=0; return 3,0 end,
    Produced=function(id) assert(id==3); return consumed + #queue end,
    NextEvent=function(id)
        assert(id == 3)
        local e=table.remove(queue,1)
        if e then consumed=consumed+1; return table.unpack(e) end
    end,
    Unsubscribe=function(id) assert(id == 3); closed=closed+1 end
}
package.loadlib=function(path, name)
    assert(path:match("/TrollheimRuntime/Scripts/CraftEvents.dll$"))
    return exports[name]
end
local delivered = 0
local endCraft = assert(api.crafting.onCrafted(function(owner, comp)
    assert(owner == station and comp == crafting)
    delivered=delivered+1
end))
queue = {{"/Game/Missing", 20},{"/Game/Station.Component", 21},{"/Game/Station.Component", 22}}
loop()
assert(delivered==1)
station.expired=true
queue={{"/Game/Station.Component",22}}
loop()
assert(delivered==1)
endCraft();endCraft()
assert(closed==1)
station.expired=false
dofile("Developer/examples/CraftObserver/Scripts/main.lua")
queue={{"/Game/Station.Component",22}}
loop()
assert(reported)
ModRef.OnUnload()
assert(closed==2)
local partySample, partyStopped, notices = nil, false, {}
api.observe = function(options, sample)
    assert(options.partyDeltas)
    partySample = sample
    return function() partyStopped = true end
end
api.hud.notify = function(title, message)
    assert(title == "Party")
    notices[#notices+1] = message
    return true
end
dofile("Developer/examples/PartyAlerts/Scripts/main.lua")
partySample({session={phase="ready"}})
partySample({session={phase="awaiting_player"}, partyDeltas={joined={{name="Twig",isLocal=false}},left={}}})
assert(#notices == 0)
partySample({session={phase="ready"}, authority=true, partyDeltas={
    joined={{name="Local",isLocal=true},{name="Fern",isLocal=false},{name="Moss",isLocal=false}},
    left={{name="",isLocal=false}}
}})
assert(#notices == 2 and notices[1] == "Fern, Moss joined the world." and notices[2] == "A player left the world.")
partySample({session={phase="ready"}, authority=false, partyChanged=false, partyDeltas={
    joined={{name="Moss",isLocal=false}}, left={{name="Fern",isLocal=false}}
}})
assert(notices[3] == "Moss appeared on your roster." and notices[4] == "Fern disappeared from your roster.")
ModRef.OnUnload()
assert(partyStopped)
print("Runtime contract and Lua example entry points passed.")

