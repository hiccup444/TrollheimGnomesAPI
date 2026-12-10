return function(api, scope, mods, registry)
    local running = {}
    local function attach(id, generation)
        assert(type(id) == "string" and id:match("^[A-Za-z][A-Za-z0-9_%-]*$"), "invalid native event mod ID")
        local path = mods .. id .. "/dlls/main.dll"
        local options = assert(package.loadlib(path, "TrollheimEventOptionsV1"))
        local deliver = assert(package.loadlib(path, "TrollheimEventDeliverV1"))
        assert(math.type(generation) == "integer" and generation > 0, "invalid native event owner generation")
        local crafted, inventory = options(generation)
        local hooks = api.scope()
        local entry = {hooks=hooks, options=options, generation=generation, count=0}
        running[id] = entry
        local function listen(name, subscribe)
            local stop, reason = subscribe(function(actor, component)
                local called, ok, err = pcall(deliver, generation, name, actor:GetAddress(), component:GetAddress())
                if called and ok == false then
                    running[id] = nil
                    hooks:close()
                elseif not called or not ok then
                    entry.count = entry.count - 1
                    if entry.count == 0 then running[id] = nil; hooks:close() end
                    error(called and err or ok)
                end
            end)
            if stop then
                entry.count = entry.count + 1
                hooks:defer(stop)
            else print("[TrollheimRuntime] " .. id .. " " .. name .. ": " .. tostring(reason) .. "\n") end
        end
        if crafted then listen("crafted", api.events.onCrafted) end
        if inventory then listen("inventoryChanged", api.events.onInventoryChanged) end
        if entry.count == 0 then running[id] = nil end
    end
    for id, generation in pairs(registry) do
        local ok, err = pcall(attach, id, generation)
        if not ok then
            local entry = running[id]
            if entry then running[id] = nil; entry.hooks:close() end
            print("[TrollheimRuntime] " .. tostring(id) .. ": " .. tostring(err) .. "\n")
        end
    end
    if not next(running) then return end
    -- A native mod can stop while no gameplay events are firing.
    local timer
    timer = LoopInGameThreadWithDelay(1000, function()
        for id, entry in pairs(running) do
            local ok, crafted, inventory = pcall(entry.options, entry.generation)
            if not ok or not (crafted or inventory) then
                running[id] = nil
                entry.hooks:close()
            end
        end
        if not next(running) and timer then CancelDelayedAction(timer); timer = nil end
    end)
    scope:defer(function()
        if timer then CancelDelayedAction(timer); timer = nil end
        for _, entry in pairs(running) do entry.hooks:close() end
        running = {}
    end)
end
