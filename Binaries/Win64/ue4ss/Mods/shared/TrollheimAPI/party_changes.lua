local core = require("TrollheimAPI.core")
local readRoster = require("TrollheimAPI.roster")

local function publicMember(row)
    return {name=row.name, id=row.id, isLocal=row.isLocal}
end

local function compareMembers(previous, order, members, rows)
    local current = {order=order, byAddress={}}
    local delta = previous and {joined={}, left={}}
    for i, address in ipairs(order) do
        local row, ref = rows[i], members[address]
        local old = previous and previous.byAddress[address]
        local matched = old and rawequal(old.ref, ref)
        if delta and not matched then delta.joined[#delta.joined+1] = publicMember(row) end
        if matched and old.name == row.name and old.id == row.id and old.isLocal == row.isLocal then
            current.byAddress[address] = old
        else
            current.byAddress[address] = {ref=ref, name=row.name, id=row.id, isLocal=row.isLocal}
        end
    end
    if delta and #previous.order + #delta.joined > #order then
        for _, address in ipairs(previous.order) do
            local old = previous.byAddress[address]
            if not rawequal(old.ref, members[address]) then delta.left[#delta.left+1] = publicMember(old) end
        end
    end
    return current, delta
end

return function(wantDeltas)
    local lastWorld, lastMembers, lastState, lastDetails
    local activeWorld, previous, gameState, previousDetails
    local function commit()
        lastWorld, lastMembers, lastState, lastDetails = activeWorld, previous, gameState, previousDetails
    end
    local function sample(world)
        activeWorld, previous, gameState, previousDetails = lastWorld, lastMembers, lastState, lastDetails
        if not core.weakMatches(activeWorld, world) then
            activeWorld, previous, gameState, previousDetails = nil, nil, nil, nil
            if not core.live(world) then return end
            local worlds = core.definition("/Script/VallhundGame.Default__OL_WorldFunctionLibrary")
            if not worlds or not worlds:IsInMainLevel(world) then return end
            activeWorld = core.weakObject(world)
            if not activeWorld then return end
        end
        local state = core.live(world.GameState)
        if not state then return end
        if wantDeltas and not core.weakMatches(gameState, state) then
            previous, previousDetails = nil, nil
            gameState = core.weakObject(state)
            if not gameState then return end
        end

        local members, changed, valid = {}, not previous, true
        local order, localCount = wantDeltas and {}, 0
        local rows, complete, expectedLocals = readRoster(world, function(player, row)
            local address = player:GetAddress()
            local ref = previous and previous[address]
            if not core.weakMatches(ref, player) then
                -- A partial local roster may have briefly omitted this member.
                local old = previousDetails and previousDetails.byAddress[address]
                ref = old and core.weakMatches(old.ref, player) and old.ref or core.weakObject(player)
                changed = true
            end
            if order then
                if members[address] then valid = false end
                order[#order+1] = address
                if row.isLocal then localCount = localCount + 1 end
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
        local delta
        if order and expectedLocals and localCount == expectedLocals then
            previousDetails, delta = compareMembers(previousDetails, order, members, rows)
        end
        return rows, changed, delta
    end
    return sample, commit
end
