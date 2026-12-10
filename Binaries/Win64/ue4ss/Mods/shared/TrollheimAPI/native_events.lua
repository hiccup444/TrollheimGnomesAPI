local diag = require("TrollheimAPI.diagnostics")
local function flag(value)
    if value == nil then return -1 end
    return value and 1 or 0
end

local function quest(snapshot)
    local q = snapshot.tracked
    if not q then return "", "", -1, -1, -1 end
    return q.tag, q.title or "", flag(q.active), flag(q.completed), flag(q.readyForTurnIn)
end

local function deliverQuest(deliver, generation, name, before, current)
    local tag, title, active, completed, ready = quest(before)
    return deliver(generation, name, tag, title, active, completed, ready, quest(current))
end

local function deliverObjects(deliver, generation, name, actor, component)
    return deliver(generation, name, actor:GetAddress(), component:GetAddress())
end
local function deliverLife(deliver, generation, name, pawn, before, current)
    return deliver(generation, name, pawn:GetAddress(), before, current)
end

return function(api, scope, mods, registry)
    local running, timer, closed = {}, nil, false

    local function remove(id, entry)
        if running[id] == entry then running[id] = nil end
        entry.hooks:close()
        if not next(running) and timer then CancelDelayedAction(timer); timer = nil end
    end

    local function heartbeat()
        for id, entry in pairs(running) do
            local ok, crafted, inventory, tracked, life = pcall(entry.options, entry.generation)
            if not ok or not (crafted or inventory or tracked or life) then remove(id, entry) end
        end
    end

    local function attach(id, generation)
        assert(type(id) == "string" and #id <= 64 and id:match("^[A-Za-z][A-Za-z0-9_%-]*$"), "invalid native event mod ID")
        assert(math.type(generation) == "integer" and generation > 0, "invalid native event owner generation")
        local identity = id:lower()
        local prior = running[identity]
        if prior and prior.generation == generation then return end
        local path = mods .. id .. "/dlls/main.dll"
        local options = assert(package.loadlib(path, "TrollheimEventOptionsV1"))
        local deliver = assert(package.loadlib(path, "TrollheimEventDeliverV1"))
        local crafted, inventory, tracked, life = options(generation)
        if not (crafted or inventory or tracked or life) then return end

        local entry = {hooks=api.scope(), options=options, generation=generation, count=0}
        running[identity] = entry
        if prior then remove(identity, prior) end
        local function listen(name, subscribe, emit)
            local ok, stop, reason = pcall(diag.call,id,"events.attach","call",subscribe, function(...)
                if running[identity] ~= entry then return end
                local called, accepted, err = pcall(emit, deliver, generation, name, ...)
                if called and accepted == false then remove(identity, entry)
                elseif not called or not accepted then
                    entry.count = entry.count - 1
                    if entry.count == 0 then remove(identity, entry) end
                    error(called and err or accepted)
                end
            end)
            if ok and stop then
                entry.count = entry.count + 1
                entry.hooks:defer(stop)
            else print("[TrollheimRuntime] " .. id .. " " .. name .. ": " .. tostring(ok and reason or stop) .. "\n") end
        end
        if crafted then listen("crafted", api.events.onCrafted, deliverObjects) end
        if inventory then listen("inventoryChanged", api.events.onInventoryChanged, deliverObjects) end
        if tracked then listen("trackedQuestChanged", api.events.onTrackedQuestChanged, deliverQuest) end
        if life then listen("lifeChanged", api.events.onLifeChanged, deliverLife) end
        if entry.count == 0 then remove(identity, entry)
        elseif not timer then timer = assert(LoopInGameThreadWithDelay(1000, heartbeat)) end
    end

    local function register(id, generation)
        if closed then return end
        local identity = type(id) == "string" and id:lower()
        local before = running[identity]
        local ok, reason = pcall(attach, id, generation)
        if not ok then
            if running[identity] and running[identity] ~= before then remove(identity, running[identity]) end
            print("[TrollheimRuntime] " .. tostring(id) .. ": " .. tostring(reason) .. "\n")
        end
    end
    scope:defer(function()
        closed = true
        if timer then CancelDelayedAction(timer); timer = nil end
        for _, entry in pairs(running) do entry.hooks:close() end
        running = {}
    end)
    for id, generation in pairs(registry) do register(id, generation) end
    return register
end
