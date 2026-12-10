-- Run from the kit root with Lua 5.4.
local lib = "Binaries/Win64/ue4ss/Mods/shared/"
package.path = lib .. "?.lua;" .. package.path
package.loaded["TrollheimAPI.inventory_events"] = function() end
local craft = "/Script/Angelscript.CraftingComponent:OnItemCrafted"
local loaded, gameThread = true, true
local timers, reads, pops, lookups = {}, 0, 0, 0
local function object(address)
    return {IsValid=function() return true end, GetAddress=function() return address end}
end
local definition, station, component = object(1), object(2), object(3)
function component:GetOwner() return station end
function IsInGameThread() return gameThread end
package.loaded["TrollheimAPI.gameplay"] = {resolve=function(path)
    if path == craft then return loaded and definition or nil end
    assert(path == "/Game/Craft.Component"); lookups = lookups+1; return component
end}
package.loaded["TrollheimAPI.core"] = {
    live=function(o) return o end, weakObject=function(o) return o end,
    weakMatches=function(ref, obj) return ref and loaded and ref==definition and ref==obj end
}
function LoopInGameThreadWithDelay(ms, f)
    timers[#timers+1]={ms=ms, fn=f}; return #timers
end
function CancelDelayedAction(id) assert(not timers[id].cancelled); timers[id].cancelled=true end
local function active(ms)
    local current
    for _, t in ipairs(timers) do
        if t.ms==ms and not t.cancelled then assert(not current, "duplicate timer");current=t.fn end
    end
    return current
end
local cursor, seq, nextId = {}, 0, 0
local expiredAt
local exports = {
    Subscribe=function(addr)
        assert(addr==1);nextId=nextId+1;cursor[nextId]=seq;return nextId,seq
    end,
    Produced=function(id) assert(cursor[id]);reads=reads+1;return seq end,
    NextEvent=function(id)
        local at=assert(cursor[id]);pops=pops+1
        if at < seq-1024 then return nil,"overflow" end
        assert(at < seq, "unexpected empty read")
        cursor[id]=at+1
        if expiredAt==at+1 then return false end
        return "/Game/Craft.Component",3
    end,
    Unsubscribe=function(id) assert(cursor[id]);cursor[id]=nil;if not next(cursor) then seq=0 end end
}
package.loadlib=function(_,name) return exports[name] end
local events = require("TrollheimAPI.events")
local n, counts, stops = 130, {}, {}
for i=1,n do
    counts[i]=0
    stops[i]=assert(events.onCrafted(function(s,c)
        assert(s==station and c==component);counts[i]=counts[i]+1
    end))
end
local tick=assert(active(50))
for _=1,20 do tick() end
assert(reads==20 and pops==0 and lookups==0 and active(1000))
seq=3
for _=1,7 do
    local before=pops
    tick();assert(pops-before<=64)
    local low,high=math.maxinteger,0
    for _,value in ipairs(counts) do low=math.min(low,value);high=math.max(high,value) end
    assert(high-low<=1, "unfair delivery order")
end
assert(counts[1]==3 and counts[n]==3 and pops==n*3 and lookups==7)
for _,stop in ipairs(stops) do stop();stop() end
assert(not active(50) and not active(1000) and not next(cursor))
local inactiveReads=reads;tick();assert(reads==inactiveReads)

-- A callback can remove another subscriber, subscribe late and raise independently.
local late,lateHits,cancelled,healthy,cancelledHits=nil,0,nil,0,0
local first=assert(events.onCrafted(function()
    cancelled()
    if not late then late=assert(events.onCrafted(function() lateHits=lateHits+1 end)) end
    error("intentional callback error")
end))
cancelled=assert(events.onCrafted(function() cancelledHits=cancelledHits+1 end))
local good=assert(events.onCrafted(function() healthy=healthy+1 end))
seq=2;active(50)();assert(healthy==2 and lateHits==0)
seq=3;active(50)();assert(healthy==3 and lateHits==1 and cancelledHits==0)
first();good();late()

-- Overflow is per cursor; a newly attached listener retains its complete suffix.
local slowHits,recentHits=0,0
local slow=assert(events.onCrafted(function() slowHits=slowHits+1 end))
seq=1020
local recent=assert(events.onCrafted(function() recentHits=recentHits+1 end))
seq=1030;active(50)();assert(slowHits==0 and recentHits==10)
expiredAt=1031;seq=1032;active(50)();assert(recentHits==11);expiredAt=nil
slow();recent()

-- Replacing the last listener inside its callback retires its current pump.
local old, new, newHits=nil,nil,0
old=assert(events.onCrafted(function()
    old();new=assert(events.onCrafted(function() newHits=newHits+1 end))
end))
local oldTick=active(50);seq=3;oldTick();assert(newHits==0 and oldTick~=active(50))
seq=1;oldTick();assert(newHits==0);active(50)();assert(newHits==1)
-- A replacement UFunction at the same address starts a new native subscription.
definition=object(1);seq=2;active(50)();assert(newHits==1)
active(1000)();assert(seq==0 and newHits==1)
seq=1;active(50)();assert(newHits==2)
-- Registrations made outside the game thread wait for discovery and can cancel early.
gameThread=false
local pending=assert(events.onCrafted(function() error("cancelled before attach") end))
pending(); new(); assert(not active(50) and not active(1000))
local deferred=assert(events.onCrafted(function() newHits=newHits+1 end))
assert(not active(50));gameThread=true;active(1000)();seq=1;active(50)();assert(newHits==3)
deferred();assert(not next(cursor) and not active(50) and not active(1000))
local isGameThread = IsInGameThread
IsInGameThread = function() error("GetGameThreadId called before the first engine tick") end
local coldHits = 0
local cold = assert(events.onCrafted(function() coldHits = coldHits + 1 end))
assert(active(1000) and not active(50))
IsInGameThread = isGameThread
active(1000)(); seq=1; active(50)()
assert(coldHits == 1)
cold(); assert(not active(1000) and not active(50))
print("Craft fanout: 130 listeners, 1 idle read per tick, 64-delivery fairness, cancellation, overflow and reload passed")
