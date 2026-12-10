-- Lua 5.4, from the repository root.
local shared = "Binaries/Win64/ue4ss/Mods/shared/"
package.path = shared .. "?.lua;" .. package.path
local current, barrier, ready, host, gameThread, persistent
local function obj()
    return {generation=1, IsValid=function(self) return not self.dead end}
end
local function newWorld()
    current, barrier = obj(), obj()
    current.GameState = obj()
    current.GameState.HasAuthority = function() return host end
    barrier.IsWorldReady = function() return ready end
    barrier.IsPersistentStateRestored = function() return persistent end
    host, ready, persistent, gameThread = true, true, true, true
end
local inMainLevel = true
local lib = obj()
lib.GetSaveGameDirectory = function() return {ToString=function() return "C:/Fixture/SaveGames/" end} end
lib.IsInMainLevel = function(_, world) return inMainLevel and current == world end
lib.Conv_ObjectToSoftObjectReference = function(_, object)
    local serial = object.generation
    return {GetWeakPtr=function() return {Get=function()
        if serial == object.generation and not object.dead then return object end
    end} end}
end
package.loaded["TrollheimAPI.core"] = {
    api = {
        world=function() return current end,
        isA=function(state) return state ~= nil and inMainLevel end,
        worldSubsystem=function() return barrier end,
        resolve=function() return lib end,
    },
    live=function(o) if o and o:IsValid() then return o end end,
    weakObject=function(obj) return lib:Conv_ObjectToSoftObjectReference(obj):GetWeakPtr() end,
    weakMatches=function(ref,obj) return ref:Get() == obj end,
}
local contextChecks = 0
function IsInGameThread() contextChecks = contextChecks + 1; return gameThread end
local files, injected, writes, reads = {}, nil, 0, 0
package.loadlib = function(path, export)
    assert(path:match("TrollheimRuntime/Scripts/WorldData%.dll$"))
    if export == "ReadWorldDataV1" then
        return function(root,id)
            reads = reads + 1
            assert(root == "C:/Fixture/SaveGames")
            if injected == "read" then return nil, "read failure" end
            return files[id]
        end
    end
    assert(export == "CommitWorldDataV1")
    return function(_, id, expected, data)
        if injected == "write" then return nil, "write failure" end
        if injected == "competing writer" then files[id] = '{"format":1,"entries":{"anotherWriter":true}}' end
        if injected == "race" or files[id] ~= expected then return nil, "concurrent update" end
        writes = writes + 1
        files[id] = data
        return true
    end
end
local nativeLoad = package.loadlib
local prepared, nextTicket, slow, failPublish = {}, 0, true, false
package.loadlib = function(path, symbol)
    if symbol=="PrepareWorldDataV1" then return function(root,id,before,text)
        nextTicket=nextTicket+1; prepared[nextTicket]={id=id,before=before,text=text};return nextTicket
    end end
    if symbol=="FinishWorldDataV1" then return function(ticket,publish)
        local j=assert(prepared[ticket])
        if publish and slow then return false end
        prepared[ticket]=nil
        if not publish then return true end
        if failPublish or files[j.id]~=j.before then return nil,"publish conflict" end
        files[j.id]=j.text;writes=writes+1;return true
    end end
    return nativeLoad(path,symbol)
end
local service = require("TrollheimAPI.world_data")
local db, bridge = service.api, service.bridge
for name in pairs(db) do
    assert(({open=true,onReady=true,null=true,array=true})[name], "Unexpected public world data method: " .. name)
end
local function fails(expected, fn, ...)
    local value, message = fn(...)
    assert(value == nil and type(message) == "string" and message:find(expected,1,true), tostring(message))
end
newWorld()
for _,id in ipairs({"", "../x", "a/b", "a:b", "3mod", string.rep("a",65)}) do
    fails("mod folder ID", db.open, id)
