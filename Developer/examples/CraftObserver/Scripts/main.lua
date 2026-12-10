local api = require("TrollheimAPI")
local scope = api.scope()
local listening = false

scope:defer(api.watchWorld(function(world)
    if not world or listening then return end
    local stop, reason = api.crafting.onCrafted(function(station)
        print("[CraftObserver] Item crafted at " .. station:GetFullName() .. "\n")
    end)
    if stop then
        listening = true
        scope:defer(stop)
    else
        print("[CraftObserver] " .. tostring(reason) .. "\n")
    end
end))
ModRef.OnUnload = function() scope:close() end
