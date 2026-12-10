local api = require("TrollheimAPI")
TrollheimHudNotifyV1 = api.hud.notify
local worldBridge = require("TrollheimAPI.world_data").bridge
TrollheimWorldDataV1 = worldBridge.call
local scope = api.scope()
local source = debug.getinfo(1, "S").source:gsub("\\", "/")
local mods = assert(source:match("^@(.*/)TrollheimRuntime/Scripts/main%.lua$"))
local function address(obj) return obj and obj:GetAddress() or 0 end
local function flag(value)
    if value == nil then return -1 end
    return value and 1 or 0
end

local function attach(id)
    assert(id:match("^[A-Za-z][A-Za-z0-9_%-]*$"), "invalid native observer ID")
    local path = mods .. id .. "/dlls/main.dll"
    local options = assert(package.loadlib(path, "TrollheimObserveOptionsV1"))
    local deliver = assert(package.loadlib(path, "TrollheimObserveFrameV1"))
    local ms, pack, party, map, requested, alive, playerIdentity, timeOfDay, partyChanges, quests = options()
    assert(ms, pack)
    local names = {}
    for name in requested:gmatch("%S+") do names[#names+1] = name end
    local stop
    stop = api.observe({intervalMs=ms, inventory=pack, party=party, map=map, components=names,
                        alive=alive, timeOfDay=timeOfDay, partyChanges=partyChanges, quests=quests}, function(frame)
        local s, inv = frame.session, frame.inventory
        local args = {s.phase, frame.worldChanged, frame.playerChanged, address(s.world),
            address(s.controller), address(s.pawn), frame.authority == nil and -1 or (frame.authority and 1 or 0),
            inv ~= nil, inv and inv.count or 0, inv and inv.weight or 0, inv and inv.full or false}
        if alive then args[#args+1] = frame.alive == nil and -1 or (frame.alive and 1 or 0) end
        if timeOfDay then
            local t = frame.timeOfDay
            args[#args+1] = t and t.fraction or -1
            args[#args+1] = t and t.daysPassed or 0
            args[#args+1] = t and t.dayLengthSeconds or 0
        end
        if partyChanges then
            args[#args+1] = frame.partyChanged == nil and -1 or (frame.partyChanged and 1 or 0)
        end
        if quests then
            local snapshot = frame.quests
            local tracked = snapshot and snapshot.tracked
            args[#args+1] = snapshot ~= nil
            args[#args+1] = tracked and tracked.tag or ""
            args[#args+1] = tracked and tracked.title or ""
            args[#args+1] = flag(tracked and tracked.active)
            args[#args+1] = flag(tracked and tracked.completed)
            args[#args+1] = flag(tracked and tracked.readyForTurnIn)
        end
        for _, name in ipairs(names) do
            args[#args+1] = address(frame.components and frame.components[name])
        end
        for _, player in ipairs(frame.players or {}) do
            local p, uv = player.position, player.uv
            local i = #args
            args[i+1], args[i+2], args[i+3], args[i+4] = player.name, p and p.X or false, p and p.Y or false, p and p.Z or false
            args[i+5], args[i+6] = uv and uv.X or false, uv and uv.Y or false
            if playerIdentity then
                args[i+7] = player.id or -1
                args[i+8] = player.isLocal == nil and -1 or (player.isLocal and 1 or 0)
            end
        end
        local ok, reason = deliver(table.unpack(args))
        if ok == false then stop() else assert(ok, reason) end
    end)
    scope:defer(stop)
end

for id in pairs(TrollheimNativeObservers or {}) do
    local ok, reason = pcall(attach, id)
    if not ok then print("[TrollheimRuntime] " .. id .. ": " .. tostring(reason) .. "\n") end
end
if TrollheimNativeEvents then
    require("TrollheimAPI.native_events")(api, scope, mods, TrollheimNativeEvents)
end
if TrollheimNativeWorldData then
    require("TrollheimAPI.native_world_data")(worldBridge, scope, mods, TrollheimNativeWorldData)
end
ModRef.OnUnload = function() scope:close() end
