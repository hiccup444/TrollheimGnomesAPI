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
    local applied, revision = {}, nil
    local timer
    local function stop()
        if timer then CancelDelayedAction(timer); timer = nil end
    end
    timer = LoopInGameThreadWithDelay(100, function()
        local current = settings.revision(id)
        if revision == current then return end
        revision = current
        for _, key in ipairs(keys) do
            local value = handle:get(key)
            if value ~= applied[key] then
                local ok, reason = apply(key, value)
                if ok == false then stop(); return end
                if ok then applied[key] = value
                else print("[" .. id .. "] Could not apply " .. key .. ": " .. tostring(reason) .. "\n") end
            end
        end
    end)
    return stop
end

return native