end
local a = assert(db.open("CampNotes"))
local b = assert(db.open("CampNotes"))
local other = assert(db.open("Other"))
assert(a:read("none") == nil and select(2,a:read("none")) == nil)
assert(a:remove("none") and writes == 0)
assert(a:write("enabled", false))
local value, reason = b:read("enabled")
assert(value == false and reason == nil)
assert(other:read("enabled") == nil)
assert(a:write("nothing", db.null))
assert(b:read("nothing") == db.null and b:readJson("nothing") == "null")
assert(a:writeJson("table", '{"array":[1,false,null],"emptyArray":[],"emptyObject":{},"signed":9223372036854775807}'))
local copy = b:read("table")
assert(copy.array[1] == 1 and copy.array[2] == false and copy.array[3] == db.null)
assert(copy.signed == math.maxinteger and next(copy.emptyArray) == nil)
copy.array[1] = 5
table.insert(copy.emptyArray, "added")
assert(a:read("table").array[1] == 1)
assert(b:write("table",copy))
assert(a:read("table").emptyArray[1] == "added")
assert(a:write("empty",db.array()) and a:readJson("empty") == "[]")
assert(a:write("object",{}) and a:readJson("object") == "{}")
assert(b:write("label","n\195\164me\0line") and a:read("label") == "n\195\164me\0line")
assert(b:write("fraction", 0.12345678901234568) and a:read("fraction") == 0.12345678901234568)
assert(a:remove("enabled",false) and b:read("enabled") == nil)
local old = files.CampNotes
local cycle = {}; cycle[1] = cycle
for _, case in ipairs({
    {"cycle", cycle}, {"finite", 0/0}, {"finite", math.huge}, {"dense",{1, [3]=3}},
    {"dense",{1, x=true}}, {"UTF-8",string.char(255)}, {"256 KiB",string.rep("x",256*1024)},
    {"plain JSON",function() end}, {"plain JSON",setmetatable({},{})}
}) do fails(case[1], a.write, a, "bad", case[2]); assert(files.CampNotes == old) end
fails("remove",a.write,a,"blank",nil)
fails("key",a.read,a,"bad\n")
fails("key",a.read,a,"bad\194\159key")
fails("key",a.write,a,string.rep("x",129),true)
fails("duplicate",a.writeJson,a,"bad",'{"k":false,"k":0}')
fails("finite",a.writeJson,a,"bad","1e1000")
fails("signed 64-bit",a.writeJson,a,"bad","18446744073709551615")
fails("signed 64-bit",a.writeJson,a,"bad","-9223372036854775809")
assert(a:writeJson("min", "-9223372036854775808") and a:read("min") == math.mininteger)
fails("deeply nested",a.writeJson,a,"bad",string.rep("[",36).."0"..string.rep("]",36))
for _,v in ipairs({'{"format":2,"entries":{}}','{"format":1,"entries":[]}',"null","false"}) do
    files.CampNotes = v
    fails("document",a.write,a,"bad",false)
    assert(files.CampNotes == v)
end
files.CampNotes = "broken"
local _, unreadable = a:read("missing"); assert(unreadable)
files.CampNotes = old
for mode,err in pairs({read="read failure",write="write failure",race="concurrent update"}) do
    injected=mode; fails(err,a.write,a,"x",1); assert(files.CampNotes == old)
end
injected = nil
do
    local buf = a:buffer()
    local nr, nw = reads, writes
    for i = 1, 500 do assert(buf:write("distance", i)) end
    local coords = {x=1}
    assert(buf:write("pos", coords)); coords.x=2
    assert(buf:write("gone", true) and buf:remove("gone"))
    assert(reads == nr and writes == nw)
    injected = "write"; fails("write failure", buf.flush, buf); injected = nil
    assert(buf:flush() and writes == nw+1)
    assert(a:read("pos").x==1 and a:read("distance")==500 and a:read("gone")==nil)
    nr=reads
    assert(buf:flush() and reads == nr)
    assert(buf:write("clearThis", 3)); buf:clear(); assert(buf:flush() and reads == nr)
    assert(buf:write("large", string.rep("x", 140000)))
    fails("256 KiB", buf.write, buf, "other", string.rep("y",140000))
    assert(buf:remove("large") and buf:write("other", string.rep("y",140000)))
    local priorWorld, priorBarrier = current, barrier
    newWorld(); fails("expired", buf.flush, buf); buf:clear()
    current, barrier = priorWorld, priorBarrier
    a, b = assert(db.open("CampNotes")), assert(db.open("CampNotes"))
