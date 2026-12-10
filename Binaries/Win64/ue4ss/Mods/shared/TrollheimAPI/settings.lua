local Settings = {}
local registered = {}
local source = debug.getinfo(1, "S").source:gsub("\\", "/")
local mods = assert(source:match("^@(.*/)[^/]+/TrollheimAPI/settings%.lua$"), "Cannot locate UE4SS Mods folder")
local function id(value)
    return type(value) == "string" and value:match("^[A-Za-z][A-Za-z0-9_%-]*$")
end

local function finite(n)
    return type(n) == "number" and n > -math.huge and n < math.huge
end

local function convert(rule, raw)
    if rule.kind == "boolean" then
        if raw == true or raw == "true" then return true end
        if raw == false or raw == "false" then return false end
    elseif rule.kind == "integer" then
        local n = math.tointeger(tonumber(raw))
        if n and n >= rule.min and n <= rule.max then return n end
    elseif rule.kind == "float" then
        local n = tonumber(raw)
        if finite(n) and n >= rule.min and n <= rule.max then return n + 0.0 end
    elseif rule.kind == "choice" then
        for _, option in ipairs(rule.options) do
            if option == raw then return option end
        end
    end
    return nil
end

local function ruleText(rule)
    if rule.kind == "boolean" then return "true | false" end
    if rule.kind == "integer" then return string.format("%d..%d", rule.min, rule.max) end
    if rule.kind == "float" then return string.format("%.15g..%.15g", rule.min, rule.max) end
    return table.concat(rule.options, " | ")
end

