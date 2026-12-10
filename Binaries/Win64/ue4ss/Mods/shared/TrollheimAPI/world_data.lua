local diag = require("TrollheimAPI.diagnostics")
local core = require("TrollheimAPI.core")
local api = core.api
local json = require("TrollheimAPI.world_json")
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
local function saveRoot()
    if not core.live(library) then library = api.resolve("/Script/OLSaveLoad.Default__OL_SaveBlueprintFunctionLibrary") end
    if not library then error("Native save directory is unavailable", 0) end
    local root = library:GetSaveGameDirectory():ToString():gsub("[/\\]+$", "")
    if root == "" then error("Native save directory is unavailable", 0) end
    return root
end

function bridge.cleanup()
    local sweep = assert(package.loadlib(folder .. "TrollheimRuntime/Scripts/WorldData.dll", "SweepWorldDataV1"))
    assert(sweep(saveRoot()))
end

local function snapshot()
    local world, barrier = hostWorld()
    if not world then current = nil; return nil, barrier end
    if current and core.weakMatches(current.world, world) and core.weakMatches(current.barrier, barrier) then return current end
    current = nil
    local root = saveRoot()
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
local function activeStore(handle)
    local store = assert(stores[handle], "Invalid world data store")
    local active, reason = snapshot()
    if not active then error(reason, 0) end
    if active ~= store.context then error("This world data handle has expired", 0) end
    return store
end
local function readDocument(store)
    local bytes, reason = reader(store.context.root, store.id)
    if reason then error(reason, 0) end
    if not bytes then return {format=1, entries={}}, nil end
    local doc = json.decode(bytes)
    if not json.isObject(doc) or doc.format ~= 1 or not json.isObject(doc.entries) then
        error("Unrecognized world data document", 0)
    end
    for key in pairs(doc.entries) do checkKey(key) end
    return doc, bytes
end
local function commit(store, before, text)
    diag.count("worldData","writes",store.id)
    local ok, reason = writer(store.context.root, store.id, before, text)
    if not ok then error(reason or "Could not write world data", 0) end
    return true
end
local function access(handle, op, key, value)
    checkKey(key)
    local store = activeStore(handle)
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
    return commit(store, before, json.encode(doc))
end

local function sameValue(old, new)
    if rawequal(old, new) then return true end
    if type(old) ~= "table" or type(new) ~= "table" or old == json.null or rawequal(new, json.null) then return false end
    if next(old) == nil and next(new) == nil then return json.isObject(old) == json.isObject(new) end
    for key, value in next, old do
        if not sameValue(value, rawget(new, key)) then return false end
    end
    for key in next, new do
        if rawget(old, key) == nil then return false end
    end
    return true
end

local function checkKeyList(keys, action)
    if type(keys) ~= "table" or getmetatable(keys) ~= nil or rawequal(keys, json.null) then
        error("Expected a list of world data keys to " .. action, 0)
    end
    local seen, count, last = {}, 0, 0
    for index, key in next, keys do
        if math.type(index) ~= "integer" or index < 1 then error("Expected a dense list of keys to " .. action, 0) end
        checkKey(key)
        if seen[key] then error("Duplicate key to " .. action .. ": " .. key, 0) end
        seen[key], count, last = true, count + 1, math.max(index, last)
    end
    if count ~= last then error("Expected a dense list of keys to " .. action, 0) end
    return count
end

local function readMany(handle, keys, encoded)
    local store = activeStore(handle)
    local result = {}
    if checkKeyList(keys, "read") == 0 then return result end
    local doc = readDocument(store)
    for index, key in ipairs(keys) do
        local value = doc.entries[key]
        if value ~= nil then
            if encoded then result[index] = json.encode(value) else result[key] = value end
        end
    end
    return result
end

local function update(handle, values, removeKeys, encoded, submit)
    local store = activeStore(handle)
    if type(values) ~= "table" or getmetatable(values) ~= nil or not json.isObject(values) then
        error("Expected a table of world data keys and values", 0)
    end
    if removeKeys ~= nil then checkKeyList(removeKeys, "remove") end
    if next(values) == nil and (not removeKeys or next(removeKeys) == nil) then return true end
    local doc, before = readDocument(store)
    local changed = false
    for key, value in next, values do
        checkKey(key)
        if encoded then value = json.decode(value) end
        if not changed then changed = not sameValue(doc.entries[key], value) end
        doc.entries[key] = value
    end
    if removeKeys ~= nil then
        for _, key in ipairs(removeKeys) do
            if rawget(values, key) ~= nil then error("Cannot set and remove the same key: " .. key, 0) end
            if doc.entries[key] ~= nil then changed = true; doc.entries[key] = nil end
        end
    end
    if not changed and next(values) == nil then return true end
    -- Validate all submitted values even when they appear equal to stored data.
    local text = json.encode(doc)
    if not changed then return true end
    return (submit or commit)(store, before, text)
