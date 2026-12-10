local diag = require("TrollheimAPI.diagnostics")
local scheduleTimer, cancelTimer = diag.timers("events.craft", true)
local API = require("TrollheimAPI.gameplay")
local core = require("TrollheimAPI.core")
local source = debug.getinfo(1, "S").source:gsub("\\", "/")
local mods = assert(source:match("^@(.*/)[^/]+/TrollheimAPI/events%.lua$"))
local dll = mods .. "TrollheimRuntime/Scripts/CraftEvents.dll"

local events = {
    onInventoryChanged=require("TrollheimAPI.inventory_events"),
    onTrackedQuestChanged=require("TrollheimAPI.quest_events"),
    onLifeChanged=require("TrollheimAPI.life_events"),
}
local craftPath = "/Script/Angelscript.CraftingComponent:OnItemCrafted"
local subscribers = {}
local definition, weakDefinition, helper, monitor, pump
local lastProduced, backlog, turn, reader

local function schedule(ms, task)
    local timer = {active=true}
    timer.id = assert(scheduleTimer(ms, function()
        if timer.active then task() end
    end), "Could not schedule craft notifications")
    return timer
end

local function cancel(timer)
    if timer then
        timer.active = false
        local ok, reason = pcall(cancelTimer, timer.id)
        if not ok then print("[TrollheimAPI] Could not cancel craft timer: " .. tostring(reason) .. "\n") end
    end
end

local function release(lease)
    if lease and lease.id then
        local id = lease.id
        lease.id = nil
        local ok, result, reason = pcall(lease.close, id)
        if not ok or reason then
            print("[TrollheimAPI] Could not release craft listener: " .. tostring(ok and reason or result) .. "\n")
        end
    end
end

local function stop(sub)
    if not sub.index then return end
    if sub.release then sub.release() end
    local index = sub.index
    sub.index = nil
    table.remove(subscribers, index)
    for i = index, #subscribers do subscribers[i].index = i end
    release(sub.lease)
    sub.lease, sub.deliver = nil, nil
    if reader == sub then
        reader = nil
        for _, other in ipairs(subscribers) do
            if other.lease then reader = other; break end
        end
        if not reader then
            cancel(pump); pump = nil
            lastProduced, backlog, turn = nil, nil, nil
        end
    end
    if turn == sub then turn = subscribers[index] end
    if #subscribers == 0 then
        cancel(pump); cancel(monitor)
        definition, weakDefinition, helper, monitor, pump = nil, nil, nil, nil, nil
        lastProduced, backlog, turn = nil, nil, nil
    end
end

local function fail(sub, reason)
    stop(sub)
    print("[TrollheimAPI] Craft subscriber stopped: " .. tostring(reason) .. "\n")
end

local function receive(sub, cache)
    local path, address = helper.pop(sub.lease.id)
    if path == nil then error(address or "Craft record is unavailable", 0) end
    sub.cursor = sub.cursor + 1
    -- A retired object consumes its record without calling the subscriber.
    if not path then return end
    local component
    if path == cache.path and address == cache.address then component = core.live(cache.component) end
    diag.count("events.craft", component and "hits" or "misses")
    if not component then
        component = API.resolve(path)
        if not component or component:GetAddress() ~= address then return end
        cache.path, cache.address, cache.component = path, address, component
    end
    local station = core.live(component:GetOwner())
    if station then sub.deliver(station, component) end
end

local function drain()
    local owner, first = pump, reader
    local ok, produced, reason = pcall(helper.produced, first.lease.id)
    if not ok or not produced then fail(first, ok and reason or produced); return end
    if lastProduced == produced and not backlog then return end
    if not core.weakMatches(weakDefinition, definition) then return end
    lastProduced = produced

    -- One turn per pending subscriber. New listeners start at the producer's
    -- current sequence and cannot receive a completion from before registration.
    local work, start, count = {}, turn and turn.index or 1, #subscribers
    for i = 0, count - 1 do
        local sub = subscribers[(start - 1 + i) % count + 1]
        if sub.lease and sub.cursor < produced then work[#work+1] = sub end
    end
    local cache, index, budget = {}, 1, 64
    while owner == pump and index <= #work and budget > 0 do
        local sub = work[index]
        index = index + 1
        if sub.index and sub.lease then
            budget = budget - 1
            local delivered, message = pcall(receive, sub, cache)
            if not delivered then fail(sub, message)
            elseif sub.index and sub.lease and sub.cursor < produced then work[#work+1] = sub end
        end
    end
    if owner == pump then
        turn = work[index]
        backlog = turn ~= nil
    end
end

local function discover()
    if core.weakMatches(weakDefinition, definition) then return false end
    cancel(pump); pump, reader = nil, nil
    lastProduced, backlog, turn = nil, nil, nil
    for _, sub in ipairs(subscribers) do release(sub.lease); sub.lease = nil end
    definition = API.resolve(craftPath)
    weakDefinition = definition and core.weakObject(definition)
    if not weakDefinition then definition = nil end
    return true
end

local function attach(sub)
    local id, cursor = helper.open(definition:GetAddress())
    if not id then error(cursor, 0) end
    sub.lease = setmetatable({id=id, close=helper.close}, {__gc=release})
    assert(math.type(cursor) == "integer", "Install the matching CraftEvents.dll")
    sub.cursor = cursor
    reader = reader or sub
    if not pump then pump = schedule(50, drain) end
end

local function attachWaiting(except)
    for i = #subscribers, 1, -1 do
        local sub = subscribers[i]
        if sub ~= except and not sub.lease then
            local ok, reason = pcall(attach, sub)
            if not ok then fail(sub, reason) end
        end
    end
end

local function update()
    local ok, message = pcall(discover)
    if not ok then
        for i = #subscribers, 1, -1 do fail(subscribers[i], message) end
    elseif definition then attachWaiting(nil) end
end

local function listen(deliver)
    if not helper then
        local function load(name)
            local fn, reason = package.loadlib(dll, name)
            if not fn then error(reason or ("Missing " .. name), 0) end
            return fn
        end
        local ok, result = pcall(function()
            return {open=load("Subscribe"), pop=load("NextEvent"), close=load("Unsubscribe"), produced=load("Produced")}
        end)
        if not ok then return nil, tostring(result) end
        helper = result
    end
    local sub = {release=diag.lease("events.craft","listener:50"),deliver=diag.callback("events.craft",deliver), index=#subscribers+1}
    subscribers[sub.index] = sub
    local ok, reason = pcall(function()
        if not monitor then monitor = schedule(1000, update) end
        -- Before the first engine tick UE4SS has no game-thread ID yet.
        local threadKnown, onGameThread = pcall(IsInGameThread)
        if threadKnown and onGameThread then
            local reset = (definition or sub.index == 1) and discover()
            if definition then
                if reset then attachWaiting(sub) end
                attach(sub)
            end
        end
    end)
    if not ok then stop(sub); return nil, tostring(reason) end
    return function() stop(sub) end
end

---@alias TrollheimCraftCallback fun(station:any, component:TG.Script_Angelscript_CraftingComponent)
---@param callback TrollheimCraftCallback
---@return fun()? stop
---@return string? error
function events.onCrafted(callback)
    assert(type(callback) == "function", "expected a crafting callback")
    return listen(callback)
end

return events
