local diag = require("TrollheimAPI.diagnostics")
local settings = require("TrollheimAPI.settings")
local source = debug.getinfo(1, "S").source:gsub("\\", "/")
local mods = assert(source:match("^@(.*/)[^/]+/TrollheimAPI/native%.lua$"))
local native = {}
local pages = {}

-- Native callers use the same owning handle as the menu service. An old
-- menu state or a replaced page cannot edit the current owner's settings.
local function access(id, generation, op, arg)
    local page = pages[id:lower()]
    if not page or page.generation ~= generation or not page.handle:isRegistered() then
        return nil, "Native settings page is not registered"
    end
    if op == "get" then
        if not page.schema[arg] then return nil, "Unknown setting: " .. tostring(arg) end
        return page.handle:get(arg)
    end
    if op ~= "set" or type(arg) ~= "table" then return nil, "Invalid native settings operation" end
    for key, value in pairs(arg) do
        local rule = page.schema[key]
        if not rule then return nil, "Unknown setting: " .. tostring(key) end
        local actual = math.type(value) or type(value)
        local expected = rule.kind == "choice" and "string" or rule.kind
        if actual ~= expected then return nil, "Expected " .. expected .. " for " .. key end
    end
    local ok, reason = page.handle:setMany(arg)
    if ok then return true end
    return nil, reason
end

function native.access(id,generation,op,arg)
    return diag.call(id,"settings.nativeAccess","call",access,id,generation,op,arg)
end

function native.register(id, generation)
    assert(type(id) == "string" and #id <= 64 and id:match("^[A-Za-z][A-Za-z0-9_%-]*$"), "invalid native mod ID")
    assert(math.type(generation) == "integer" and generation > 0, "invalid native settings generation")
    local identity = id:lower()
    local path = mods .. id .. "/dlls/main.dll"
    local describe = assert(package.loadlib(path, "TrollheimDescribeV1"))
    local apply = assert(package.loadlib(path, "TrollheimApplyV1"))
    local alive = assert(package.loadlib(path, "TrollheimSettingsAliveV1"))
    local title, file, count = describe(0, generation)
    assert(title, file)
    local keys, schema = {}, {}
    for i = 1, count do
        local key, label, suffix, kind, default, low, high, step = describe(i, generation)
        assert(key, label)
        assert(not schema[key], "duplicate native setting " .. key)
        local row = {label=label, suffix=suffix, kind=kind, default=default, order=i}
        if kind == "choice" then
            row.options = {}
            for item in low:gmatch("%S+") do row.options[#row.options+1] = item end
            row.labels = high
        elseif kind == "integer" or kind == "float" then
            row.min, row.max, row.step = low, high, step
        end
        keys[i], schema[key] = key, row
    end
    local prior = pages[identity]
    local page = {schema=schema, generation=generation}
    local handle
    local applied, failures = {}, {}
    local revision, nextRetry, timer
    local active, tick = true, 0
    local startTimer,cancelTimer = diag.timers("settings.native")
    local function stop()
        if not active then return end
        active = false
        if pages[identity] == page then pages[identity] = nil end
        if timer then
            local old = timer
            timer = nil
            local ok, message = pcall(cancelTimer, old)
            if not ok then print("[" .. id .. "] Could not cancel settings updates: " .. tostring(message) .. "\n") end
        end
        if handle then handle:unregister() end
    end
    local function poll()
        if not active or not handle then return end
        tick = tick + 1
        if tick % 10 == 0 then
            local called, running, message = pcall(alive, generation)
            if not called or running == nil then
                print("[" .. id .. "] Could not check settings registration: " .. tostring(called and message or running) .. "\n")
            end
            if not called or not running then stop(); return end
        end
        local current = settings.revision(id)
        if revision == current and (not nextRetry or tick < nextRetry) then return end
        if not handle:isRegistered() then stop(); return end
        revision = current
        nextRetry = nil
        for _, key in ipairs(keys) do
            local value = handle:get(key)
            local failure = failures[key]
            if failure and value ~= failure.value then
                failure, failures[key] = nil, nil
            end
            if value ~= applied[key] and (not failure or failure.retryAt and tick >= failure.retryAt) then
                local called, ok, reason = pcall(diag.call,id,"settings.apply","callback",apply,key,value,generation)
                if called and ok == false then stop(); return end
                if called and ok then
                    applied[key], failures[key], failure = value, nil, nil
                else
                    applied[key] = nil
                    local attempts = failure and failure.attempts + 1 or 1
                    -- The timer runs every 100 ms. Give transient failures three
                    -- retries, then wait for a new value for this setting.
                    failure = {value=value, attempts=attempts}
                    failures[key] = failure
                    if attempts < 4 then failure.retryAt = tick + 2 ^ attempts end
                    if attempts == 1 or not failure.retryAt then
                        local action = failure.retryAt and "will retry" or "waiting for a new value"
                        print("[" .. id .. "] Could not apply " .. key .. " (" .. action .. "): "
                            .. tostring(called and reason or ok) .. "\n")
                    end
                end
            end
            if failure and failure.retryAt then
                nextRetry = math.min(nextRetry or failure.retryAt, failure.retryAt)
            end
        end
    end
    page.stop = stop
    local scheduled, result = pcall(diag.call,id,"settings.attach","call",startTimer,100,poll)
    if not scheduled or not result then stop(); error(result or "Could not schedule native settings", 0) end
    timer = result
    local options = {label=title, file=file}
    local ok
    if prior and prior.handle:isRegistered() then
        ok, handle = pcall(prior.handle._replace, prior.handle, schema, options)
    else
        ok, handle = pcall(settings.register, id, schema, options)
    end
    if not ok then
        local reason = handle
        handle = nil
        stop()
        error(reason, 0)
    end
    page.handle, pages[identity] = handle, page
    if prior then prior.stop() end
    return stop
end

return native
