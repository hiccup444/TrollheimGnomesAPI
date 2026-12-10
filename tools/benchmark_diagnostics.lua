local diag=require("TrollheimAPI.diagnostics")
local report=require("TrollheimAPI.diagnostics_report")
ExecuteInGameThreadWithDelay(3000,function()
    local function noop(x) return x end
    local wrapped=diag.wrap("probe",noop,"call")
    local owner=assert(diag.owner())
    assert(not report.recording(),"Stop the current capture before benchmarking")
    local function measure(fn,n)
        local runs={}
        for r=1,5 do
            local start=os.clock()
            for i=1,n do fn(i) end
            runs[r]=(os.clock()-start)*1e9/n
        end
        table.sort(runs)
        return runs[3]
    end
    local direct=measure(noop,1000000)
    local idle=measure(wrapped,100000)
    report.toggle()
    local active=measure(wrapped,10000)
    local inner=diag.wrap("inner",function()
        diag.count("reflection","hits")
    end,"call")
    local outer=diag.wrap("outer",inner,"callback")
    local nested=measure(outer,10000)
    report.stop()
    wrapped(1)
    local mods=report.snapshot()
    print(string.format("[BenchResult] nested callback, API call and cache hit: %.1f ns/iteration\n",nested))
    print(string.format("[BenchResult] direct %.1f inactive %.1f recording %.1f ns/call, immediate calls %d\n",direct,idle,active,mods[owner].probe.calls))
end)

