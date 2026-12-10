local make = dofile("Binaries/Win64/ue4ss/Mods/shared/TrollheimAPI/requirements.lua")
local api = {version="1.10.0"}
local check = make(api)
assert(check("1.9.99"))
assert(check("1.10.0"))
local ok, why = check("1.10.1")
assert(not ok and why:find("installed 1.10.0", 1, true))
for _, bad in ipairs({"1", "1.02.0", "1.0", "1.0.0-beta", false}) do assert(not check(bad)) end
local child = {kind="Struct"}
function child:Reflection()
    return {GetProperty=function(_, name) return {IsValid=function() return name == "InventoryList" end} end}
end
local method = {kind="Function"}
local objects = {["/Game/Bag"]=child, ["/Game/Bag:Count"]=method}
api.resolve = function(path) return objects[path] end
api.isA = function(object, kind) return object and kind=="/Script/CoreUObject."..object.kind end
IsInGameThread = function() return true end
assert(check("1.0.0",{"/Game/Bag:Count"},{"/Game/Bag:InventoryList"}))
ok, why = check("1.0.0",{}, {"/Game/Bag:Renamed"})
assert(not ok and why:find("/Game/Bag:Renamed",1,true))
assert(not check("1.0.0",{"/Game/Bag:Missing"}))
assert(not check("1.0.0",{[2]="/Game/Bag:Count"}))
assert(not check("1.0.0",nil,{"/Game/Bag"}))
IsInGameThread = function() return false end
assert(check("1.0.0", {}, {}))
assert(not check("1.0.0",{"/Game/Bag:Count"}))
print("Runtime version and reflected requirement checks passed")
