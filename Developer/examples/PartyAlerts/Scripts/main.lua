local api = require("TrollheimAPI")

local function announce(members, message)
    if #members == 0 then return end
    local names = {}
    for _, player in ipairs(members) do
        if player.isLocal == false then
            names[#names + 1] = player.name ~= "" and player.name or "A player"
        end
    end
    if #names > 0 then
        local ok, reason = api.hud.notify("Party", table.concat(names, ", ") .. message)
        if not ok then print("[PartyAlerts] " .. tostring(reason) .. "\n") end
    end
end

ModRef.OnUnload = api.observe({partyDeltas=true}, function(frame)
    if frame.session.phase ~= "ready" or not frame.partyDeltas then return end
    announce(frame.partyDeltas.joined, frame.authority and " joined the world." or " appeared on your roster.")
    announce(frame.partyDeltas.left, frame.authority and " left the world." or " disappeared from your roster.")
end)
