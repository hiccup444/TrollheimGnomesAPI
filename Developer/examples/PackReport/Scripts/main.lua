local api = require("TrollheimAPI")
local settings = api.settings.register("PackReport", {
    ShowParty = {kind = "boolean", default = true}
})
ModRef.OnUnload = function() settings:unregister() end

-- F7 prints a read-only snapshot of the local character and party.
RegisterKeyBind(Key.F7, function()
    ExecuteInGameThread(function()
        local session = api.session()
        if session.phase ~= "ready" then
            print("[PackReport] Enter a world first.\n")
            return
        end
        local pack = api.inventory.summary(session.pawn)
        if pack then
            print(string.format("[PackReport] Item count %d, weight %d, full %s\n",
                pack.count, pack.weight, tostring(pack.full)))
        else
            print("[PackReport] No inventory component on this pawn.\n")
        end
        if not settings:get("ShowParty") then return end
        for _, player in ipairs(api.players.list(session.world)) do
            local uv = player.position and api.map.project(session.world, player.position, session.controller)
            local where = uv and string.format("%.3f, %.3f", uv.X, uv.Y) or "unavailable"
            local id = player.id and (" #" .. player.id) or ""
            local localPlayer = player.isLocal and " (local)" or ""
            print(string.format("[PackReport] %s%s%s | map UV %s\n", player.name, id, localPlayer, where))
        end
    end)
end)
