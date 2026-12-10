local diag = require("TrollheimAPI.diagnostics")
-- Each Lua VM shares one restore-barrier check across its listeners.
local scheduleTimer,cancelTimer = diag.timers("worldData.ready",true)
return function(snapshot, storeFor)
    local listeners, timer, lease, lastError = {}, nil, nil, nil
    local function log(id, reason)
        print("[TrollheimAPI] World data " .. id .. ": " .. tostring(reason) .. "\n")
    end
    local function cleanup(sub, fn)
        if not fn then return end
        local ok, reason = pcall(fn)
        if not ok then log(sub.id, reason) end
    end
    local function leave(sub)
        local fn = sub.cleanup
        sub.context, sub.cleanup = nil, nil
        cleanup(sub, fn)
    end
    local function stop(sub)
        if not listeners[sub] then return end
        if sub.release then sub.release() end
        listeners[sub] = nil
        sub.enter, sub.active = nil, nil
        if not next(listeners) and timer then
            local old = timer
            timer, lease, lastError = nil, nil, nil
            local ok, message = pcall(cancelTimer, old)
            if not ok then log(sub.id, message) end
        end
        leave(sub)
    end
    local function enter(sub, state)
        sub.context = state
        local ok, result = pcall(sub.enter, storeFor(sub.id, state))
        if not ok then log(sub.id, result); return end
        if result ~= nil and type(result) ~= "function" then
            log(sub.id, "World setup must return a cleanup function or nil")
        elseif listeners[sub] and sub.context == state then sub.cleanup = diag.wrap("worldData.ready",result,"callback",sub.id)
        else cleanup(sub, result) end
    end
    local function tick()
        local batch = {}
        for sub in pairs(listeners) do batch[#batch+1] = sub end
        local ok, state = pcall(snapshot)
        if not ok then
            local reason = tostring(state)
            if reason ~= lastError then log("readiness", reason) end
            lastError, state = reason, nil
        else lastError = nil end
        for _, sub in ipairs(batch) do
            if listeners[sub] and sub.active then
                local called, active, reason = pcall(sub.active)
                if not called or active == nil then log(sub.id, called and reason or active) end
                if not called or not active then stop(sub) end
            end
            if listeners[sub] and sub.context and sub.context ~= state then leave(sub) end
        end
        if state then
            for _, sub in ipairs(batch) do
                if listeners[sub] and sub.context ~= state then enter(sub, state) end
            end
        end
    end
    return function(id, fn, active)
        local sub = {id=id, enter=fn, active=active}
        if not timer then
            local generation = {}
            lease = generation
            timer = assert(scheduleTimer(500, function()
                if lease == generation then tick() end
            end), "Could not schedule world readiness")
        end
        sub.enter = diag.wrap("worldData.ready",fn,"callback",id)
        sub.release = diag.lease("worldData.ready","listener:500",id)
        listeners[sub] = true
        return function() stop(sub) end
    end
end