end

local startWrite, finishWrite
local function discard(job)
    if job.ticket then
        finishWrite(job.ticket, false)
        job.ticket = nil
        if job.release then job.release() end
    end
end
local jobType = {__gc=discard}
local function startAsync(handle, values, removes, encoded, done, owner)
    assert(type(done) == "function", "Expected world data completion callback")
    local function complete(ok, reason)
        local called, err = pcall(done, ok, reason)
        if not called then print("[TrollheimAPI] World data completion failed: " .. tostring(err) .. "\n") end
    end
    done = diag.wrap("worldData",done,"callback",stores[handle].id)
    local cancel
    update(handle, values, removes, encoded, function(store, before, text)
        if not startWrite then
            local dll = assert(folder) .. "TrollheimRuntime/Scripts/WorldData.dll"
            finishWrite = assert(package.loadlib(dll, "FinishWorldDataV1"))
            startWrite = assert(package.loadlib(dll, "PrepareWorldDataV1"))
        end
        local job = setmetatable({}, jobType)
        local ticket, err = startWrite(store.context.root, store.id, before, text, owner)
        if not ticket then error(err, 0) end
        job.ticket = ticket
        job.release = diag.lease("worldData","pending",store.id)
        local timer, poll
        local function schedule()
            local ok, result = pcall(ExecuteInGameThreadWithDelay, 50, poll)
            if not ok or not result then
                discard(job)
                return nil, tostring(result or "Cannot schedule world data completion")
            end
            timer = result
            return true
        end
        poll = function()
            if not job.ticket then return end
            timer = nil
            local active, why = guarded(activeStore, handle)
            local ok, reason
            if active then
                ok, reason = finishWrite(ticket, true)
                if ok == false then
                    local scheduled, err = schedule()
                    if not scheduled then complete(nil, err) end
                    return
                end
                job.ticket = nil
                if job.release then job.release() end
            else
                discard(job)
                reason = why
            end
            complete(ok, reason)
        end
        poll = diag.wrap("worldData.poll",poll,"sample",store.id)
        local scheduled, reason = schedule()
        if not scheduled then error(reason, 0) end
        cancel = function()
            if not job.ticket then return false end
            discard(job)
            -- A failed cancellation can leave one queued poll. Its ticket is already retired.
            local ok, err = pcall(CancelDelayedAction, timer)
            if not ok then print("[TrollheimAPI] Could not remove world data poll: " .. tostring(err) .. "\n") end
            complete(nil, "World data write cancelled")
            return true
        end
        return true
    end)
    if not cancel then complete(true) end
    return cancel
end