local function validate(rule)
    assert(type(rule) == "table", "expected a setting definition")
    if rule.kind == "integer" then
        assert(math.type(rule.min) == "integer" and math.type(rule.max) == "integer" and rule.min <= rule.max,
            "integer settings need a minimum and maximum")
        assert(rule.step == nil or math.type(rule.step) == "integer" and rule.step > 0, "expected a positive step")
    elseif rule.kind == "float" then
        assert(finite(rule.min) and finite(rule.max) and rule.min <= rule.max,
            "float settings need finite ordered bounds")
        assert(finite(rule.step) and rule.step > 0, "float settings need a positive finite step")
        assert(finite((rule.max * 1.0 - rule.min) / rule.step), "float interval exceeds numeric range")
    elseif rule.kind == "choice" then
        assert(type(rule.options) == "table" and #rule.options > 0, "choice settings need options")
        local seen = {}
        for _, option in ipairs(rule.options) do
            assert(id(option), "use single-word choice IDs")
            assert(not seen[option], "duplicate choice ID: " .. option)
            seen[option] = true
        end
    else
        assert(rule.kind == "boolean", "unknown setting kind")
    end
    assert(convert(rule, rule.default) ~= nil and type(convert(rule, rule.default)) == type(rule.default),
        "invalid setting default")
end

local function readSaved(path)
    local f, err, code = io.open(path, "r")
    if not f and code == 2 then f, err, code = io.open(path .. ".bak", "r") end
    if not f and code ~= 2 then error(err) end
    local data = {}
    if f then
        for line in f:lines() do
            local key, value = line:match("^([%w_%-]+)=(.*)$")
            if key then data[key] = value end
        end
        f:close()
    end
    return data
end

local function save(path, values)
    local temp, backup = path .. ".tmp", path .. ".bak"
    local f, err = io.open(temp, "w")
    if not f then return false, err end
    local keys = {}
    for k in pairs(values) do keys[#keys + 1] = k end
    table.sort(keys)
    for _, key in ipairs(keys) do
        local value = values[key]
        local encoded = tostring(value)
        if math.type(value) == "float" and tonumber(encoded) ~= value then
            encoded = string.format("%.17g", value)
        end
        local ok, reason = f:write(key, "=", encoded, "\n")
        if not ok then f:close(); os.remove(temp); return false, reason end
    end
    local ok, reason = f:close()
    if not ok then os.remove(temp); return false, reason end
    local original, readError, code = io.open(path, "r")
    if not original and code ~= 2 then os.remove(temp); return false, readError end
    if original then
        original:close()
        os.remove(backup)
        ok, reason = os.rename(path, backup)
        if not ok then os.remove(temp); return false, reason end
    end
    ok, reason = os.rename(temp, path)
    if not ok then
        if original then os.rename(backup, path) end
        os.remove(temp)
        return false, reason
    end
    return true
end

local function sharedKey(modId, key)
    assert(id(modId) and id(key), "invalid mod or setting ID")
    return "TrollheimAPI/settings/" .. modId .. "/" .. key
end

function Settings.read(modId, key)
    return ModRef:GetSharedVariable(sharedKey(modId, key))
end

local catalogKey = "TrollheimAPI/registry/ids"
local function prefix(modId)
    assert(id(modId), "invalid mod ID")
    return "TrollheimAPI/schema/" .. modId .. "/"
end

function Settings.list()
    local result = {}
    for modId in (ModRef:GetSharedVariable(catalogKey) or ""):gmatch("%S+") do
        result[#result + 1] = {id = modId, label = ModRef:GetSharedVariable(prefix(modId) .. "title") or modId}
    end
    return result
end

function Settings.describe(modId)
    local base = prefix(modId)
    local keys = ModRef:GetSharedVariable(base .. "keys")
    if not keys then return nil end
    local result = {}
    for key in keys:gmatch("%S+") do
        local entry = base .. key .. "/"
        local function field(k) return ModRef:GetSharedVariable(entry .. k) end
        local row = {key = key, label = field("label"), kind = field("kind"), default = field("default"),
                     allowed = field("allowed"), suffix = field("suffix") or ""}
        if row.kind == "integer" or row.kind == "float" then
            row.min, row.max, row.step = field("min"), field("max"), field("step")
        elseif row.kind == "choice" then
            row.options = {}
            for option in field("options"):gmatch("%S+") do row.options[#row.options + 1] = option end
        end
        result[#result + 1] = row
    end
    return result
end

function Settings.revision(modId)
    return ModRef:GetSharedVariable(prefix(modId) .. "revision") or 0
end

-- Call on the game thread so console, menu and mod edits serialize across Lua states.
function Settings.write(modId, changes)
    local rules = Settings.describe(modId)
    if not rules or type(changes) ~= "table" then return false, "Unknown mod or invalid changes" end
    local data, pending = {}, {}
    for key in pairs(changes) do pending[key] = true end
    local changed = false
    for _, rule in ipairs(rules) do
        local key = rule.key
        data[key] = Settings.read(modId, key)
        if pending[key] then
            local value = convert(rule, changes[key])
            if value == nil then return false, "Expected " .. rule.allowed end
            changed = changed or value ~= data[key]
            data[key], pending[key] = value, nil
        end
    end
    if next(pending) then return false, "Unknown setting: " .. tostring(next(pending)) end
    if not changed then return true end
    local path = mods .. modId .. "/" .. ModRef:GetSharedVariable(prefix(modId) .. "file")
    local readable, saved = pcall(readSaved, path)
    if not readable then return false, saved end
    for key, value in pairs(data) do saved[key] = value end
    local ok, err = save(path, saved)
    if not ok then return false, err end
    for key in pairs(changes) do ModRef:SetSharedVariable(sharedKey(modId, key), data[key]) end
    ModRef:SetSharedVariable(prefix(modId) .. "revision", Settings.revision(modId) + 1)
    return true
end

function Settings.register(modId, schema, options)
    assert(id(modId) and type(schema) == "table" and next(schema), "expected a mod ID and settings")
    assert(not registered[modId], "settings already registered for " .. modId)
    options = options or {}
    local file, title = options.file or "TrollheimSettings.ini", options.label or modId
    assert(type(file) == "string" and file:match("^[%w_%-]+%.ini$"), "expected an ini filename")
    assert(type(title) == "string", "expected a mod label")
    local keys = {}
    for key, rule in pairs(schema) do
        assert(id(key), "invalid setting key")
        validate(rule)
        assert(rule.label == nil or type(rule.label) == "string", "expected a setting label")
        assert(rule.order == nil or math.type(rule.order) == "integer", "expected integer order")
        assert(rule.suffix == nil or type(rule.suffix) == "string", "expected a text suffix")
        keys[#keys + 1] = key
    end
    table.sort(keys, function(a, b)
        local x, y = schema[a].order or math.huge, schema[b].order or math.huge
        if x == y then return a < b end
        return x < y
    end)
    local values = readSaved(mods .. modId .. "/" .. file)
    local base = prefix(modId)
    for _, key in ipairs(keys) do
        local entry, rule = base .. key .. "/", schema[key]
        local function field(k, v) ModRef:SetSharedVariable(entry .. k, v) end
        field("label", rule.label or key)
        field("kind", rule.kind)
        field("default", rule.default)
        field("allowed", ruleText(rule))
        field("suffix", rule.suffix or "")
        if rule.kind == "integer" or rule.kind == "float" then
            field("min", rule.min)
            field("max", rule.max)
            field("step", rule.step or 1)
        elseif rule.kind == "choice" then
            field("options", table.concat(rule.options, " "))
        end
        local value = convert(rule, values[key])
        if value == nil then value = convert(rule, rule.default) end
        ModRef:SetSharedVariable(sharedKey(modId, key), value)
    end
    ModRef:SetSharedVariable(base .. "keys", table.concat(keys, " "))
    ModRef:SetSharedVariable(base .. "title", title)
    ModRef:SetSharedVariable(base .. "file", file)
    local ids = {}
    for _, mod in ipairs(Settings.list()) do
        if mod.id ~= modId then ids[#ids + 1] = mod.id end
    end
    ids[#ids + 1] = modId
    table.sort(ids)
    ModRef:SetSharedVariable(catalogKey, table.concat(ids, " "))
    local settings = {}
    function settings:get(key)
        assert(schema[key], "unknown setting")
        return Settings.read(modId, key)
    end
    function settings:set(key, raw)
        if not schema[key] or raw == nil then return false, "Invalid setting or value" end
        return Settings.write(modId, {[key] = raw})
    end
    function settings:setMany(changes) return Settings.write(modId, changes) end
    RegisterConsoleCommandHandler("tg." .. modId, function(_, args, output)
        local function report(key)
            output:Log(key .. " = " .. tostring(settings:get(key)))
        end
        if #args == 0 then
            for _, key in ipairs(keys) do
                output:Log(key .. " = " .. tostring(settings:get(key)) .. " (" .. ruleText(schema[key]) .. ")")
            end
        elseif #args == 1 and schema[args[1]] then
            report(args[1])
        elseif #args == 2 then
            local ok, reason = settings:set(args[1], args[2])
            if ok then report(args[1]) else output:Log(reason) end
        else
            output:Log("Usage: tg." .. modId .. " [key [value]]")
        end
        return true
    end)
    registered[modId] = true
    return settings
end

return Settings
