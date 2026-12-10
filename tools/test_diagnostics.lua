package.path = "Binaries/Win64/ue4ss/Mods/shared/?.lua;Binaries/Win64/ue4ss/Mods/shared/?/?.lua;"..package.path
local now, delayed, shared = 100, nil, {}
os.clock = function() return now end
ModRef = {
    GetSharedVariable=function(_,k) return shared[k] end,
    SetSharedVariable=function(_,k,v) shared[k]=v end
}
function ExecuteInGameThreadWithDelay(ms,fn) assert(ms==1000); delayed=fn; return 1 end
local function tick()
    now=now+1
    local fn=delayed
    delayed=nil
    assert(fn)()
end
local loadState=assert(load('local m=require("TrollheimAPI.diagnostics"); return m',
    "@/ue4ss/Mods/PackProbe/Scripts/main.lua"))
local d=loadState()
local report=require("TrollheimAPI.diagnostics_report")
assert(d.owner()=="PackProbe" and not d.poll() and not delayed)
report.toggle()
assert(d.poll(true))
local function apiOp() now=now+0.002; return nil,false,42 end
local function callback()
    now=now+0.012
    local a,b,c=d.call(nil,"inventory.summary","call",apiOp)
    assert(a==nil and b==false and c==42)
end
d.call("NativeProbe","observe","callback",callback)
local ok,err=pcall(d.call,"NativeProbe","observe","callback",function() error("probe") end)
assert(not ok and err:find("probe") and d.owner()=="PackProbe")
local key=d.observerKey({party=true,components={"y","x"}})
assert(key==d.observerKey({components={"x","y"},party=true}))
local stop1=d.lease("observe",key,"NativeProbe")
local stop2=d.lease("observe",key,"NativeProbe")
local stopTimer=d.lease("observe","timer:500","NativeProbe")
local cancel=d.lease("worldData","pending","NativeProbe")
d.count("reflection","hits","NativeProbe"); d.count("reflection","misses","NativeProbe")
tick()
local mods,seconds=report.snapshot()
local r=mods.NativeProbe
assert(math.abs(r.observe.callbackMs-12)<0.001 and math.abs(r.observe.elapsedPeak-14)<0.001)
assert(r.observe.errors==1 and r["inventory.summary"].entries==1 and math.abs(r["inventory.summary"].ms-2)<0.001)
-- Exercise the installed facade and real nested helper, including the lower-level component call.
package.preload.UEHelpers=function() return {} end
local api=require("TrollheimAPI")
local valid=function() return true end
StaticFindObject=function() return {IsValid=valid} end
local bag={IsValid=valid,GetItemCount=function() return 2 end,GetTotalWeight=function() return 3 end,
    IsFull=function() return false end}
local actor={IsValid=valid,GetComponentByClass=function() now=now+0.003; return bag end}
assert(api.inventory.summary(actor).weight==3)
tick()
local facade=report.snapshot().PackProbe
assert(facade["inventory.summary"].entries==1 and facade["inventory.summary"].calls==1)
for _,name in ipairs({"components.backpack","component","resolve"}) do
    assert(facade[name].calls==1 and (facade[name].entries or 0)==0,name)
end
assert(math.abs(facade.component.ms-3)<0.001 and (facade["inventory.summary"].ms or 0)<0.001)
local summary=table.concat(report.lines(r,seconds),"\n")
for _,text in ipairs({"Active subscriptions: 2","Sampling timers: 1","500","Pending writes: 1","50.0%","Long-running","same sample"}) do
    assert(summary:find(text,1,true),text)
end
for _=1,3 do
    d.lease("events.inventory","listener:250","NativeProbe")
    d.lease("events.inventory","listener:250","NativeProbe")
    tick()
end
-- Start a new capture to exercise the growth baseline from zero.
report.toggle(); tick()
assert(not report.recording() and not delayed)
report.toggle(); d.poll(true); tick()
for _=1,3 do
    d.lease("events.inventory","listener:250","NativeProbe")
    d.lease("events.inventory","listener:250","NativeProbe")
    tick()
end
assert(table.concat(report.lines(report.snapshot().NativeProbe,4)," "):find("Subscription count is growing",1,true))
stop1();stop1(); stop2();stopTimer();cancel();tick()
local last=report.snapshot().NativeProbe
assert(not last.observe[key] and not last.worldData.pending)
local warned=table.concat(report.lines({["inventory.summary"]={calls=100,entries=100,errors=4,writes=8}},4)," ")
assert(warned:find("Frequent inventory") and warned:find("Repeated API") and warned:find("synchronous writes"))
report.toggle();tick()
assert(not delayed)
report.toggle()
assert(not next((report.snapshot())))
d.poll(true)
for i=1,30 do
    for j=1,48 do d.call("Native"..i,"operation"..j,"call",function() end) end
