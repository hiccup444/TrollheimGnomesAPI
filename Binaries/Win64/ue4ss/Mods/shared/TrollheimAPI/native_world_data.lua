return function(bridge, scope, mods)
    local running, closed = {}, false

    local function attach(id, generation)
        assert(type(id) == "string" and #id <= 64 and id:match("^[A-Za-z][A-Za-z0-9_%-]*$"), "Invalid mod ID")
        assert(math.type(generation) == "integer" and generation > 0, "Invalid watcher generation")
        local identity = id:lower()
        local prior = running[identity]
        if prior and prior.generation == generation then return end
        local call = assert(package.loadlib(mods .. id .. "/dlls/main.dll", "TrollheimWorldDataWatchV1"))
        local alive, message = call(generation, "active")
        if alive == nil then error(message or "Could not access native listener", 0) end
        if not alive then return end

        local entry = {generation=generation}
        entry.stop = bridge.watch(id, function(op, token)
            if running[identity] ~= entry then return false end
            local ok, accepted, reason = pcall(call, generation, op, token)
            if (ok and accepted == false) or (op == "active" and (not ok or not accepted)) then
                if running[identity] == entry then running[identity] = nil end
            end
            if not ok then error(accepted, 0) end
            return accepted, reason
        end)
        running[identity] = entry
        if prior then prior.stop() end
    end

    scope:defer(function()
        closed = true
        for id, entry in pairs(running) do
            entry.stop()
            running[id] = nil
        end
    end)
    return function(id, generation)
        if closed then return end
        local ok, reason = pcall(attach, id, generation)
        if not ok then print("[TrollheimRuntime] World data " .. tostring(id) .. ": " .. tostring(reason) .. "\n") end
    end
end