---@class TrollheimWriteBuffer
---@field write fun(self: TrollheimWriteBuffer, key: string, value: any): boolean?, string?
---@field remove fun(self: TrollheimWriteBuffer, key: string): boolean?, string?
---@field flush fun(self: TrollheimWriteBuffer): boolean?, string?
---@field flushAsync fun(self: TrollheimWriteBuffer, done: fun(ok:boolean?, reason:string?)): boolean?, string?
---@field clear fun(self: TrollheimWriteBuffer): boolean?, string?
---@field cancel fun(self: TrollheimWriteBuffer): boolean
local function buffer(handle)
    local pending, bytes, busy, cancel = {}, 0, false, nil
    local function stage(key, text)
        if busy then error("World data buffer flush already in progress", 0) end
        checkKey(key)
        local prior = pending[key]
        local size = bytes + (prior == nil and #key or 0) + (text and #text or 0) - (prior and #prior or 0)
        if size > json.limit then error("Buffered world data exceeds 256 KiB", 0) end
        pending[key], bytes = text, size
        return true
    end
    local function write(key, value)
        if value == nil then error("Use remove to delete a key", 0) end
        return stage(key, json.encode(value))
    end
    local function flush(done)
        if busy then error("World data buffer flush already in progress", 0) end
        local writes, removes = {}, {}
        for key, text in pairs(pending) do
            if text then writes[key] = text else removes[#removes+1] = key end
        end
        if done then
            assert(type(done) == "function", "Expected world data completion callback")
            busy = true
            local stop = startAsync(handle, writes, removes, true, function(ok, err)
                busy, cancel = false, nil
                if ok then pending, bytes = {}, 0 end
                done(ok, err)
            end)
            if stop then cancel = stop end
            return true
        end
        update(handle, writes, removes, true)
        pending, bytes = {}, 0
        return true
    end
    local buffered = {
        write=function(_, key, value) return guarded(write, key, value) end,
        remove=function(_, key) return guarded(stage, key, false) end,
        flush=function() return guarded(flush) end,
        flushAsync=function(_, done)
            if busy then return nil, "World data buffer flush already in progress" end
            if type(done) ~= "function" then return nil, "Expected world data completion callback" end
            local ok, reason = guarded(flush, done)
            if not ok then busy = false end
            return ok, reason
        end,
        cancel=function() return cancel and cancel() or false end,
        clear=function()
            if busy then return nil, "World data buffer flush already in progress" end
            pending, bytes = {}, 0
            return true
        end
    }
    for name,method in pairs(buffered) do
        buffered[name] = diag.wrap("worldData.buffer."..name,method,"call",stores[handle].id)
    end
    return buffered
end

---@class TrollheimWorldStore
---@field buffer fun(self: TrollheimWorldStore): TrollheimWriteBuffer
---@field read fun(self: TrollheimWorldStore, key: string): any?, string?
---@field readMany fun(self: TrollheimWorldStore, keys: string[]): table<string,any>?, string?
---@field readJson fun(self: TrollheimWorldStore, key: string): string?, string?
---@field write fun(self: TrollheimWorldStore, key: string, value: any): boolean?, string?
---@field writeJson fun(self: TrollheimWorldStore, key: string, text: string): boolean?, string?
---@field remove fun(self: TrollheimWorldStore, key: string): boolean?, string?
---@field update fun(self: TrollheimWorldStore, values: table<string, any>, removeKeys?: string[]): boolean?, string?
local methods = {buffer=buffer}
for _, op in ipairs({"read", "readJson", "write", "writeJson", "remove"}) do
    methods[op] = function(self, key, value) return guarded(access, self, op, key, value) end
end
function methods:readMany(keys) return guarded(readMany, self, keys, false) end
function methods:update(values, removeKeys) return guarded(update, self, values, removeKeys) end
for name, method in pairs(methods) do
    methods[name] = function(self, ...)
        local store = stores[self]
        return diag.call(store and store.id, "worldData."..name, "call", method, self, ...)
    end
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
local nextWrite, outcomes, completed, cursor = 0, {}, {}, 0
local function nativeToken(handle)
    local store = stores[handle]
    local entry = sessions[store.id:lower()]
    if not entry or stores[entry.store].context ~= store.context then
        nextToken = nextToken + 1
        entry = {store=handle, token=tostring(nextToken)}
        sessions[store.id:lower()] = entry
    end
    return entry.token
end
local function nativeCall(op, id, token, key, payload, owner)
    if op == "open" then
        local store, reason = worldData.open(id)
        if not store then return nil, reason end
        return nativeToken(store)
    end
    if op == "writeStatus" or op == "cancelWrite" then
        local result = outcomes[tonumber(key)]
        if not result or type(id) ~= "string" or result.id ~= id:lower() or result.token ~= token then return "expired" end
        if op == "cancelWrite" then return result.cancel and result.cancel() and "cancelled" or "finished" end
        if result.value == "failed" then return "failed: " .. tostring(result.reason) end
        return result.value or "pending"
    end
    local entry = type(id) == "string" and sessions[id:lower()]
    if not entry or entry.token ~= token then return nil, "This world data handle has expired" end
    if op == "updateAsyncJson" then
        nextWrite = nextWrite + 1
        local sequence = nextWrite
        local result = {id=id:lower(), token=token}
        local ok, stop = pcall(startAsync, entry.store, key, payload, true, function(success, why)
            result.cancel = nil
            result.value, result.reason = success and "committed" or "failed", why
            cursor = cursor % 128 + 1
            if completed[cursor] then outcomes[completed[cursor]] = nil end
            completed[cursor] = sequence
            if not success then print("[TrollheimAPI] " .. id .. " world data write failed: " .. tostring(why) .. "\n") end
        end, owner)
        if not ok then return nil, tostring(stop) end
        result.cancel = stop
        outcomes[sequence] = result
        return tostring(sequence)
    end
    if op == "readJson" then return entry.store:readJson(key) end
    if op == "readManyJson" then return guarded(readMany, entry.store, key, true) end
    if op == "updateJson" then
        local ok, reason = guarded(update, entry.store, key, payload, true)
        if ok then return "ok" end
        return nil, reason
    end
    if op == "writeJson" or op == "remove" then
        local ok, reason = entry.store[op](entry.store, key, payload)
        if ok then return "ok" end
        return nil, reason
    end
    return nil, "Unknown world data operation"
end

function bridge.call(op,id,...)
    return diag.call(id,"worldData.bridge","call",nativeCall,op,id,...)
end

function bridge.stop()
    local pending = {}
    for _, result in pairs(outcomes) do
        if result.cancel then pending[#pending+1] = result.cancel end
    end
    for _, stop in ipairs(pending) do stop() end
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
