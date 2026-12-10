local diag = require("TrollheimAPI.diagnostics")
-- Each event shares one sampler per Lua state. A new listener starts at its
-- first complete sample. The sampler returns true, before, after on a change.
return function(name, interval, makeSampler, deliver)
    local service = "events."..name
    local scheduleTimer,cancelTimer = diag.timers(service,true)
    local subscribers, timer = {}, nil

    local function stop(sub)
        if sub.release then sub.release() end
        subscribers[sub] = nil
        sub.callback = nil
        if not next(subscribers) and timer then
            local old = timer
            timer = nil
            if old.id then cancelTimer(old.id) end
        end
    end

    local function tick(owner)
        if timer ~= owner then return end
        local ok, complete, before, after, context = pcall(owner.sample)
        if not ok then
            diag.count(service,"errors")
            local message = tostring(complete)
            if owner.error ~= message then
                owner.error = message
                print("[TrollheimAPI] Could not read " .. name .. ": " .. message .. "\n")
            end
            return
        end
        owner.error = nil
        if not complete then return end
        owner.samples = owner.samples + 1
        if before == nil then return end
        local receivers = {}
        for sub in pairs(subscribers) do
            if owner.samples > sub.baseline then receivers[#receivers+1] = sub end
        end
        for _, sub in ipairs(receivers) do
            if subscribers[sub] then
                local delivered, reason = pcall(deliver, sub.callback, before, after, context)
                if not delivered then
                    stop(sub)
                    print("[TrollheimAPI] " .. name .. " subscriber stopped: " .. tostring(reason) .. "\n")
                end
            end
        end
    end

    return function(callback)
        assert(type(callback) == "function", "expected a " .. name .. " callback")
        local sub = {release=diag.lease(service,"listener:"..interval),callback=diag.callback(service,callback), baseline=(timer and timer.samples or 0) + 1}
        subscribers[sub] = true
        if not timer then
            local owner = {sample=makeSampler(), samples=0}
            timer = owner
            local ok, id = pcall(scheduleTimer, interval, function() tick(owner) end)
            if not ok or not id then
                stop(sub)
                return nil, tostring(id or ("Could not schedule " .. name .. " listener"))
            end
            owner.id = id
        end
        return function() stop(sub) end
    end
end
