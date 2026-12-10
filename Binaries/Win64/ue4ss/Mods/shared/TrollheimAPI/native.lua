local settings = require("TrollheimAPI.settings")
local source = debug.getinfo(1, "S").source:gsub("\\", "/")
local mods = assert(source:match("^@(.*/)[^/]+/TrollheimAPI/native%.lua$"))
local native = {}

function native.register(id)
    assert(type(id) == "string" and id:match("^[A-Za-z][A-Za-z0-9_%-]*$"), "invalid native mod ID")
    local path = mods .. id .. "/dlls/main.dll"
    local describe = assert(package.loadlib(path, "TrollheimDescribeV1"))
    local apply = assert(package.loadlib(path, "TrollheimApplyV1"))
    local title, file, count = describe(0)
    assert(title, file)
    local keys, schema = {}, {}
    for i = 1, count do
        local key, label, suffix, kind, default, low, high, step = describe(i)
        assert(key, label)
        assert(not schema[key], "duplicate native setting " .. key)
        local row = {label=label, suffix=suffix, kind=kind, default=default, order=i}
        if kind == "choice" then
            row.options = {}
            for item in low:gmatch("%S+") do row.options[#row.options+1] = item end
        elseif kind == "integer" or kind == "float" then
            row.min, row.max, row.step = low, high, step
        end
        keys[i], schema[key] = key, row
    end
    local handle = settings.register(id, schema, {label=title, file=file})
    local applied, failures = {}, {}
    local revision, nextRetry, timer
    local active, tick = true, 0
    local function stop()
        if not active then return end
        active = false
        if timer then CancelDelayedAction(timer); timer = nil end
        handle:unregister()
    end
    timer = LoopInGameThreadWithDelay(100, function()
        if not active then return end
        tick = tick + 1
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
                local called, ok, reason = pcall(apply, key, value)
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
    end)
    return stop
end

return native
