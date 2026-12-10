local function versionParts(value)
    if type(value) ~= "string" then return end
    local major, minor, patch = value:match("^(%d+)%.(%d+)%.(%d+)$")
    if not major then return end
    local parts = {major, minor, patch}
    for _, part in ipairs(parts) do
        if #part > 1 and part:sub(1, 1) == "0" then return end
    end
    return parts
end

local function before(actual, minimum)
    for i = 1, 3 do
        local a, b = actual[i], minimum[i]
        if #a ~= #b then return #a < #b end
        if a ~= b then return a < b end
    end
    return false
end

---@class TrollheimFieldRequirement
---@field name? string Reflected field name.
---@field type? string Engine-exported C++ type, including container arguments.
---@field flags? integer Required Unreal property flag bits.
---@field withoutFlags? integer Forbidden Unreal property flag bits.
---@field arrayDim? integer Fixed array dimension, normally 1.

---@class TrollheimPropertyRequirement: TrollheimFieldRequirement
---@field path string

---@class TrollheimFunctionRequirement
---@field path string
---@field flags? integer Required Unreal function flag bits.
---@field withoutFlags? integer Forbidden Unreal function flag bits.
---@field parameters? TrollheimFieldRequirement[] Ordered non-return parameters.
---@field returns? TrollheimFieldRequirement|'void'

local source = debug.getinfo(1, "S").source:gsub("\\", "/")
local describe
local function metadata(functionMember, object)
    if not describe then
        local root = assert(source:match("^@(.*/)[^/]+/TrollheimAPI/requirements%.lua$"))
        describe = assert(package.loadlib(root .. "TrollheimRuntime/Scripts/ReflectedTypes.dll", "Describe"))
    end
    local data, reason = describe(functionMember, object:GetAddress())
    return assert(data, reason)
end

local function listSize(items)
    assert(type(items) == "table", "Expected an ordered list")
    local count, highest = 0, 0
    for key in pairs(items) do
        assert(math.type(key) == "integer" and key > 0, "Expected positive integer indices")
        count, highest = count + 1, math.max(highest, key)
    end
    assert(count == highest, "List must use consecutive indices")
    return count
end

local function checkKeys(spec, keys, label)
    for key in pairs(spec) do
        assert(keys[key], label .. ": unknown requirement " .. tostring(key))
    end
end
local function flags(spec, actual, label)
    for _, key in ipairs({"flags", "withoutFlags"}) do
        local mask = spec[key]
        if mask ~= nil then
            assert(math.type(mask) == "integer", label .. ": expected integer " .. key)
            local expected = key == "flags" and mask or 0
            assert((actual.flags & mask) == expected,
                ("%s: %s mask 0x%x does not match actual flags 0x%x"):format(label,key,mask,actual.flags))
        end
    end
end
local fieldKeys = {type=true,name=true,flags=true,withoutFlags=true,arrayDim=true}
local propertyKeys = {path=true,type=true,name=true,flags=true,withoutFlags=true,arrayDim=true}
local function compareField(spec, actual, label, keys)
    assert(type(spec) == "table", label .. ": expected a field descriptor")
    checkKeys(spec, keys, label)
    for _, key in ipairs({"type","name","arrayDim"}) do
        if spec[key] ~= nil then
            assert(spec[key] == actual[key], ("%s: expected %s %s, found %s")
                :format(label,key,tostring(spec[key]),tostring(actual[key])))
        end
    end
    flags(spec, actual, label)
end

local function compareFunction(spec, data, path)
    checkKeys(spec, {path=true,flags=true,withoutFlags=true,parameters=true,returns=true}, path)
    flags(spec, data, path)
    if spec.parameters ~= nil then
        local n = listSize(spec.parameters)
        assert(n == #data, ("%s: expected %d parameters, found %d"):format(path,n,#data))
        for i, parameter in ipairs(spec.parameters) do
            compareField(parameter, data[i], path .. " parameter " .. i, fieldKeys)
        end
    end
    if spec.returns == "void" then
        assert(not data.returns, path .. ": expected void return")
    elseif spec.returns ~= nil then
        assert(data.returns, path .. ": expected a return value, found void")
        compareField(spec.returns, data.returns, path .. " return", fieldKeys)
    end
end

local function members(api, list, isFunction)
    if list == nil then return end
    if listSize(list) == 0 then return end
    assert(IsInGameThread(), "Check reflected requirements on the game thread")
    for _, spec in ipairs(list) do
        local path = type(spec) == "table" and spec.path or spec
        assert(type(path) == "string", "Expected a reflected Owner:Member path")
        local owner, name = path:match("^(/[^:]+):([%w_]+)$")
        assert(owner, "Expected a full Owner:Member path")
        if isFunction then
            local fn = api.resolve(path)
            assert(api.isA(fn, "/Script/CoreUObject.Function"), "Required reflected function unavailable: " .. path)
            if type(spec) == "table" then compareFunction(spec, metadata(true,fn), path) end
        else
            local struct = api.resolve(owner)
            local property = api.isA(struct, "/Script/CoreUObject.Struct") and struct:Reflection():GetProperty(name)
            assert(property and property:IsValid(), "Required reflected property unavailable: " .. path)
            if type(spec) == "table" then compareField(spec, metadata(false,property), path, propertyKeys) end
        end
    end
end

return function(api)
    local function check(minimum, functions, properties)
        local want = assert(versionParts(minimum), "Expected a minimum API version in major.minor.patch form")
        if before(assert(versionParts(api.version)), want) then
            return nil, "Requires Trollheim API " .. minimum .. " or newer; installed " .. api.version
        end
        members(api, functions, true)
        members(api, properties, false)
        return true
    end

    ---@param minimum string Minimum API version in major.minor.patch form.
    ---@param functions? (string|TrollheimFunctionRequirement)[] Full function paths or signature checks.
    ---@param properties? (string|TrollheimPropertyRequirement)[] Full property paths or type checks.
    ---@return boolean? compatible
    ---@return string? reason
    return function(minimum, functions, properties)
        local ok, result, reason = pcall(check, minimum, functions, properties)
        if not ok then return nil, tostring(result) end
        return result, reason
    end
end
