local API = require("TrollheimAPI.gameplay")
local live = require("TrollheimAPI.core").live
local source = debug.getinfo(1, "S").source:gsub("\\", "/")
local mods = assert(source:match("^@(.*/)[^/]+/TrollheimAPI/events%.lua$"))
local dll = mods .. "TrollheimRuntime/Scripts/CraftEvents.dll"

local events = {}
local crafting = {path="/Script/Angelscript.CraftingComponent:OnItemCrafted", export="Subscribe"}
local inventory = {path="/Script/Angelscript.EncumberanceAttributeManager:OnIndicesModified_Response", export="SubscribeInventory"}
local sources, retry = {}, nil

function inventory.parameter(fn)
    local address
    fn:ForEachProperty(function(property)
        if property:GetFName():ToString() == "InventoryComponent" and property:IsA(PropertyTypes.ObjectProperty) then
            address = property:GetAddress()
            return true
        end
    end)
    if not address then error("Backpack notification has no InventoryComponent object parameter") end
    return address
end

-- The hook copies identifying information into a bounded queue. Resolve the
-- live objects again when delivering the notification on the game thread.
local function attach(source, sub)
    local id, reason = sub.open(source.fn:GetAddress(), source.argument)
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
        for index = 1, 64 do
            if not lease.id then return end
            local path, address = sub.pop(lease.id)
            if not path then assert(not address, address); return end
            sub.deliver(path, address, index == 1)
        end
    end
    timer = LoopInGameThreadWithDelay(50, function()
        local delivered, message = pcall(drain)
        if not delivered then sub.fail(message) end
    end)
end

local function discover(source)
    if live(source.fn) then return end
    for sub in pairs(source.members) do
        if sub.detach then sub.detach() end
    end
    source.fn, source.argument = nil, nil
    local fn = API.resolve(source.path)
    if fn then
        local argument = source.parameter and source.parameter(fn)
        source.fn, source.argument = fn, argument
    end
end

local function update()
    for source in pairs(sources) do
        local ok, message = pcall(discover, source)
        for sub in pairs(source.members) do
            if not ok then sub.fail(message)
            elseif source.fn and not sub.detach then
                local opened, reason = pcall(attach, source, sub)
                if not opened then sub.fail(reason) end
            end
        end
    end
end

local function listen(source, deliver)
    local open, openError = package.loadlib(dll, source.export)
    local pop, popError = package.loadlib(dll, "NextEvent")
    local close, closeError = package.loadlib(dll, "Unsubscribe")
    if not (open and pop and close) then return nil, openError or popError or closeError end

    local first = not sources[source]
    if first then source.members = {}; sources[source] = true end
    local sub = {open=open, pop=pop, close=close, deliver=deliver}
    source.members[sub] = true
    local function stop()
        if not source.members[sub] then return end
        source.members[sub] = nil
        if sub.detach then sub.detach() end
        if not next(source.members) then
            sources[source], source.fn, source.argument = nil, nil, nil
            if not next(sources) and retry then CancelDelayedAction(retry); retry = nil end
        end
    end
    sub.fail = function(message)
        stop()
        print("[TrollheimAPI] Event subscriber stopped: " .. tostring(message) .. "\n")
    end
    local ok, message = pcall(function()
        if first then discover(source) end
        if not retry then retry = LoopInGameThreadWithDelay(1000, update) end
        if source.fn then attach(source, sub) end
    end)
    if not ok then stop(); return nil, tostring(message) end
    return stop
end

function events.onCrafted(callback)
    assert(type(callback) == "function", "expected a crafting callback")
    return listen(crafting, function(path, address)
        local component = API.resolve(path)
        if not component or component:GetAddress() ~= address then return end
        local station = live(component:GetOwner())
        if station then callback(station, component) end
    end)
end

function events.onInventoryChanged(callback)
    assert(type(callback) == "function", "expected an inventory callback")
    local pawn, backpack, sent
    return listen(inventory, function(path, address, first)
        if first then
            pawn = API.session().pawn
            backpack = pawn and API.components.backpack(pawn)
            sent = false
        end
        if not sent and backpack and backpack:GetAddress() == address and backpack:GetFullName():match("^%S+ (.+)$") == path then
            sent = true
            callback(pawn, backpack)
        end
    end)
end

return events
