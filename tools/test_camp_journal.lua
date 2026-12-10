local enter, craft, saved, released, writes
local api = {worldData={}, events={}}
package.loaded.TrollheimAPI = api
function api.worldData.onReady(id, callback)
    assert(id == "CampJournal")
    enter = callback
    return function() released = true end
end
function api.events.onCrafted(callback)
    craft = callback
    return function() craft = nil end
end
ModRef = {}
dofile("Developer/examples/CampJournal/Scripts/main.lua")

local failWrite = false
local store = {}
function store:readMany(keys)
    assert(keys[1] == "crafts" and keys[2] == "lastCraftUnix")
    return saved
end
function store:update(values)
    writes = writes + 1
    if failWrite then return nil, "fixture write failed" end
    saved = values
    return true
end
local station = {HasAuthority=function() return true end}
saved, writes = {}, 0
local leave = enter(store)
craft({HasAuthority=function() return false end})
assert(writes == 0)
craft(station)
assert(saved.crafts == 1 and math.type(saved.lastCraftUnix) == "integer")
failWrite = true
craft(station)
assert(saved.crafts == 1)
failWrite = false
craft(station)
assert(saved.crafts == 2)
leave()
assert(craft == nil)
local nextLeave = enter(store)
craft(station)
assert(saved.crafts == 3)
nextLeave()
saved = {crafts=false}
assert(not pcall(enter, store) and craft == nil)
ModRef.OnUnload()
assert(released)
print("CampJournal enters, persists completed crafts and recovers from write failures")
