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

local function checkList(paths)
    if paths == nil then return end
    assert(type(paths) == "table", "Expected an array of reflected member paths")
    local count, highest = 0, 0
    for index, path in pairs(paths) do
        assert(math.type(index) == "integer" and index > 0 and type(path) == "string"
            and path:match("^/[^:]+:[%w_]+$"), "Expected a full Owner:Member path in a list")
        count, highest = count + 1, math.max(highest, index)
    end
    assert(count == highest, "Member paths must use consecutive indices")
end

local function hasProperty(api, path)
    local owner, name = path:match("^(.*):([^:]+)$")
    local struct = api.resolve(owner)
    if not api.isA(struct, "/Script/CoreUObject.Struct") then return false end
    local property = struct:Reflection():GetProperty(name)
    return property and property:IsValid()
end

return function(api)
    local function check(minimum, functions, properties)
        local want = assert(versionParts(minimum), "Expected a minimum API version in major.minor.patch form")
        if before(assert(versionParts(api.version)), want) then
            return nil, "Requires Trollheim API " .. minimum .. " or newer; installed " .. api.version
        end
        checkList(functions)
        checkList(properties)
        if (functions and next(functions)) or (properties and next(properties)) then
            assert(IsInGameThread(), "Check reflected requirements on the game thread")
        end
        for _, path in ipairs(functions or {}) do
            if not api.isA(api.resolve(path), "/Script/CoreUObject.Function") then
                return nil, "Required reflected function unavailable: " .. path
            end
        end
        for _, path in ipairs(properties or {}) do
            if not hasProperty(api, path) then return nil, "Required reflected property unavailable: " .. path end
        end
        return true
    end

    ---@param minimum string Minimum API version in major.minor.patch form.
    ---@param functions? string[] Full reflected function paths.
    ---@param properties? string[] Full reflected property paths.
    ---@return boolean? compatible
    ---@return string? reason
    return function(minimum, functions, properties)
        local ok, result, reason = pcall(check, minimum, functions, properties)
        if not ok then return nil, tostring(result) end
        return result, reason
    end
end
