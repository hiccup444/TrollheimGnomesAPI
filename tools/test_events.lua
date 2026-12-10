-- Run from the Developer Kit root with Lua 5.4.
local lib = "Binaries/Win64/ue4ss/Mods/shared/TrollheimAPI/"
package.path = "Binaries/Win64/ue4ss/Mods/shared/?.lua;" .. package.path
local function object(address, name)
    return {
        IsValid=function(self) return not self.expired end,
        GetAddress=function() return address end,
        GetFullName=function() return "TestComponent " .. name end
    }
end
local calls, cancellations, intervals = {}, {}, {}
function LoopInGameThreadWithDelay(ms, fn)
    assert(ms==50 or ms==250 or ms==1000)
    calls[#calls+1] = fn
    intervals[#calls] = ms
    return #calls
end
function CancelDelayedAction(id) assert(not cancellations[id]); cancellations[id]=true end
local function tick(ms)
    local count = 0
    for i=1,#calls do
        if intervals[i]==ms and not cancellations[i] then calls[i](); count=count+1 end
    end
    return count
end

local defs, streams, closed = {}, {}, {}
local pawn, bag = object(10,"/World.Gnome"), object(20,"/World.Gnome.Backpack")
local sessionReads, definitionReads, playing = 0,0,false
local api = {
    resolve=function(path) definitionReads=definitionReads+1; return defs[path] end,
    session=function() sessionReads=sessionReads+1; return playing and {pawn=pawn} or {} end,
    components={backpack=function(p) assert(p==pawn); return bag end},
    scope=dofile(lib.."scope.lua")
}
local function live(o) return o and o:IsValid() and o or nil end
function IsInGameThread() return true end
package.loaded["TrollheimAPI.core"] = {live=live, weakObject=function(o) return o end,
    trackObject=function(previous, current) return current, previous ~= current end,
    weakMatches=function(r,o) return r and live(r) == o end, sameObject=function(a,b)
    return live(a) and live(b) and a:GetAddress()==b:GetAddress()
end}
package.loaded["TrollheimAPI.gameplay"] = api
local events = dofile(lib.."events.lua")
local craft = "/Script/Angelscript.CraftingComponent:OnItemCrafted"
local station,component=object(22,"/Craft.Station"),object(23,"/Craft.Component")
component.GetOwner=function() return station end
defs["/Craft.Component"]=component
local exports={
    Subscribe=function(address)
        assert(address==4 or address==5)
        streams[#streams+1]={}
        return #streams,0
    end,
    Produced=function(id) return (streams[id].consumed or 0) + #streams[id] end,
    NextEvent=function(id)
        assert(not closed[id])
        local record=table.remove(streams[id],1)
        if record then streams[id].consumed=(streams[id].consumed or 0)+1; return table.unpack(record) end
    end,
    Unsubscribe=function(id) assert(not closed[id]);closed[id]=true end
}
package.loadlib=function() return nil,"missing native helper" end
local none,err = events.onCrafted(function() end)
assert(none==nil and err=="missing native helper")
package.loadlib=function(path,name)
    assert(path:match("/TrollheimRuntime/Scripts/CraftEvents.dll$"))
    return exports[name]
end
local crafts=0
local finish=assert(events.onCrafted(function(a,c) assert(a==station and c==component);crafts=crafts+1 end))
local cancelEarly=assert(events.onCrafted(function() error("cancelled subscription fired") end))
cancelEarly();cancelEarly()
assert(definitionReads==1 and tick(1000)==1 and definitionReads==2 and #streams==0)
defs[craft]=object(4,craft)
assert(tick(1000)==1 and #streams==1)
local initialReads=definitionReads
assert(tick(1000)==1 and definitionReads==initialReads)
streams[1]={{"/Craft.Component",23},{"/Craft.Component",23}}
assert(tick(50)==1 and crafts==2)
defs[craft].expired=true
defs[craft]=nil
assert(tick(1000)==1 and closed[1] and tick(50)==0)
defs[craft]=object(5,craft)
assert(tick(1000)==1 and #streams==2)
streams[2]={{"/Craft.Component",23}}
assert(tick(50)==1 and crafts==3)
finish();finish()
assert(closed[2] and tick(1000)==0 and sessionReads==0)

-- Every subscriber to a local or replicated backpack shares one scalar read.
package.loadlib=function() error("backpack revisions must work without a native hook") end
local received=0
local cancelled=assert(events.onInventoryChanged(function() error("stopped before baseline") end))
cancelled()
assert(tick(250)==0)
local stop=assert(events.onInventoryChanged(function(p,b)
    assert(p==pawn and b==bag)
    received=received+1
end))
local different=0
local other=assert(events.onInventoryChanged(function() different=different+1 end))
assert(tick(250)==1 and sessionReads==1)
playing=true
bag.InventoryList={ArrayReplicationKey=71}
assert(tick(250)==1 and received==0)
bag.InventoryList=nil
assert(tick(250)==1 and tick(250)==1 and received==0 and different==0)
bag.InventoryList={ArrayReplicationKey=72}
assert(tick(250)==1 and received==1 and different==1)
assert(tick(250)==1 and received==1)
bag.InventoryList.ArrayReplicationKey=1572
assert(tick(250)==1 and received==2 and different==2)
other();other()
local bad=assert(events.onInventoryChanged(function() error("deliberate observer failure") end))
bag.InventoryList.ArrayReplicationKey=-2147483648
assert(tick(250)==1 and received==3 and different==2)
bad()
-- The previous raw wrappers can still appear valid after the addresses are reused.
pawn,bag=object(10,"/World.New"),object(20,"/World.New.Backpack")
bag.InventoryList={ArrayReplicationKey=1}
assert(tick(250)==1 and received==3)
bag.InventoryList.ArrayReplicationKey=2
assert(tick(250)==1 and received==4)
playing=false
assert(tick(250)==1 and received==4)
playing=true
bag.InventoryList.ArrayReplicationKey=9
assert(tick(250)==1 and received==4)
bag.InventoryList.ArrayReplicationKey=10
assert(tick(250)==1 and received==5)
stop();stop()
assert(tick(250)==0 and tick(1000)==0 and tick(50)==0)
local hud = setmetatable({}, {__mode="v"})
local function subscribeHud(key)
    local view = {}
    hud[key] = view
    return assert(events.onInventoryChanged(function() return view end))
end
local stopFirst, stopSecond = subscribeHud(1), subscribeHud(2)
stopFirst()
collectgarbage("collect")
assert(not hud[1] and hud[2], "stopping one backpack listener retained its HUD or released its peer")
bag.InventoryList = nil
assert(tick(250)==1 and tick(250)==1)
collectgarbage("collect")
assert(hud[2], "transient sampling error released an active subscriber")
stopFirst(); stopSecond()
collectgarbage("collect")
assert(not hud[2] and tick(250)==0)
local stopNative={}
-- Exercise native registration, independent interests and quiet-period teardown.
local host = dofile(lib .. "native_events.lua")
local needs = {A={true,true}, B={false,true}}
local callbacks, dispatched = {}, {}
local registering
local function listener(name)
    return function(cb)
        local key = registering .. name
        callbacks[key] = cb
        return function()
            assert(not stopNative[key])
            stopNative[key]=true
        end
    end
end
api.events = {onCrafted=listener("crafted"),onInventoryChanged=listener("inventoryChanged")}
package.loadlib = function(path,name)
    local id = assert(path:match("/([AB])/dlls/main.dll$"))
    if name=="TrollheimEventOptionsV1" then
        return function() registering=id;return table.unpack(needs[id]) end
    end
    assert(name=="TrollheimEventDeliverV1")
    return function(generation, kind, actor, component)
        assert(generation==1)
        assert(actor==pawn:GetAddress() and component==bag:GetAddress())
        dispatched[#dispatched+1]=id..kind
        return needs[id][1] or needs[id][2]
    end
end
local scope = api.scope()
host(api,scope,"/Mods/",{A=1,B=1})
assert(callbacks.Acrafted and callbacks.AinventoryChanged and callbacks.BinventoryChanged and not callbacks.Bcrafted)
callbacks.Acrafted(pawn,bag);callbacks.BinventoryChanged(pawn,bag)
assert(table.concat(dispatched,",")=="Acrafted,BinventoryChanged")
needs.B={false,false}
assert(tick(1000)==1)
assert(stopNative.BinventoryChanged and not stopNative.Acrafted)
scope:close();scope:close()
assert(stopNative.Acrafted and stopNative.AinventoryChanged and tick(1000)==0)
local timers = #calls
api.events.onCrafted = function() return nil, "function unavailable" end
api.events.onInventoryChanged = api.events.onCrafted
host(api,api.scope(),"/Mods/",{A=1,B=1})
assert(#calls == timers)
-- The replacement DLL owner can attach before the old runtime heartbeat.
local ownerGeneration, hits, releases = 1, 0, 0
local onCrafted
api.events.onCrafted = function(cb)
    onCrafted = cb
    return function() releases = releases+1 end
end
package.loadlib = function(_, export)
    if export == "TrollheimEventOptionsV1" then
        return function(generation) return generation==nil or generation==ownerGeneration, false end
    end
    return function(first)
        if type(first)=="number" and first~=ownerGeneration then return false end
        hits=hits+1
        return true
    end
end
local oldScope, newScope = api.scope(), api.scope()
host(api, oldScope, "/Mods/", {A=1})
local previous = onCrafted
ownerGeneration = 2
host(api, newScope, "/Mods/", {A=2})
previous(pawn,bag)
assert(hits==0 and releases==1, "stale listener delivered to replacement native mod")
onCrafted(pawn,bag)
assert(hits==1)
oldScope:close();newScope:close()
assert(releases==2)
print("Craft discovery, backpack revisions, possession changes and C++ event cleanup passed.")