end
do
    local callback
    local failCancel, failSchedule = false, false
    function ExecuteInGameThreadWithDelay(ms, cb)
        assert(ms == 50 and not callback)
        if failSchedule then error("scheduler unavailable") end
        callback = function() callback = nil; cb() end
        return 7
    end
    function CancelDelayedAction(h)
        assert(h == 7)
        if failCancel then error("timer already dispatched") end
        callback = nil
    end
    local buf=a:buffer()
    assert(buf:write("checkpoint", 19))
    local status,why
    local function done(success,reason) status,why=success,reason end
    assert(buf:flushAsync(done))
    assert(buf:cancel() and not buf:cancel())
    assert(status==nil and why=="World data write cancelled" and not callback and not next(prepared))
    failCancel = true
    local completions = 0
    assert(buf:flushAsync(function(ok, reason)
        completions = completions + 1
        assert(not ok and reason == "World data write cancelled")
        assert(buf:write("checkpoint", 19))
    end))
    assert(buf:cancel() and completions == 1 and not next(prepared))
    callback()
    assert(not callback and not buf:cancel() and completions == 1)
    failCancel = false
    assert(buf:flushAsync(done))
    failSchedule = true
    callback()
    assert(not status and why:find("scheduler unavailable",1,true) and not next(prepared))
    failSchedule = false
    why=nil
    assert(buf:flushAsync(done))
    local prev=files.CampNotes
    callback();assert(files.CampNotes==prev and status==nil and why==nil)
    fails("in progress",buf.flush,buf);fails("in progress",buf.write,buf,"later",1)
    slow=false;failPublish=true;callback();assert(why=="publish conflict" and not callback)
    failPublish=false;assert(buf:flushAsync(done));callback();assert(status and a:read("checkpoint")==19)
    assert(buf:flushAsync(done) and not callback)
    assert(buf:write("checkpoint",20));assert(buf:flushAsync(done));local c,barr=current,barrier;newWorld()
    callback();assert(not status and why:find("expired",1,true) and next(prepared)==nil)
    current,barrier=c,barr;a,b=assert(db.open("CampNotes")),assert(db.open("CampNotes"))
    assert(a:read("checkpoint")==19)
    local token=assert(bridge.call("open","CampNotes"))
    local receipt=assert(bridge.call("updateAsyncJson","CampNotes",token,{checkpoint="21"},{}))
    assert(bridge.call("writeStatus","CampNotes",token,receipt)=="pending")
    assert(bridge.call("cancelWrite","CampNotes",token,receipt)=="cancelled")
    assert(bridge.call("cancelWrite","CampNotes",token,receipt)=="finished")
    assert(bridge.call("writeStatus","CampNotes",token,receipt)=="failed: World data write cancelled")
    assert(not callback and not next(prepared))
    receipt=assert(bridge.call("updateAsyncJson","CampNotes",token,{checkpoint="21"},{}))
    bridge.stop()
    assert(not callback and not next(prepared))
    assert(bridge.call("writeStatus","CampNotes",token,receipt)=="failed: World data write cancelled")
    receipt=assert(bridge.call("updateAsyncJson","CampNotes",token,{checkpoint="21"},{}))
    for i=1,145 do
        assert(bridge.call("updateAsyncJson","CampNotes",token,{},{}))
        assert(not bridge.call("updateAsyncJson","CampNotes",token,{bad="invalid"},{}))
    end
    assert(bridge.call("writeStatus","CAMPnotes",token,receipt)=="pending")
    callback();assert(bridge.call("writeStatus","CampNotes",token,receipt)=="committed")
    assert(a:read("checkpoint")==21)
    local oldWorld, oldBarrier=current,barrier
    newWorld()
    assert(bridge.call("open","CampNotes")~=token)
    assert(bridge.call("writeStatus","CampNotes",token,receipt)=="committed")
    current,barrier=oldWorld,oldBarrier
    a,b=assert(db.open("CampNotes")),assert(db.open("CampNotes"))
