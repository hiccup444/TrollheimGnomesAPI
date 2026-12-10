return function(bridge, scope, mods, registry)
    for id, generation in pairs(registry) do
        local ok, reason = pcall(function()
            assert(type(id) == "string" and #id <= 64 and id:match("^[A-Za-z][A-Za-z0-9_%-]*$"), "Invalid mod ID")
            local call = assert(package.loadlib(mods .. id .. "/dlls/main.dll", "TrollheimWorldDataWatchV1"))
            local function deliver(op, token) return call(generation, op, token) end
            local active, message = deliver("active")
            if active == nil then error(message or "Could not access native listener", 0) end
            if active then scope:defer(bridge.watch(id, deliver)) end
        end)
        if not ok then print("[TrollheimRuntime] World data " .. tostring(id) .. ": " .. tostring(reason) .. "\n") end
    end
end
