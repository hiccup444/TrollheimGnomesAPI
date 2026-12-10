local bus = require("TrollheimAPI.diagnostics")
local json = require("TrollheimAPI.world_json")
local report = {}
report.incompleteWarning="Some diagnostic samples could not be recorded. The results may be incomplete."
local function sorted(t)
    local keys = {}
    for k in pairs(t) do keys[#keys+1]=k end
    table.sort(keys)
    return keys
end
report.sorted = sorted

function report.recording() return (bus.read("record") or "") ~= "" end
function report.stop()
    if report.recording() then
        bus.write("record","")
        bus.write("end",tostring(os.clock()))
    end
end
function report.toggle()
    if report.recording() then
        report.stop()
    else
        local sequence = tostring((tonumber(bus.read("sequence")) or 0)+1)
        bus.write("start",tostring(os.clock()))
        bus.write("end","")
        bus.write("sequence",sequence)
        bus.write("record",sequence)
    end
end
local function mergeCounters(dest,raw,token)
    local sequence,values=raw:match("^(%d+) (.*)$")
    if sequence~=token then return end
    local i=0
    for value in values:gmatch("%S+") do
        i=i+1
        local key=bus.metricNames[i]
        local n=tonumber(value)
        if key and n and n~=0 then
            if key:lower():find("peak",1,true) then dest[key]=math.max(dest[key] or 0,n)
            else dest[key]=(dest[key] or 0)+n end
        end
    end
end

local frozenToken,frozenMods,frozenSeconds
function report.snapshot(selected)
    local token = bus.read("sequence")
    local stoppedAt = tonumber(bus.read("end"))
    if stoppedAt and selected==nil and frozenToken==token and frozenMods then
        return frozenMods,frozenSeconds,bus.incomplete(token)
    end
    local finish = stoppedAt or os.clock()
    local seconds = math.max(0.001,finish-(tonumber(bus.read("start")) or finish))
    local mods = {}
    local function target(id,name)
        mods[id] = mods[id] or {}
        mods[id][name] = mods[id][name] or {}
        return mods[id][name]
    end
    local sources = {}
    for state in (bus.read("states") or ""):gmatch("[^\n]+") do
        local ok,s = pcall(json.decode,bus.read("state/"..state) or "")
        if ok and s.token==token and type(s.owners)=="table" then
            sources[state]=s.owners
            for id in pairs(s.owners) do mods[id]={} end
        end
    end
    if selected~=nil and not mods[selected] then selected=sorted(mods)[1] end
    for state,owners in pairs(sources) do
        for id in pairs(owners) do
            if not selected or selected==id then
                local ready,data=pcall(json.decode,bus.read("state/"..state.."/"..id) or "")
                if ready and data.token==token then
                    for _,name in ipairs(data.services) do
                        local raw=bus.read("metric/"..state.."/"..id.."/"..name) or ""
                        mergeCounters(target(id,name),raw,token)
                    end
                    if finish-data.time < 4 then
                        for name,g in pairs(data.gauges) do
                            local r=target(id,name)
                            for key,value in pairs(g) do
                                if key=="growth" then r[key]=math.max(r[key] or 0,value)
                                else r[key]=(r[key] or 0)+value end
                            end
                        end
                    end
                end
            end
        end
    end
    if stoppedAt and selected==nil then frozenToken,frozenMods,frozenSeconds=token,mods,seconds end
    return mods,seconds,bus.incomplete(token)
end
local function summarize(services)
    local total = {listeners=0,timers=0,duplicate=false,intervals={}}
    for name,r in pairs(services) do
        for key,value in pairs(r) do
            local interval = key:match("^timer:(%d+)$")
            if interval then
                total.timers = total.timers+value
                total.intervals[interval]=true
                if name=="onPlayerReady" or name=="watchWorld" then total.listeners=total.listeners+value end
            elseif key:match("^listener:") then
                total.listeners=total.listeners+value
                total.intervals[key:match("^listener:(%d+)$")]=true
            elseif key:match("^observer:") then
                total.listeners=total.listeners+value
                if value>1 then total.duplicate=true end
            elseif key=="growth" or key:lower():find("peak",1,true) then total[key]=math.max(total[key] or 0,value)
            else total[key]=(total[key] or 0)+value end
        end
    end
    return setmetatable(total,{__index=function() return 0 end})
end

function report.ranked(mods)
    local ids,scores={},{}
    for id,services in pairs(mods) do
        local r=summarize(services)
        scores[id]={cost=r.ms+r.sampleMs+r.callbackMs,peak=r.elapsedPeak}
        ids[#ids+1]=id
    end
    table.sort(ids,function(a,b)
        local left,right=scores[a],scores[b]
        if left.cost~=right.cost then return left.cost>right.cost end
        if left.peak~=right.peak then return left.peak>right.peak end
        return a<b
    end)
    return ids,scores
end

function report.lines(services,seconds)
    local r=summarize(services)
    local calls=r.calls+r.samples
    local api=r.ms+r.sampleMs
    local intervals=sorted(r.intervals)
    table.sort(intervals,function(a,b) return tonumber(a)<tonumber(b) end)
    local lookups=r.hits+r.misses
    local lines={
        string.format("Mod API calls/s: %.1f    Total API operations/s: %.1f",r.entries/seconds,r.calls/seconds),
        string.format("Sampling ticks/s: %.1f    Longest timed operation: %.2f ms",r.samples/seconds,r.elapsedPeak),
        string.format("API + sampling: %.2f ms/s    Peak: %.2f ms    Average: %.2f ms",
            api/seconds,math.max(r.peak,r.samplePeak),calls>0 and api/calls or 0),
        string.format("Callbacks: %.1f/s    %.2f ms/s    Peak: %.2f ms    Average: %.2f ms",
            r.callbacks/seconds,r.callbackMs/seconds,r.callbackPeak,r.callbacks>0 and r.callbackMs/r.callbacks or 0),
        string.format("Active subscriptions: %d    Sampling timers: %d",r.listeners,r.timers),
        "Sampling intervals (ms): "..(#intervals>0 and table.concat(intervals,", ") or "none"),
        string.format("Errors/min: %.1f (%d)    Pending writes: %d    Sync writes: %d",
            r.errors*60/seconds,r.errors,r.pending,r.writes),
        "Cache hits: "..(lookups>0 and string.format("%.1f%% (%d/%d)",100*r.hits/lookups,r.hits,lookups) or "no measured lookups")
    }
    local inv=services["inventory.summary"]
    if inv and (inv.entries or 0)/seconds>=20 then lines[#lines+1]="Advisory: Frequent inventory reads. Check their time cost." end
    if r.callbackPeak>=8 then lines[#lines+1]="Advisory: Long-running gameplay callback (8 ms or more)." end
    if r.errors>=3 and r.errors*60/seconds>=5 then lines[#lines+1]="Advisory: Repeated API failures. Check UE4SS.log." end
    if r.writes>=5 and r.writes/seconds>=1 then lines[#lines+1]="Advisory: Frequent synchronous writes may cause stutters." end
    if r.duplicate then lines[#lines+1]="Advisory: Multiple gameplay observers request the same sample." end
    if r.growth>=5 then lines[#lines+1]="Advisory: Subscription count is growing. Check observer cleanup." end
    return lines
end

function report.export(folder)
    local mods,seconds,incomplete=report.snapshot()
    if not next(mods) and not incomplete then return nil,"No samples to export yet" end
    local lines={"Trollheim API "..require("TrollheimAPI.version").." | mod performance diagnostics",os.date("Captured %Y-%m-%d %H:%M:%S"),
        string.format("Capture length: %.1f seconds. Rates are capture averages.",seconds),
        "Measured API work only. Times exclude nested measured work. Shared sampler costs appear under their owning Lua state."}
    if incomplete then table.insert(lines,2,report.incompleteWarning) end
    for _,id in ipairs(report.ranked(mods)) do
        lines[#lines+1]=""; lines[#lines+1]=id
        for _,line in ipairs(report.lines(mods[id],seconds)) do lines[#lines+1]=line end
        for _,name in ipairs(sorted(mods[id])) do
            lines[#lines+1]="  "..name
            for _,line in ipairs(report.lines({[name]=mods[id][name]},seconds)) do lines[#lines+1]="    "..line end
        end
    end
    local base="Trollheim-diagnostics-"..os.date("%Y%m%d-%H%M%S")
    local name=base..".txt"
    local index=1
    while true do
        local existing=io.open(folder.."/"..name,"rb")
        if not existing then break end
        existing:close()
        index=index+1
        name=base.."-"..index..".txt"
    end
    local path=folder.."/"..name
    local temp=path..".tmp"
    local f=io.open(temp,"wb")
    if not f then return nil,"Could not create the report in TrollheimModSettings" end
    local ok=f:write(table.concat(lines,"\r\n"),"\r\n")
    local closed=f:close()
    if not ok or not closed or not os.rename(temp,path) then
        os.remove(temp)
        return nil,"Could not finish writing the report"
    end
    return name
end
return report
