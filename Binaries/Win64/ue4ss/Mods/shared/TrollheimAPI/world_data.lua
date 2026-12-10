local core = require("TrollheimAPI.core")
local api = core.api
local json = require("TrollheimAPI.world_json")
---@class TrollheimWorldStore
---@field read fun(self: TrollheimWorldStore, key: string): any?, string?
---@field readJson fun(self: TrollheimWorldStore, key: string): string?, string?
---@field write fun(self: TrollheimWorldStore, key: string, value: any): boolean?, string?
---@field writeJson fun(self: TrollheimWorldStore, key: string, text: string): boolean?, string?
---@field remove fun(self: TrollheimWorldStore, key: string): boolean?, string?
local worldData = {null=json.null, array=json.array}
local folder = debug.getinfo(1, "S").source:gsub("\\", "/"):match("^@(.*/)[^/]+/TrollheimAPI/world_data%.lua$")
local reader, writer, library, worlds

local function context()
    if not IsInGameThread() then error("World data requires the game thread", 0) end
    local world = api.world()
    if not core.live(worlds) then worlds = api.resolve("/Script/VallhundGame.Default__OL_WorldFunctionLibrary") end
    if not world or not worlds or not worlds:IsInMainLevel(world) or not core.live(world.GameState) then
        error("No active gameplay world", 0)
    end
    if not world.GameState:HasAuthority() then error("Only the host can access world data", 0) end
    local barrier = api.worldSubsystem(world, "/Script/OLSaveLoad.OL_RestoreBarrierSubsystem")
    if not barrier or not barrier:IsPersistentStateRestored() or not barrier:IsWorldReady() then
        error("World save restoration is not complete", 0)
    end
    return world, barrier
end
local function loadStorage()
    if reader and writer then return end
    local dll = assert(folder, "Cannot locate TrollheimRuntime") .. "TrollheimRuntime/Scripts/WorldData.dll"
    reader = assert(package.loadlib(dll, "ReadWorldDataV1"))
    writer = assert(package.loadlib(dll, "CommitWorldDataV1"))
end
local function validKey(key)
    return type(key) == "string" and #key > 0 and #key <= 128 and not key:find("%c") and utf8.len(key)
end
local function checkKey(key)
    if not validKey(key) then error("Expected a UTF-8 key of 1 to 128 bytes without control characters", 0) end
end
local function guarded(fn, ...)
    local ok, result = pcall(fn, ...)
    if ok then return result end
    return nil, tostring(result)
end
local function readDocument(store)
    local world, barrier = context()
    if not core.sameObject(store.world, world) or not core.sameObject(store.barrier, barrier) then
        error("This world data handle has expired", 0)
    end
    local bytes, reason = reader(store.root, store.id)
    if reason then error(reason, 0) end
    if not bytes then return {format=1, entries={}}, nil end
    local doc = json.decode(bytes)
    if not json.isObject(doc) or doc.format ~= 1 or not json.isObject(doc.entries) then
        error("Unrecognized world data document", 0)
    end
    for key in pairs(doc.entries) do checkKey(key) end
    return doc, bytes
end
local function access(store, op, key, value)
    checkKey(key)
    local doc, before = readDocument(store)
    if op == "read" then return doc.entries[key] end
    if op == "readJson" then
        if doc.entries[key] ~= nil then return json.encode(doc.entries[key]) end
        return nil
    end
    if op == "remove" and doc.entries[key] == nil then return true end
    if op == "writeJson" then value = json.decode(value) end
    if op == "remove" then value = nil end
    if op ~= "remove" and value == nil then error("Use remove to delete a key or worldData.null for JSON null", 0) end
    doc.entries[key] = value
    local ok, reason = writer(store.root, store.id, before, json.encode(doc))
    if not ok then error(reason or "Could not write world data", 0) end
    return true
end

local methods = {}
for _, op in ipairs({"read", "readJson", "write", "writeJson", "remove"}) do
    methods[op] = function(self, key, value) return guarded(access, self, op, key, value) end
end
local function open(id)
    if type(id) ~= "string" or #id > 64 or not id:match("^[A-Za-z][A-Za-z0-9_%-]*$") then
        error("Expected a mod folder ID of 1 to 64 ASCII characters", 0)
    end
    local world, barrier = context()
    loadStorage()
    if not core.live(library) then library = api.resolve("/Script/OLSaveLoad.Default__OL_SaveBlueprintFunctionLibrary") end
    if not library then error("Native save directory is unavailable", 0) end
    local root = library:GetSaveGameDirectory():ToString():gsub("[/\\]+$", "")
    if root == "" then error("Native save directory is unavailable", 0) end
    return setmetatable({id=id, world=world, barrier=barrier, root=root}, {__index=methods})
end
---@param id string Installed mod folder name.
---@return TrollheimWorldStore? store
---@return string? error
function worldData.open(id) return guarded(open, id) end

-- C++ holds an opaque token. Every operation still checks the native world's
-- identity and restore barrier, including calls made through an older handle.
local sessions, nextToken = {}, 0
function worldData.native(op, id, token, key, payload)
    local entry = sessions[id]
    if op == "open" then
        local store, reason = worldData.open(id)
        if not store then return nil, reason end
        if not entry or not core.sameObject(entry.store.world, store.world)
            or not core.sameObject(entry.store.barrier, store.barrier) then
            nextToken = nextToken + 1
            entry = {store=store, token=tostring(nextToken)}
            sessions[id] = entry
        end
        return entry.token
    end
    if not entry or entry.token ~= token then return nil, "This world data handle has expired" end
    if op == "readJson" then return entry.store:readJson(key) end
    if op == "writeJson" or op == "remove" then
        local ok, reason = entry.store[op](entry.store, key, payload)
        if ok then return "ok" end
        return nil, reason
    end
    return nil, "Unknown world data operation"
end

return worldData
