local Settings = {}
local registered, commands = {}, {}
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
    assert(rule.labels == nil or rule.kind == "choice", "only choice settings accept option labels")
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
        local seen, count = {}, 0
        for index, option in ipairs(rule.options) do
            assert(id(option), "use single-word choice IDs")
            assert(not seen[option], "duplicate choice ID: " .. option)
            seen[option] = true
            count = index
        end
        for index in pairs(rule.options) do
            assert(math.type(index) == "integer" and index >= 1 and index <= count, "choice options must be an ordered list")
        end
        if rule.labels ~= nil then
            assert(type(rule.labels) == "table", "expected choice labels keyed by option ID")
            for option, label in pairs(rule.labels) do
                assert(seen[option], "unknown choice label ID: " .. tostring(option))
                assert(type(label) == "string" and utf8.len(label) and label:find("%S")
                    and not label:find("%c") and not label:find("\194[\128-\159]")
                    and not label:find("\226\128[\168\169]"), "expected a nonempty, single-line UTF-8 choice label")
            end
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
local catalogRevisionKey = "TrollheimAPI/registry/revision"
local function prefix(modId)
    assert(id(modId), "invalid mod ID")
    return "TrollheimAPI/schema/" .. modId .. "/"
end

function Settings.list()
    local result = {}
    for modId in (ModRef:GetSharedVariable(catalogKey) or ""):gmatch("%S+") do
        local base = prefix(modId)
        result[#result + 1] = {id=modId, label=ModRef:GetSharedVariable(base .. "title") or modId,
                                generation=ModRef:GetSharedVariable(base .. "owner")}
    end
    return result
end

function Settings.catalogRevision()
    return ModRef:GetSharedVariable(catalogRevisionKey) or 0
end

local function publishCatalog(modId, include)
    local ids = {}
    for existing in (ModRef:GetSharedVariable(catalogKey) or ""):gmatch("%S+") do
        if existing ~= modId then ids[#ids + 1] = existing end
    end
    if include then ids[#ids + 1] = modId end
    table.sort(ids)
    ModRef:SetSharedVariable(catalogKey, table.concat(ids, " "))
    ModRef:SetSharedVariable(catalogRevisionKey, Settings.catalogRevision() + 1)
end

local function removeKey(modId, base, key)
    ModRef:SetSharedVariable(sharedKey(modId, key), nil)
    local entry = base .. key .. "/"
    for _, field in ipairs({"label","kind","default","allowed","suffix","min","max","step","options","labels"}) do
        ModRef:SetSharedVariable(entry .. field, nil)
    end
end

---@class TrollheimSettingRule
---@field kind 'boolean'|'integer'|'float'|'choice'
---@field default boolean|number|string
---@field label? string
---@field order? integer
---@field suffix? string
---@field min? number
---@field max? number
---@field step? number
---@field options? string[] Ordered choice IDs.
---@field labels? table<string,string> Optional display label for each choice ID.

---@class TrollheimSettingRow : TrollheimSettingRule
---@field key string
---@field allowed string Console values or numeric range.

---@param modId string
---@return TrollheimSettingRow[]?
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
            row.options, row.labels = {}, {}
            for option in field("options"):gmatch("%S+") do row.options[#row.options + 1] = option end
            for option, label in (field("labels") or ""):gmatch("([^=\n]+)=([^\n]+)") do
                row.labels[option] = label
            end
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

---@param modId string
---@param schema table<string,TrollheimSettingRule>
---@param options? {file?:string, label?:string}
function Settings.register(modId, schema, options)
    assert(id(modId) and type(schema) == "table" and next(schema), "expected a mod ID and settings")
    local base = prefix(modId)
    assert(not registered[modId] or registered[modId] ~= ModRef:GetSharedVariable(base .. "owner"),
        "settings already registered for " .. modId)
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
    if commands[modId] == nil then
        RegisterConsoleCommandHandler("tg." .. modId, function(...)
            local run = commands[modId]
            return run and run(...) or false
        end)
        commands[modId] = false
    end
    -- UE4SS retains shared variables across Lua reloads. Keys removed by the
    -- owner disappear from the live page; the on-disk INI remains theirs.
    for old in (ModRef:GetSharedVariable(base .. "keys") or ""):gmatch("%S+") do
        if not schema[old] then removeKey(modId, base, old) end
    end
    for _, key in ipairs(keys) do
        local entry, rule = base .. key .. "/", schema[key]
        local function field(k, v) ModRef:SetSharedVariable(entry .. k, v) end
        field("label", rule.label or key)
        field("kind", rule.kind)
        field("default", rule.default)
        field("allowed", ruleText(rule))
        field("suffix", rule.suffix or "")
        local labels
        if rule.kind == "integer" or rule.kind == "float" then
            field("min", rule.min)
            field("max", rule.max)
            field("step", rule.step or 1)
        elseif rule.kind == "choice" then
            field("options", table.concat(rule.options, " "))
            if rule.labels then
                local lines = {}
                for _, option in ipairs(rule.options) do
                    if rule.labels[option] then lines[#lines + 1] = option .. "=" .. rule.labels[option] end
                end
                if #lines > 0 then labels = table.concat(lines, "\n") end
            end
        end
        field("labels", labels)
        local value = convert(rule, values[key])
        if value == nil then value = convert(rule, rule.default) end
        ModRef:SetSharedVariable(sharedKey(modId, key), value)
    end
    ModRef:SetSharedVariable(base .. "keys", table.concat(keys, " "))
    ModRef:SetSharedVariable(base .. "title", title)
    ModRef:SetSharedVariable(base .. "file", file)
    local generation = Settings.catalogRevision() + 1
    ModRef:SetSharedVariable(base .. "owner", generation)
    ModRef:SetSharedVariable(base .. "revision", Settings.revision(modId) + 1)
    publishCatalog(modId, true)
    registered[modId] = generation
    local function ownsPage()
        return registered[modId] == generation and ModRef:GetSharedVariable(base .. "owner") == generation
    end
    local settings = {}
    function settings:isRegistered() return ownsPage() end
    function settings:get(key)
        assert(schema[key], "unknown setting")
        if ownsPage() then return Settings.read(modId, key) end
    end
    function settings:set(key, raw)
        if not schema[key] or raw == nil then return false, "Invalid setting or value" end
        return self:setMany({[key] = raw})
    end
    function settings:setMany(changes)
        if not ownsPage() then return false, "Settings page is no longer registered" end
        return Settings.write(modId, changes)
    end
    function settings:unregister()
        if not ownsPage() then return end
        for _, key in ipairs(keys) do removeKey(modId, base, key) end
        for _, key in ipairs({"owner","keys","title","file"}) do ModRef:SetSharedVariable(base .. key, nil) end
        registered[modId], commands[modId] = nil, false
        ModRef:SetSharedVariable(base .. "revision", Settings.revision(modId) + 1)
        publishCatalog(modId, false)
    end
    commands[modId] = function(_, args, output)
        if not ownsPage() then return false end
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
    end
    return settings
end

return Settings
