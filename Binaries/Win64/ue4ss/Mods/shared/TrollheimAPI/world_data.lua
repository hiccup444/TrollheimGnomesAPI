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
local bridge = {}
local stores = setmetatable({}, {__mode="k"})
local folder = debug.getinfo(1, "S").source:gsub("\\", "/"):match("^@(.*/)[^/]+/TrollheimAPI/world_data%.lua$")
local reader, writer, library, worlds
local current

local function hostWorld()
    if not IsInGameThread() then error("World data requires the game thread", 0) end
    local world = api.world()
    if not world then return nil, "No active gameplay world" end
    if not core.live(worlds) then worlds = api.resolve("/Script/VallhundGame.Default__OL_WorldFunctionLibrary") end
    if not worlds then error("World classification is unavailable", 0) end
    if not worlds:IsInMainLevel(world) or not core.live(world.GameState) then
        return nil, "No active gameplay world"
    end
    if not world.GameState:HasAuthority() then return nil, "Only the host can access world data" end
    local barrier = api.worldSubsystem(world, "/Script/OLSaveLoad.OL_RestoreBarrierSubsystem")
    if not barrier or not barrier:IsPersistentStateRestored() or not barrier:IsWorldReady() then
        return nil, "World save restoration is not complete"
    end
    return world, barrier
end
local function checkId(id)
    if type(id) ~= "string" or #id > 64 or not id:match("^[A-Za-z][A-Za-z0-9_%-]*$") then
        error("Expected a mod folder ID of 1 to 64 ASCII characters", 0)
    end
end
local function pin(object)
    local ref = core.weakObject(object)
    if not ref then error("Could not retain the active world's identity", 0) end
    return ref
end
local function loadStorage()
    if reader and writer then return end
    local dll = assert(folder, "Cannot locate TrollheimRuntime") .. "TrollheimRuntime/Scripts/WorldData.dll"
    reader = assert(package.loadlib(dll, "ReadWorldDataV1"))
    writer = assert(package.loadlib(dll, "CommitWorldDataV1"))
end
local function snapshot()
    local world, barrier = hostWorld()
    if not world then current = nil; return nil, barrier end
    if current and core.weakMatches(current.world, world) and core.weakMatches(current.barrier, barrier) then return current end
    current = nil
    if not core.live(library) then library = api.resolve("/Script/OLSaveLoad.Default__OL_SaveBlueprintFunctionLibrary") end
    if not library then error("Native save directory is unavailable", 0) end
    local root = library:GetSaveGameDirectory():ToString():gsub("[/\\]+$", "")
    if root == "" then error("Native save directory is unavailable", 0) end
    current = {world=pin(world), barrier=pin(barrier), root=root}
    return current
end
local function validKey(key)
    return type(key) == "string" and #key > 0 and #key <= 128 and not key:find("%c")
        and not key:find("\194[\128-\159]") and utf8.len(key)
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
    local active, reason = snapshot()
    if not active then error(reason, 0) end
    if active ~= store.context then error("This world data handle has expired", 0) end
    local bytes, reason = reader(active.root, store.id)
    if reason then error(reason, 0) end
    if not bytes then return {format=1, entries={}}, nil end
    local doc = json.decode(bytes)
    if not json.isObject(doc) or doc.format ~= 1 or not json.isObject(doc.entries) then
        error("Unrecognized world data document", 0)
    end
    for key in pairs(doc.entries) do checkKey(key) end
    return doc, bytes
end
local function access(handle, op, key, value)
    checkKey(key)
    local store = assert(stores[handle], "Invalid world data store")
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
    local ok, reason = writer(store.context.root, store.id, before, json.encode(doc))
    if not ok then error(reason or "Could not write world data", 0) end
    return true
end

local methods = {}
for _, op in ipairs({"read", "readJson", "write", "writeJson", "remove"}) do
    methods[op] = function(self, key, value) return guarded(access, self, op, key, value) end
end
local storeType = {__index=methods, __metatable="TrollheimWorldStore"}
local function storeFor(id, state)
    local handle = setmetatable({}, storeType)
    stores[handle] = {id=id, context=state}
    return handle
end
local function open(id)
    checkId(id)
    local state, reason = snapshot()
    if not state then error(reason, 0) end
    loadStorage()
    return storeFor(id, state)
end
---@param id string Installed mod folder name.
---@return TrollheimWorldStore? store
---@return string? error
function worldData.open(id) return guarded(open, id) end

-- C++ holds an opaque token. Every operation still checks the native world's
-- identity and restore barrier, including calls made through an older handle.
local sessions, nextToken = {}, 0
local function nativeToken(handle)
    local store = stores[handle]
    local entry = sessions[store.id]
    if not entry or stores[entry.store].context ~= store.context then
        nextToken = nextToken + 1
        entry = {store=handle, token=tostring(nextToken)}
        sessions[store.id] = entry
    end
    return entry.token
end
function bridge.call(op, id, token, key, payload)
    if op == "open" then
        local store, reason = worldData.open(id)
        if not store then return nil, reason end
        return nativeToken(store)
    end
    local entry = sessions[id]
    if not entry or entry.token ~= token then return nil, "This world data handle has expired" end
    if op == "readJson" then return entry.store:readJson(key) end
    if op == "writeJson" or op == "remove" then
        local ok, reason = entry.store[op](entry.store, key, payload)
        if ok then return "ok" end
        return nil, reason
    end
    return nil, "Unknown world data operation"
end

local subscribe = require("TrollheimAPI.world_ready")(snapshot, storeFor)
local function watch(id, enter, active)
    checkId(id)
    assert(type(enter) == "function", "Expected a world setup callback")
    loadStorage()
    return subscribe(id, enter, active)
end
---@param id string Installed mod folder name.
---@param enter fun(store: TrollheimWorldStore): fun()?
---@return fun()? stop
---@return string? error
function worldData.onReady(id, enter) return guarded(watch, id, enter) end

function bridge.watch(id, deliver)
    local stop
    local function dispatch(op, token)
        local ok, reason = deliver(op, token)
        if ok == false then stop(); return end
        if not ok then error(reason or "Native world data callback failed", 0) end
    end
    stop = watch(id, function(store)
        dispatch("enter", nativeToken(store))
        return function() dispatch("leave") end
    end, function() return deliver("active") end)
    return stop
end

return {api=worldData, bridge=bridge}
