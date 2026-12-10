local decode, encode
local json = {null={}, limit=256 * 1024}
local arrays = setmetatable({}, {__mode="k"})

function json.array()
    local result = {}
    arrays[result] = true
    return result
end

-- Copy plain Lua data into the encoder's representation. Array lengths are kept
-- private so table.insert/remove continue to work normally on decoded arrays.
local function convert(value, decoding)
    local active, budget = {}, json.limit
    local function spend(n)
        budget = budget - n
        if budget < 0 then error("World data exceeds the 256 KiB limit", 0) end
    end
    local function checkString(s)
        spend(#s + 2)
        if not utf8.len(s) then error("World data contains invalid UTF-8", 0) end
    end
    local function visit(v, depth)
        if depth > 34 then error("World data exceeds the nesting limit", 0) end
        local kind = type(v)
        if kind == "string" then checkString(v); return v end
        spend(1)
        if rawequal(v, json.null) or kind == "boolean" then return v end
        if kind == "number" then
            if v ~= v or v == math.huge or v == -math.huge then error("World data requires finite numbers", 0) end
            return v
        end
        if kind ~= "table" or getmetatable(v) ~= nil then error("Expected plain JSON data", 0) end
        if active[v] then error("World data contains a cycle", 0) end
        active[v] = true
        local result, count, highest, strings = {}, 0, 0, 0
        local array = arrays[v] or (decoding and v[0] ~= nil)
        for key, child in next, v do
            if type(key) == "string" then
                checkString(key)
                strings = strings + 1
                result[key] = visit(child, depth + 1)
            elseif decoding and key == 0 then
                -- The parser supplies the array length at index zero.
            elseif math.type(key) == "integer" and key > 0 then
                count, highest = count + 1, math.max(highest, key)
                result[key] = visit(child, depth + 1)
            else error("Expected string object keys or consecutive array indices", 0) end
        end
        if count > 0 or array then
            if strings > 0 or highest ~= count then error("Expected a dense JSON array", 0) end
            if decoding then arrays[result] = true else result[0] = count end
        end
        active[v] = nil
        return result
    end
    return visit(value, 0)
end

function json.decode(text)
    if type(text) ~= "string" or #text > json.limit then error("Expected up to 256 KiB of JSON", 0) end
    decode = decode or require("TrollheimAPI.world_json_decoder")()
    return convert(decode(text, nil, json.null, true), true)
end

function json.encode(value)
    encode = encode or require("TrollheimAPI.world_json_encoder")()
    local text = encode(convert(value, false), json.null)
    if #text > json.limit then error("World data exceeds the 256 KiB limit", 0) end
    return text
end

function json.isObject(v)
    return type(v) == "table" and not rawequal(v, json.null) and not arrays[v]
end

return json
