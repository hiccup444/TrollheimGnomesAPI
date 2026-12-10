local api = require("TrollheimAPI")
local scope = api.scope()
local stop, reason = api.events.onCrafted(function(station)
    print("[CraftObserver] Item crafted at " .. station:GetFullName() .. "\n")
end)
if stop then scope:defer(stop) else print("[CraftObserver] " .. tostring(reason) .. "\n") end
ModRef.OnUnload = function() scope:close() end
