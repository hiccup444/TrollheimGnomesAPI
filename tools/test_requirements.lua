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
    return {GetProperty=function(_, name) return {GetAddress=function() return 11 end, IsValid=function() return name == "InventoryList" end} end}
end
local method = {kind="Function",GetAddress=function() return 12 end}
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
IsInGameThread = function() return true end
local info = {
    {name="Item", type="FItem", flags=0x82, arrayDim=1},
    {name="Count", type="int32", flags=0x80, arrayDim=1},
    flags=0x400, returns={type="bool", name="ReturnValue", flags=0x480, arrayDim=1}
}
local helperLoads = 0
package.loadlib = function(_, symbol)
    assert(symbol=="Describe")
    helperLoads = helperLoads + 1
    return function(isFunction, address)
        if isFunction then assert(address == 12); return info end
        assert(address == 11)
        return {type="TArray<FItem>", name="InventoryList", flags=0x20, arrayDim=1}
    end
end
local f = {path="/Game/Bag:Count",
    parameters={{type="FItem",flags=2},{name="Count",type="int32"}},
    returns={type="bool",flags=0x400}, flags=0x400, withoutFlags=0x40}
local p = {path="/Game/Bag:InventoryList",type="TArray<FItem>",arrayDim=1,flags=0x20}
assert(check("1.0.0",{f},{p}))
local function mismatch(spec, reason, property)
    local ok, err = check("1.0.0", not property and {spec} or nil, property and {spec} or nil)
    assert(not ok and err:find(reason,1,true),tostring(err))
end
f.parameters[1],f.parameters[2] = f.parameters[2],f.parameters[1]
mismatch(f,"parameter 1")
f.parameters={};mismatch(f,"expected 0 parameters")
f.parameters=nil;f.returns="void";mismatch(f,"void")
f.returns={type="int32"};mismatch(f,"return")
f.returns=nil;f.flags=0x40;mismatch(f,"mask 0x40")
f.flags=0;f.withoutFlags=0x400;mismatch(f,"withoutFlags")
p.type="TArray<int32>";mismatch(p,"TArray<FItem>",true)
p.type=nil;p.arrayDim=4;mismatch(p,"expected arrayDim 4",true)
p.arrayDim=nil;p.withoutFlags=0x20;mismatch(p,"withoutFlags",true)
p.withoutFlags=nil;p.misspelled=true;mismatch(p,"unknown requirement",true)
assert(helperLoads == 1)
print("Runtime version, reflected property types, parameter order, return type and flags passed")
