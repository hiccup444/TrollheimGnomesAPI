-- Publish completed counters by service so other Lua states can export immediately.
local M = {}
local prefix = "TrollheimAPI/diagnostics/"
local state
for level = 2, 64 do
    local info = debug.getinfo(level, "S")
    if not info then break end
    state = info.source:gsub("\\", "/"):match("/([^/]+)/[Ss]cripts/")
    if state then break end
end
local function safeId(id)
    return type(id) == "string" and #id > 0 and #id <= 255 and not id:find("[%c/\\]") and utf8.len(id) and id
end
state = ModRef and ModRef.GetSharedVariable and safeId(state) or nil
local token, scheduled = "", false
local recordKey = prefix.."record"
local nextErrorLog=0
local failedCapture,pendingWarning,retryWarningAt
local rows, gauges = {}, {}
local trends = {}
local frames = setmetatable({}, {__mode="k"})
local clock = os.clock
local source = debug.getinfo(1,"S").source:gsub("\\","/")
local base = source:match("^@(.*/)[^/]+/TrollheimAPI/diagnostics%.lua$")
local microseconds
local function timestamp()
    if microseconds == nil then
        microseconds = base and package.loadlib(base.."TrollheimRuntime/Scripts/ReflectedTypes.dll","DiagnosticMicroseconds") or false
    end
    if microseconds then return microseconds()/1000 end
    return clock()*1000
end
local function read(k) return ModRef:GetSharedVariable(prefix .. k) end
local function write(k,v) ModRef:SetSharedVariable(prefix .. k,v) end
M.read, M.write = read, write

local function publishWarning()
    if pcall(write,"incomplete/"..pendingWarning,true) then pendingWarning=nil
    else retryWarningAt=clock()+1 end
end

local function noteFailure()
    local capture=token
    -- A producer's first read of the recording flag can itself be the failure.
    if capture=="" and read("end")=="" then capture=read("sequence") end
    if capture and capture~="" and capture~=failedCapture then
        failedCapture,pendingWarning=capture,capture
        publishWarning()
    end
end

function M.incomplete(capture)
    if not capture then return false end
    if capture==failedCapture then return true end
    local ok,flag=pcall(read,"incomplete/"..capture)
    return not ok or flag==true
end

local function fault(reason)
    local now=clock()
    if now>=nextErrorLog then
        nextErrorLog=now+60
        local message=type(reason)=="string" and reason or "unknown diagnostics error"
        pcall(print,"[TrollheimAPI] Diagnostics sample may be incomplete: "..message.."\n")
    end
    pcall(noteFailure)
end

local function guarded(fn,...)
    local ok,value=pcall(fn,...)
    if ok then return value end
    fault(value)
end
function M.owner()
    local frame = frames[coroutine.running()]
    return frame and frame.owner or state
end

local metricNames = {"calls","entries","elapsedPeak","ms","peak","callbacks","callbackMs","callbackPeak",
    "samples","sampleMs","samplePeak","errors","hits","misses","writes"}
M.metricNames = metricNames
local metricIndex={}
for i,name in ipairs(metricNames) do metricIndex[name]=i end
local function publishRow(r,lastField)
    r.width=math.max(r.width or 0,metricIndex[lastField])
    local values = r.values
    for i=1,r.width do values[i]=r[metricNames[i]] end
    write(r.key,token.." "..table.concat(values," "))
end

local publish
local function row(id, service)
    rows[id] = rows[id] or {}
    local r = rows[id][service]
    if not r then
        r = {calls=0, entries=0, elapsedPeak=0, ms=0, peak=0, callbacks=0, callbackMs=0, callbackPeak=0,
             samples=0, sampleMs=0, samplePeak=0, errors=0, hits=0, misses=0, writes=0}
        r.key = "metric/"..state.."/"..id.."/"..service
        r.values = {}
        rows[id][service] = r
    end
    if not r.indexed then
        publish(false,id)
        r.indexed=true
    end
    return r
end

