local core = require("TrollheimAPI.core")
local live = core.live

return function(world, visit)
    local result = {}
    if not live(world) then return result, false end
    local state = live(world.GameState)
    if not state then return result, false end
    local statics = core.definition("/Script/Engine.Default__GameplayStatics")
    local count = statics and statics:GetNumLocalPlayerControllers(world) or 0
    local locals, complete = {}, count > 0
    for i = 0, count - 1 do
        local controller = live(statics:GetPlayerController(world, i))
        local player = controller and live(controller.PlayerState)
        if player then locals[player:GetAddress()] = true else complete = false end
    end
    local ids, rosterComplete = {}, true
    state.PlayerArray:ForEach(function(_, entry)
        local player = live(entry:get())
        if not player then rosterComplete = false; return end
        if not player.bIsABot then
            local row = { name = player:GetPlayerName():ToString() }
            if locals[player:GetAddress()] then row.isLocal = true
            elseif complete then row.isLocal = false end
            local id = player.PlayerId
            if math.type(id) == "integer" and id >= 0 then
                -- Duplicate IDs during replication cannot identify either row.
                if ids[id] then ids[id].id = nil
                else row.id = id; ids[id] = row end
            end
            local pawn = live(player:GetPawn())
            if pawn then
                local position = pawn:K2_GetActorLocation()
                row.position = { X = position.X, Y = position.Y, Z = position.Z }
            end
            result[#result + 1] = row
            if visit then visit(player, row, pawn) end
        end
    end)
    return result, rosterComplete, complete and count or nil
end
