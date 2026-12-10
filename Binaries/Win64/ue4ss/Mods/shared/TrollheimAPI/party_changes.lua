local core = require("TrollheimAPI.core")
local readRoster = require("TrollheimAPI.roster")

return function()
    local activeWorld, previous
    return function(world)
        if not core.weakMatches(activeWorld, world) then
            activeWorld, previous = nil, nil
            if not core.live(world) then return end
            local worlds = core.definition("/Script/VallhundGame.Default__OL_WorldFunctionLibrary")
            if not worlds or not worlds:IsInMainLevel(world) then return end
            activeWorld = core.weakObject(world)
            if not activeWorld then return end
        end
        if not core.live(world.GameState) then return end

        local members, changed, valid = {}, not previous, true
        local rows, complete = readRoster(world, function(state)
            local address = state:GetAddress()
            local ref = previous and previous[address]
            if not core.weakMatches(ref, state) then
                ref = core.weakObject(state)
                changed = true
            end
            if ref then members[address] = ref else valid = false end
        end)
        -- An unreplicated array entry could still be an existing member.
        if not complete or not valid then return rows end
        if not changed then
            for address in pairs(previous) do
                if not members[address] then changed = true; break end
            end
        end
        previous = members
        return rows, changed
    end
end