end
local token = assert(bridge.call("open","CampNotes"))
assert(token == bridge.call("open","cAMPnOTES"))
assert(token == bridge.call("open","CampNotes") and bridge.call("writeJson","CampNotes",token,"native","false") == "ok")
assert(a:read("native") == false and bridge.call("readJson","CampNotes",token,"native") == "false")
assert(bridge.call("remove","CampNotes",token,"native") == "ok" and a:read("native") == nil)
local batch = assert(db.open("Batch"))
local batchToken = assert(bridge.call("open","Batch"))
local beforeWrites, beforeReads = writes, reads
assert(batch:update({}) and batch:update({}, {"absent"}) and files.Batch == nil and writes == beforeWrites)
assert(reads == beforeReads + 1)
assert(batch:update({keep="unchanged", drop=false, nested={1,{x=5}}, empty={}, blank=db.array()}))
assert(writes == beforeWrites + 1 and reads == beforeReads + 2)
local savedBytes = files.Batch
do
    local readCount = reads
    local picked = assert(batch:readMany({"missing", "drop", "nested", "blank", "keep"}))
    assert(reads == readCount + 1 and picked.missing == nil and picked.drop == false and picked.keep == "unchanged")
    assert(picked.nested[2].x == 5 and next(picked.blank) == nil and picked.empty == nil)
    picked.nested[2].x = 11
    assert(batch:read("nested")[2].x == 5)
    assert(not next(assert(batch:readMany({}))) and reads == readCount + 2)
    local encoded = assert(bridge.call("readManyJson", "Batch", batchToken, {"drop","missing","blank"}))
    assert(encoded[1] == "false" and encoded[2] == nil and encoded[3] == "[]")
    for _,case in ipairs({{"list", false}, {"list", db.null}, {"list", setmetatable({}, {})},
        {"dense list", {[4]="keep"}}, {"Duplicate", {"keep","keep"}}, {"key", {""}}}) do
        fails(case[1], batch.readMany, batch, case[2])
    end
    assert(reads == readCount + 3)
end
assert(batch:update({nested={1,{x=5}}, empty={}, blank=db.array()}, {"missing"}))
assert(writes == beforeWrites + 1 and files.Batch == savedBytes)
assert(batch:update({empty=db.array(), blank={}, flag=false, nothing=db.null}, {"drop"}))
assert(writes == beforeWrites + 2 and batch:readJson("blank") == "{}" and batch:readJson("empty") == "[]")
assert(batch:read("flag") == false and batch:read("nothing") == db.null and batch:read("drop") == nil)
local flags = assert(batch:readMany({"flag","nothing","drop"}))
assert(flags.flag == false and flags.nothing == db.null and flags.drop == nil)
assert(batch:read("keep") == "unchanged")
savedBytes = files.Batch
local savedWrites = writes
for _,case in ipairs({
    {"table of world",false}, {"table of world",db.null}, {"table of world",db.array()},
    {"key",{[1]="x"}}, {"key",{["bad\n"]=7}}, {"list",{},false}, {"list",{},db.null},
    {"dense list",{good=5},{[3]="missing"}}, {"dense list",{}, {x="keep"}},
    {"Duplicate",{},{"keep","keep"}}, {"set and remove",{flag=false},{"flag"}},
    {"set and remove",{nothing=db.null},{"nothing"}}, {"key",{ok=3},{""}},
    {"plain JSON",{ok=3,broken=setmetatable({},{})},{"keep"}}, {"cycle",{ok=2,broken=cycle}},
    {"plain JSON",{blank=setmetatable({}, {__eq=function() error("unexpected metamethod") end})}},
    {"UTF-8 key",{[string.char(255)]=1}}, {"UTF-8 key",{},{"\0"}},
    {"256 KiB",{a=string.rep("a",150000),b=string.rep("b",150000)}},
}) do
    fails(case[1], batch.update, batch, case[2], case[3])
    assert(writes == savedWrites and files.Batch == savedBytes)
