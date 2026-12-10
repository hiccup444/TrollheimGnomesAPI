-- Run from the Developer Kit root with Lua 5.4.
local lib = "Binaries/Win64/ue4ss/Mods/shared/TrollheimAPI/"
local eventsFile = lib .. "events.lua"
local function object(address, name)
    return {
        IsValid = function(self) return not self.expired end,
        GetAddress = function() return address end,
        GetFullName = function() return "TestComponent " .. name end
    }
end
local calls, cancellations, streams, intervals = {}, {}, {}, {}
function LoopInGameThreadWithDelay(ms, fn)
    assert(ms == 50 or ms == 1000)
    calls[#calls+1] = fn
    intervals[#calls] = ms
    return #calls
end
local function tick(ms)
    local count = 0
    for i=1,#calls do
        if intervals[i] == ms and not cancellations[i] then calls[i](); count=count+1 end
    end
    return count
end
function CancelDelayedAction(id)
    assert(not cancellations[id])
    cancellations[id] = true
end
local defs = {}
local pawn, bag = object(10, "/Test.Gnome"), object(20, "/Test.Gnome.Backpack")
local playing, sessionReads, definitionReads = true, 0, 0
local api = {
    resolve = function(path) definitionReads=definitionReads+1; return defs[path] end,
    session = function()
        sessionReads = sessionReads + 1
        return playing and {pawn=pawn} or {}
    end,
    components = {backpack=function(p) assert(p==pawn); return bag end},
    scope = dofile(lib .. "scope.lua")
}
package.loaded["TrollheimAPI.core"] = {live=function(o) return o and o:IsValid() and o end}
package.loaded["TrollheimAPI.gameplay"] = api
PropertyTypes = {ObjectProperty={}}
local function property(name, kind)
    return {
        GetFName=function() return {ToString=function() return name end} end,
        IsA=function(_, k) return k==kind end,
        GetAddress=function() return 99 end
    }
end
local fn = object(4, "/Test.Notify")
local key = "/Script/Angelscript.EncumberanceAttributeManager:OnIndicesModified_Response"
local stopCalls, stopNative = {}, {}
local exports = {
    SubscribeInventory = function(addr, prop)
        assert((addr==4 or addr==5) and prop==99)
        local id = #streams+1
        streams[id] = {}
        return id
    end,
    NextEvent = function(id)
        assert(not stopCalls[id])
        local e = table.remove(streams[id],1)
        if e then return table.unpack(e) end
    end,
    Unsubscribe = function(id) assert(not stopCalls[id]); stopCalls[id]=true end
}
package.loadlib = function(path, name)
    assert(path:match("/TrollheimRuntime/Scripts/CraftEvents.dll$"))
    return exports[name], "missing export"
end
local events = dofile(eventsFile)
local early = assert(events.onInventoryChanged(function() end))
local cancelled = assert(events.onInventoryChanged(function() error("cancelled subscriber fired") end))
cancelled();cancelled()
assert(definitionReads==1 and tick(1000)==1 and definitionReads==2 and #streams==0)
early()
assert(tick(1000)==0)
defs[key] = fn
fn.ForEachProperty = function(_,visit) visit(property("InventoryComponent",{})) end
assert(events.onInventoryChanged(function() end) == nil)
fn.ForEachProperty = function(_,visit) visit(property("InventoryComponent",PropertyTypes.ObjectProperty)) end
defs[key] = nil
local received = 0
local stop = assert(events.onInventoryChanged(function(p,b)
    assert(p==pawn and b==bag)
    received = received+1
end))
assert(#streams==0 and tick(50)==0)
defs[key] = fn
assert(tick(1000)==1 and #streams==1)
local polls = definitionReads
assert(tick(1000)==1 and definitionReads==polls)
tick(50)
assert(sessionReads==0 and received==0)
streams[1] = {{"/Test.Other.Backpack",99},{"/Test.Old.Backpack",20},{"/Test.Gnome.Backpack",20},{"/Test.Gnome.Backpack",20}}
tick(50)
assert(sessionReads==1 and received==1)
playing=false
streams[1] = {{"/Test.Gnome.Backpack",20}}
tick(50)
assert(received==1)
playing, pawn, bag = true, object(11, "/Test.New"), object(22, "/Test.New.Backpack")
streams[1] = {{"/Test.Gnome.Backpack",20},{"/Test.New.Backpack",22}}
tick(50)
assert(received==2)
local bad = assert(events.onInventoryChanged(function() error("deliberate observer failure") end))
streams[2] = {{"/Test.New.Backpack",22}}
tick(50)
assert(stopCalls[2] and not stopCalls[1])
bad()
fn.expired = true
defs[key] = nil
assert(tick(1000)==1 and stopCalls[1] and tick(50)==0)
local replacement = object(5,"/Test.NewNotify")
replacement.ForEachProperty = fn.ForEachProperty
defs[key] = replacement
assert(tick(1000)==1 and #streams==3)
streams[3] = {{"/Test.New.Backpack",22}}
assert(tick(50)==1 and received==3)
stop();stop()
assert(stopCalls[3] and tick(50)==0 and tick(1000)==0)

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
    return function(kind, actor, component)
        assert(actor==11 and component==22)
        dispatched[#dispatched+1]=id..kind
        return needs[id][1] or needs[id][2]
    end
end
local scope = api.scope()
host(api,scope,"/Mods/",{A=true,B=true})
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
host(api,api.scope(),"/Mods/",{A=true,B=true})
assert(#calls == timers)
print("Inventory event queue, possession changes, C++ event host and subscription cleanup passed.")
