local API = require("TrollheimAPI.gameplay")
local live = require("TrollheimAPI.core").live
local source = debug.getinfo(1, "S").source:gsub("\\", "/")
local mods = assert(source:match("^@(.*/)[^/]+/TrollheimAPI/events%.lua$"))
local dll = mods .. "TrollheimRuntime/Scripts/CraftEvents.dll"

local events = {onInventoryChanged=require("TrollheimAPI.inventory_events")}
local craftPath = "/Script/Angelscript.CraftingComponent:OnItemCrafted"
local subscribers = {}
local definition, retry

-- The hook copies identifying information into a bounded queue. Resolve the
-- live objects again when delivering the notification on the game thread.
local function attach(sub)
    local id, reason = sub.open(definition:GetAddress())
    if not id then error(reason) end

    local function release(lease)
        if lease.id then sub.close(lease.id); lease.id = nil end
    end
    local lease = setmetatable({id=id}, {__gc=release})
    local timer
    sub.detach = function()
        release(lease)
        if timer then CancelDelayedAction(timer); timer = nil end
        sub.detach = nil
    end
    local function drain()
        for _ = 1, 64 do
            if not lease.id then return end
            local path, address = sub.pop(lease.id)
            if not path then assert(not address, address); return end
            sub.deliver(path, address)
        end
    end
    timer = LoopInGameThreadWithDelay(50, function()
        local delivered, message = pcall(drain)
        if not delivered then sub.fail(message) end
    end)
end

local function discover()
    if live(definition) then return end
    for sub in pairs(subscribers) do
        if sub.detach then sub.detach() end
    end
    definition = API.resolve(craftPath)
end

local function update()
    local ok, message = pcall(discover)
    for sub in pairs(subscribers) do
        if not ok then sub.fail(message)
        elseif definition and not sub.detach then
            local opened, reason = pcall(attach, sub)
            if not opened then sub.fail(reason) end
        end
    end
end

local function listen(deliver)
    local open, openError = package.loadlib(dll, "Subscribe")
    local pop, popError = package.loadlib(dll, "NextEvent")
    local close, closeError = package.loadlib(dll, "Unsubscribe")
    if not (open and pop and close) then return nil, openError or popError or closeError end

    local first = not next(subscribers)
    local sub = {open=open, pop=pop, close=close, deliver=deliver}
    subscribers[sub] = true
    local function stop()
        if not subscribers[sub] then return end
        subscribers[sub] = nil
        if sub.detach then sub.detach() end
        if not next(subscribers) then
            definition = nil
            if retry then CancelDelayedAction(retry); retry = nil end
        end
    end
    sub.fail = function(message)
        stop()
        print("[TrollheimAPI] Event subscriber stopped: " .. tostring(message) .. "\n")
    end
    local ok, message = pcall(function()
        if first then discover() end
        if not retry then retry = LoopInGameThreadWithDelay(1000, update) end
        if definition then attach(sub) end
    end)
    if not ok then stop(); return nil, tostring(message) end
    return stop
end

---@param callback fun(station: any, component: TG.Script_Angelscript_CraftingComponent)
---@return fun()? stop
---@return string? error
function events.onCrafted(callback)
    assert(type(callback) == "function", "expected a crafting callback")
    return listen(function(path, address)
        local component = API.resolve(path)
        if not component or component:GetAddress() ~= address then return end
        local station = live(component:GetOwner())
        if station then callback(station, component) end
    end)
end

return events