end
assert(bridge.call("updateJson","Batch",batchToken,{flag="false",nothing="null",points="[]"},{"nested"}) == "ok")
assert(batch:readJson("points") == "[]" and batch:read("nothing") == db.null and batch:read("nested") == nil)
savedBytes = files.Batch
fails("duplicate",bridge.call,"updateJson","Batch",batchToken,{good="true",bad='{"x":0,"x":7}'},{"keep"})
assert(files.Batch == savedBytes)
for mode, err in pairs({read="read failure",write="write failure"}) do
    injected = mode
    fails(err,batch.update,batch,{flag=true},{"keep"})
    assert(files.Batch == savedBytes)
end
injected = "competing writer"
fails("concurrent update",batch.update,batch,{partial="attempt"},{"keep"})
injected = nil
assert(batch:read("anotherWriter") and batch:read("partial") == nil)
host=false
fails("host",batch.readMany,batch,{})
fails("host",batch.update,batch,{})
fails("host",bridge.call,"updateJson","Batch",batchToken,{}, {})
host=true
host = false; fails("host",a.write,a,"bad",5); fails("host",db.open,"CampNotes"); host=true
ready = false; fails("restoration",a.read,a,"none"); ready=true
persistent=false; fails("restoration",a.write,a,"bad",1); persistent=true
gameThread=false; fails("game thread",a.read,a,"none"); gameThread=true
inMainLevel=false; fails("gameplay world",db.open,"CampNotes"); inMainLevel=true
current = nil; fails("gameplay world",a.write,a,"bad",1)
newWorld(); fails("expired",a.read,a,"none")
fails("expired",batch.update,batch,{})
fails("expired",batch.readMany,batch,{"flag"})
fails("expired",bridge.call,"updateJson","Batch",batchToken,{},{})
local newToken = assert(bridge.call("open","CampNotes"))
assert(newToken ~= token)
fails("expired",bridge.call,"writeJson","CampNotes",token,"native","1")
local reused = assert(db.open("CampNotes"))
-- Model an allocator reusing both old addresses for objects with new serials.
current.generation, barrier.generation = 2, 2
fails("expired",reused.write,reused,"bad",true)
assert(bridge.call("open","CampNotes") ~= newToken)
assert(not files.CampNotes:find('"bad"',1,true))

local tick, starts, cancels = nil, 0, 0
function LoopInGameThreadWithDelay(delay, cb)
    assert(delay == 500 and not tick)
    tick, starts = cb, starts + 1
    return starts
end
function CancelDelayedAction(handle)
    assert(tick and handle == starts)
    tick, cancels = nil, cancels + 1