end
tick()
local all=report.snapshot()
for i=1,30 do assert(all["Native"..i].operation48.calls==1) end
local selected=report.snapshot("Native30")
assert(selected.Native30.operation48.calls==1 and not next(selected.Native29))
print("Diagnostics attribution, exclusive timing, resources, warnings and capture isolation passed.")

-- Stop, export and restart before any producer heartbeat can run.
report.stop()
report.toggle()
d.call("Probe","beforeStop","call",function() end)
d.call("Probe","crossesStop","callback",report.stop)
d.call("Probe","afterStop","call",function() end)
d.count("afterStop","hits","Probe")
local frozen=report.snapshot().Probe
assert(frozen.beforeStop.calls==1 and not frozen.afterStop and not frozen.crossesStop)
local file=assert(report.export("."))
local stream=assert(io.open(file))
local contents=stream:read("*a")
stream:close()
assert(os.remove(file))
assert(contents:find("beforeStop") and not contents:find("afterStop") and not contents:find("crossesStop"))
tick()
assert(report.snapshot().Probe.beforeStop.calls==1)
report.toggle()
d.call("Probe","newCapture","call",function() end)
assert(report.snapshot().Probe.newCapture.calls==1 and not report.snapshot().Probe.beforeStop)

-- Make all bridge operations expensive on the fixture clock. Only the explicit
-- gameplay work belongs in the parent, child and inclusive peak measurements.
local get,set=ModRef.GetSharedVariable,ModRef.SetSharedVariable
ModRef.GetSharedVariable=function(...) now=now+0.004; return get(...) end
ModRef.SetSharedVariable=function(...) now=now+0.010; return set(...) end
d.call("Timing","parent","callback",function()
    now=now+0.003
    d.call(nil,"child","call",function()
        d.count("reflection","hits")
        now=now+0.007
    end)
    local release=d.lease("watchWorld","timer:500")
    release()
end)
local timed=report.snapshot().Timing
assert(math.abs(timed.parent.callbackMs-3)<0.001)
assert(math.abs(timed.child.ms-7)<0.001)
assert(math.abs(timed.parent.elapsedPeak-10)<0.001)
assert(timed.reflection.hits==1)
ModRef.GetSharedVariable=get

local runs=0
local function gameplay()
    runs=runs+1
    return nil,false,42,nil
end
local originalError={}
local function verifyGameplay()
    local result=table.pack(d.call("Isolation","probe","call",gameplay))
    assert(result.n==4 and result[1]==nil and result[2]==false and result[3]==42 and result[4]==nil)
    local ok,err=pcall(d.call,"Isolation","probe","call",function() error(originalError,0) end)
    assert(not ok and err==originalError and d.owner()=="PackProbe")
end
ModRef.SetSharedVariable=function() error("simulated metadata failure") end
verifyGameplay()
local release=d.lease("probe","listeners","Isolation")
release()
d.count("probe","hits","Isolation")
ModRef.SetSharedVariable=function(self,k,v)
    if k:find("/metric/",1,true) then error("simulated counter failure") end
    return set(self,k,v)
end
verifyGameplay()
ModRef.GetSharedVariable=function() error("simulated read failure") end
verifyGameplay()
ModRef.GetSharedVariable,ModRef.SetSharedVariable=get,set
verifyGameplay()
assert(runs==4 and report.snapshot().Isolation.probe.calls>=2)

-- Keep the reader in a separate producer state so it can only see shared faults.
package.loaded["TrollheimAPI.diagnostics"]=nil
local producer=assert(load('local d=require("TrollheimAPI.diagnostics"); return d',
    "@/Mods/FailingProbe/Scripts/main.lua"))()
report.stop()
report.toggle()
local logCount,attempts=0,0
local originalPrint=print
print=function() logCount=logCount+1 end
ModRef.SetSharedVariable=function(self,k,v)
    if k:find("/state/",1,true) then
        attempts=attempts+1
        error(attempts%2==0 and "fault A" or "fault B")
    end
    return set(self,k,v)
end
for i=1,200 do producer.count("reflection","hits") end
assert(attempts==200 and logCount==1)
now=now+60
producer.count("reflection","hits")
assert(logCount==2)
print=originalPrint
ModRef.SetSharedVariable=set
report.stop()
local empty,_,incomplete=report.snapshot()
assert(not next(empty) and incomplete)
local warningReport=assert(report.export("."))
local f=assert(io.open(warningReport))
assert(f:read("*a"):find(report.incompleteWarning,1,true))
f:close()
assert(os.remove(warningReport))
report.toggle()
assert(not select(3,report.snapshot()))

-- A write outage can also block the warning marker. Recover it on the next
-- producer poll after stop, even if the reader already cached an empty capture.
ModRef.SetSharedVariable=function() error("test bridge unavailable") end
producer.count("reflection","hits")
ModRef.SetSharedVariable=set
report.stop()
assert(not select(3,report.snapshot()))
producer.poll()
assert(select(3,report.snapshot()))
report.toggle()
producer.poll()
assert(not select(3,report.snapshot()))