publish = function(sampleGrowth, changedOwner)
    local json = require("TrollheimAPI.world_json")
    for id,services in pairs(gauges) do
        trends[id] = trends[id] or {}
        for name,g in pairs(sampleGrowth and services or {}) do
            local n = g.listeners or 0
            for key,count in pairs(g) do
                if key:match("^listener:") or key:match("^observer:") or ((name=="onPlayerReady" or name=="watchWorld") and key:match("^timer:")) then
                    n=n+count
                end
            end
            local history=trends[id][name] or {last=n,base=n,rises=0}
            if n<history.last then history.base,history.rises=n,0
            elseif n>history.last then history.rises=history.rises+1 end
            history.last=n
            trends[id][name]=history
            g.growth=history.rises>=3 and n-history.base or nil
        end
    end
    local owners = {}
    for id in pairs(rows) do owners[id]=true end
    for id in pairs(gauges) do owners[id]=true end
    local time = clock()
    for id in pairs(owners) do
        if not changedOwner or changedOwner==id then
            local names={}
            for name in pairs(rows[id] or {}) do names[#names+1]=name end
            local data={token=token,time=time,services=names,gauges=gauges[id] or {}}
            write("state/"..state.."/"..id,json.encode(data))
        end
    end
    write("state/"..state,json.encode({token=token,time=time,owners=owners}))
    local ids = read("states") or ""
    if not ("\n"..ids.."\n"):find("\n"..state.."\n",1,true) then
        write("states", ids == "" and state or ids.."\n"..state)
    end
end
local function heartbeat()
    scheduled = false
    if M.poll() then publish(true) end
end
local function poll()
    if not state then return false end
    local current = ModRef:GetSharedVariable(recordKey) or ""
    if pendingWarning and (current~=token or clock()>=retryWarningAt) then publishWarning() end
    if current ~= token then
        rows, trends, token = {}, {}, current
        for _,services in pairs(gauges) do
            for _,g in pairs(services) do g.growth=nil end
        end
        if current~="" and next(gauges) then publish(true) end
    end
    if token ~= "" and not scheduled then
        scheduled = true
        local ok, handle = pcall(ExecuteInGameThreadWithDelay,1000,function()
            guarded(heartbeat)
        end)
        if not ok or not handle then
            scheduled=false
            fault(ok and "Could not schedule diagnostics heartbeat" or handle)
        end
    end
    return token ~= ""
end

function M.poll() return guarded(poll) end

local function recordCall(frame,service,elapsed,parent,result)
    if ModRef:GetSharedVariable(recordKey)~=frame.capture then return end
    local r=row(frame.owner,service)
    local kind=frame.kind
    r.elapsedPeak = math.max(r.elapsedPeak,elapsed)
    local ms = math.max(0,elapsed-frame.nested)
    local lastField
    if kind == "callback" then
        lastField="callbackPeak"
        r.callbacks, r.callbackMs = r.callbacks+1, r.callbackMs+ms
        r.callbackPeak = math.max(r.callbackPeak,ms)
    elseif kind == "sample" then
        lastField="samplePeak"
        r.samples, r.sampleMs = r.samples+1, r.sampleMs+ms
        r.samplePeak = math.max(r.samplePeak,ms)
    else
        lastField="peak"
        r.calls, r.ms = r.calls+1, r.ms+ms
        if not parent or parent.kind=="callback" then r.entries=r.entries+1 end
        r.peak = math.max(r.peak,ms)
    end
    if not result[1] or (kind ~= "callback" and not result[2] and type(result[3])=="string") then
        lastField="errors"
        r.errors = r.errors+1
    end
    publishRow(r,lastField)
end

-- Keep the mod invocation outside protected diagnostics work so a metric failure
-- cannot replace its return values, mask its exception, or run it a second time.
function M.call(id, service, kind, fn, ...)
    if not state then return fn(...) end
    local parent
    if token~="" or id or next(frames) then parent=frames[coroutine.running()] end
    local entered=parent and parent.start and guarded(timestamp)
    local active=M.poll()
    local inherited=parent and parent.owner or state
    id=id and safeId(id) or inherited
    if not active and not entered and id==inherited then return fn(...) end

    local thread=coroutine.running()
    local frame={owner=id,kind=kind,capture=token,nested=0,overhead=0}
    frames[thread]=frame
    if active or entered then frame.start=guarded(timestamp) end
    local result=table.pack(pcall(fn,...))
    local finished=frame.start and guarded(timestamp)
    frames[thread]=parent
    if finished then
        local elapsed=math.max(0,finished-frame.start-frame.overhead)
        if active then guarded(recordCall,frame,service,elapsed,parent,result) end
        if entered then
            local left=guarded(timestamp)
            if left then parent.overhead=parent.overhead+math.max(0,left-entered-elapsed) end
            if active then parent.nested=parent.nested+elapsed end
        end
    end
    if not result[1] then error(result[2],0) end
    return table.unpack(result,2,result.n)
end

function M.wrap(service, fn, kind, id)
    if not state or type(fn) ~= "function" then return fn end
    return function(...) return M.call(id,service,kind,fn,...) end
end
-- Cache counters and registration gauges can publish from inside a measured call.
local function bookkeeping(fn,...)
    local frame=token~="" and frames[coroutine.running()]
    local start=frame and frame.start and guarded(timestamp)
    local result=guarded(fn,...)
    if start then
        local finish=guarded(timestamp)
        if finish then frame.overhead=frame.overhead+finish-start end
    end
    return result
end
local function count(service, key, id)
    if M.poll() then
        local r = row(id or M.owner(),service)
        r[key] = r[key]+1
        publishRow(r,key)
    end
end

function M.count(...) return bookkeeping(count,...) end

local function lease(service, key, id)
    if not state then return end
    id = id or M.owner()
    gauges[id] = gauges[id] or {}
    local g = gauges[id][service] or {}
    gauges[id][service] = g
    g[key] = (g[key] or 0)+1
    if M.poll() then guarded(publish,false,id) end
    local live = true
    local function release()
        if not live then return end
        live = false
        g[key] = g[key]-1
        if g[key]==0 then g[key]=nil end
        if M.poll() then guarded(publish,false,id) end
    end
    return function() bookkeeping(release) end
end
function M.lease(...) return bookkeeping(lease,...) end

function M.callback(service, fn)
    return M.wrap(service,fn,"callback",M.owner())
end

-- Shared samplers belong to the runtime state. Dedicated timers follow their observer.
function M.timers(service, shared)
    local releases = {}
    local function start(ms,fn)
        local id = shared and state or M.owner()
        local handle = LoopInGameThreadWithDelay(ms,M.wrap(service,fn,"sample",id))
        if handle and state then releases[handle] = M.lease(service,"timer:"..ms,id) end
        return handle
    end
    local function cancel(handle)
        local result = CancelDelayedAction(handle)
        if releases[handle] then releases[handle](); releases[handle]=nil end
        return result
    end
    return start,cancel
end

function M.observerKey(options)
    local flags = {}
    for _,key in ipairs({"inventory","party","map","alive","timeOfDay","partyChanges","partyDeltas","quests"}) do
        if options[key] then flags[#flags+1]=key end
    end
    local components = {}
    for _,name in ipairs(options.components or {}) do components[#components+1]=name end
    table.sort(components)
    return "observer:"..(options.intervalMs or 500)..":"..table.concat(flags,",")..":"..table.concat(components,",")
end
return M