end
local logs = {}
local originalPrint = print
print = function(message) logs[#logs+1] = message end
local entered, left, store = 0, 0
local function listen(s)
    assert(s)
    entered, store = entered + 1, s
    return function() left = left + 1 end
end
local s1, s2 = assert(db.onReady("WatchOne", listen)), assert(db.onReady("WatchTwo", listen))
local readBefore = reads
local checkedBefore = contextChecks
assert(starts == 1 and entered == 0)
newWorld(); host = false; tick()
inMainLevel=false; host=true; tick()
inMainLevel=true; ready=false; tick()
assert(entered == 0 and #logs == 0)
ready=true; tick(); tick()
assert(entered == 2 and left == 0 and reads == readBefore and contextChecks == checkedBefore+5)
local oldStore = store
persistent=false; tick(); assert(left == 2 and entered == 2)
persistent=true; tick(); assert(entered == 4 and left == 2)
fails("expired",oldStore.read,oldStore,"unused")
local selfStops, selfLeaves, stopSelf = 0, 0
stopSelf = assert(db.onReady("SelfStop", function()
    selfStops = selfStops + 1
    stopSelf()
    return function() selfLeaves = selfLeaves + 1 end
end))
local stopLeave, leaveCalls, enterCalls = nil, 0, 0
stopLeave = assert(db.onReady("StopOnLeave", function()
    enterCalls = enterCalls + 1
    return function() leaveCalls = leaveCalls + 1; stopLeave() end
end))
local broken = assert(db.onReady("Broken",function() error("fixture callback failed") end))
local badCleanup = assert(db.onReady("BrokenCleanup",function()
    return function() error("fixture cleanup failed") end
end))
tick(); tick()
assert(selfStops == 1 and selfLeaves == 1 and enterCalls == 1 and #logs == 1)
newWorld(); tick()
assert(selfStops == 1 and selfLeaves == 1 and enterCalls == 1 and leaveCalls == 1)
assert(entered == 6 and left == 4 and #logs == 3)
broken(); badCleanup(); assert(#logs == 4)
gameThread=false; tick(); tick()
assert(#logs == 5 and logs[#logs]:find("game thread",1,true))
gameThread=true; newWorld(); tick(); assert(entered == 8)
s1(); s1(); assert(tick and cancels == 0)
s2(); stopSelf(); stopLeave(); assert(not tick and cancels == 1)
local calls, active = {}, true
local stopNative = bridge.watch("CppMod",function(op, token)
    if op == "active" then return active end
    calls[#calls+1] = op
    if op == "enter" then assert(token and bridge.call("readJson","CppMod",token,"missing") == nil) end
    return active
end)
tick(); assert(calls[1] == "enter")
current=nil; tick(); assert(calls[2] == "leave")
newWorld(); tick(); assert(calls[3] == "enter")
active=false; tick(); stopNative()
assert(not tick and starts == 2 and cancels == 2)
fails("callback",db.onReady,"Valid","bad")
assert(not tick)
local liveGeneration, lastToken = 23, nil
local runtimeStop, entries, leaves = nil, 0, 0
package.loadlib = function(path, symbol)
    assert(path == "Mods/ExampleCpp/dlls/main.dll" and symbol == "TrollheimWorldDataWatchV1")
    return function(generation, op, token)
        if generation ~= liveGeneration then return false end
        if op == "enter" then entries, lastToken = entries + 1, token end
        if op == "leave" then leaves = leaves + 1 end
        return true
    end
end
local nativeSetup = require("TrollheimAPI.native_world_data")
local scope = {defer=function(_,stop) runtimeStop=stop end}
local register = nativeSetup(bridge,scope,"Mods/")
assert(not tick)
register("ExampleCpp",liveGeneration)
register("ExampleCpp",liveGeneration)
tick(); assert(entries == 1 and type(lastToken) == "string")
current=nil; tick(); assert(leaves == 1)
newWorld(); tick(); assert(entries == 2)
liveGeneration = liveGeneration + 1
register("ExampleCpp", liveGeneration)
register("ExampleCpp", liveGeneration-1)
tick(); tick(); assert(entries == 3)
runtimeStop(); assert(leaves == 2 and not tick)
register("ExampleCpp", liveGeneration)
assert(not tick)
-- A mod can keep its stop handles after leaving a world.
local retained = setmetatable({}, {__mode="v"})
local function callbacks()
    local state = {visits=0}
    retained[1] = state
    return function() state.visits = state.visits + 1 end,
        function() return state.visits >= 0 end
end
local stopped
do
    local onEnter, isActive = callbacks()
    local watch = require("TrollheimAPI.world_ready")(function() return {} end, function() return {} end)
    stopped = watch("Lifetime", onEnter, isActive)
end
tick()
collectgarbage()
assert(retained[1] and retained[1].visits == 1)
stopped()
collectgarbage()
collectgarbage()
assert(retained[1] == nil and type(stopped) == "function" and not tick)
print = originalPrint
print("World data Lua fixtures passed")
