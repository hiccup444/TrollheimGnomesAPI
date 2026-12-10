local api = require("TrollheimAPI")

local function recordCrafts(store)
    local saved, reason = store:readMany({"crafts", "lastCraftUnix"})
    assert(saved, reason)
    local count = saved.crafts
    if count == nil then count = 0 end
    assert(math.type(count) == "integer" and count >= 0, "Invalid saved craft count")
    assert(saved.lastCraftUnix == nil or math.type(saved.lastCraftUnix) == "integer", "Invalid saved craft time")
    print(("[CampJournal] Restored %d crafts. Last craft (Unix time): %s\n")
        :format(count, tostring(saved.lastCraftUnix or "none")))

    local stop, err = api.events.onCrafted(function(station)
        if not station:HasAuthority() or count == math.maxinteger then return end
        local ok, writeError = store:update({crafts=count + 1, lastCraftUnix=os.time()})
        if not ok then
            print("[CampJournal] Could not record craft: " .. writeError .. "\n")
            return
        end
        count = count + 1
        print(("[CampJournal] Recorded craft %d\n"):format(count))
    end)
    return assert(stop, err)
end

local stop, reason = api.worldData.onReady("CampJournal", recordCrafts)
if stop then ModRef.OnUnload = stop
else print("[CampJournal] " .. tostring(reason) .. "\n") end
