-- Lua 5.4, from the repository root.
local shared = "Binaries/Win64/ue4ss/Mods/shared/"
package.path = shared .. "?.lua;" .. package.path
local current, barrier, ready, host, gameThread, persistent
local function obj()
    return {IsValid=function(self) return not self.dead end}
end
local function newWorld()
    current, barrier = obj(), obj()
    current.GameState = obj()
    current.GameState.HasAuthority = function() return host end
    barrier.IsWorldReady = function() return ready end
    barrier.IsPersistentStateRestored = function() return persistent end
    host, ready, persistent, gameThread = true, true, true, true
end
local inMainLevel = true
local lib = obj()
lib.GetSaveGameDirectory = function() return {ToString=function() return "C:/Fixture/SaveGames/" end} end
lib.IsInMainLevel = function(_, world) return inMainLevel and current == world end
package.loaded["TrollheimAPI.core"] = {
    api = {
        world=function() return current end,
        isA=function(state) return state ~= nil and inMainLevel end,
        worldSubsystem=function() return barrier end,
        resolve=function() return lib end,
    },
    live=function(o) if o and o:IsValid() then return o end end,
    sameObject=function(a,b) return a and a:IsValid() and a == b end,
}
function IsInGameThread() return gameThread end
local files, injected, writes = {}, nil, 0
package.loadlib = function(path, export)
    assert(path:match("TrollheimRuntime/Scripts/WorldData%.dll$"))
    if export == "ReadWorldDataV1" then
        return function(root,id)
            assert(root == "C:/Fixture/SaveGames")
            if injected == "read" then return nil, "read failure" end
            return files[id]
        end
    end
    assert(export == "CommitWorldDataV1")
    return function(_, id, expected, data)
        if injected == "write" then return nil, "write failure" end
        if injected == "race" or files[id] ~= expected then return nil, "concurrent update" end
        writes = writes + 1
        files[id] = data
        return true
    end
end
local db = require("TrollheimAPI.world_data")
local function fails(expected, fn, ...)
    local value, message = fn(...)
    assert(value == nil and type(message) == "string" and message:find(expected,1,true), tostring(message))
end
newWorld()
for _,id in ipairs({"", "../x", "a/b", "a:b", "3mod", string.rep("a",65)}) do
    fails("mod folder ID", db.open, id)
end
local a = assert(db.open("CampNotes"))
local b = assert(db.open("CampNotes"))
local other = assert(db.open("Other"))
assert(a:read("none") == nil and select(2,a:read("none")) == nil)
assert(a:remove("none") and writes == 0)
assert(a:write("enabled", false))
local value, reason = b:read("enabled")
assert(value == false and reason == nil)
assert(other:read("enabled") == nil)
assert(a:write("nothing", db.null))
assert(b:read("nothing") == db.null and b:readJson("nothing") == "null")
assert(a:writeJson("table", '{"array":[1,false,null],"emptyArray":[],"emptyObject":{},"signed":9223372036854775807}'))
local copy = b:read("table")
assert(copy.array[1] == 1 and copy.array[2] == false and copy.array[3] == db.null)
assert(copy.signed == math.maxinteger and next(copy.emptyArray) == nil)
copy.array[1] = 5
table.insert(copy.emptyArray, "added")
assert(a:read("table").array[1] == 1)
assert(b:write("table",copy))
assert(a:read("table").emptyArray[1] == "added")
assert(a:write("empty",db.array()) and a:readJson("empty") == "[]")
assert(a:write("object",{}) and a:readJson("object") == "{}")
assert(b:write("label","n\195\164me\0line") and a:read("label") == "n\195\164me\0line")
assert(b:write("fraction", 0.12345678901234568) and a:read("fraction") == 0.12345678901234568)
assert(a:remove("enabled",false) and b:read("enabled") == nil)
local old = files.CampNotes
local cycle = {}; cycle[1] = cycle
for _, case in ipairs({
    {"cycle", cycle}, {"finite", 0/0}, {"finite", math.huge}, {"dense",{1, [3]=3}},
    {"dense",{1, x=true}}, {"UTF-8",string.char(255)}, {"256 KiB",string.rep("x",256*1024)},
    {"plain JSON",function() end}, {"plain JSON",setmetatable({},{})}
}) do fails(case[1], a.write, a, "bad", case[2]); assert(files.CampNotes == old) end
fails("remove",a.write,a,"blank",nil)
fails("key",a.read,a,"bad\n")
fails("key",a.write,a,string.rep("x",129),true)
fails("duplicate",a.writeJson,a,"bad",'{"k":false,"k":0}')
fails("finite",a.writeJson,a,"bad","1e1000")
fails("signed 64-bit",a.writeJson,a,"bad","18446744073709551615")
fails("signed 64-bit",a.writeJson,a,"bad","-9223372036854775809")
assert(a:writeJson("min", "-9223372036854775808") and a:read("min") == math.mininteger)
fails("deeply nested",a.writeJson,a,"bad",string.rep("[",36).."0"..string.rep("]",36))
for _,v in ipairs({'{"format":2,"entries":{}}','{"format":1,"entries":[]}',"null","false"}) do
    files.CampNotes = v
    fails("document",a.write,a,"bad",false)
    assert(files.CampNotes == v)
end
files.CampNotes = "broken"
local _, unreadable = a:read("missing"); assert(unreadable)
files.CampNotes = old
for mode,err in pairs({read="read failure",write="write failure",race="concurrent update"}) do
    injected=mode; fails(err,a.write,a,"x",1); assert(files.CampNotes == old)
end
injected = nil
local token = assert(db.native("open","CampNotes"))
assert(token == db.native("open","CampNotes") and db.native("writeJson","CampNotes",token,"native","false") == "ok")
assert(a:read("native") == false and db.native("readJson","CampNotes",token,"native") == "false")
assert(db.native("remove","CampNotes",token,"native") == "ok" and a:read("native") == nil)
host = false; fails("host",a.write,a,"bad",5); fails("host",db.open,"CampNotes"); host=true
ready = false; fails("restoration",a.read,a,"none"); ready=true
persistent=false; fails("restoration",a.write,a,"bad",1); persistent=true
gameThread=false; fails("game thread",a.read,a,"none"); gameThread=true
inMainLevel=false; fails("gameplay world",db.open,"CampNotes"); inMainLevel=true
current = nil; fails("gameplay world",a.write,a,"bad",1)
newWorld(); fails("expired",a.read,a,"none")
local newToken = assert(db.native("open","CampNotes"))
assert(newToken ~= token)
fails("expired",db.native,"writeJson","CampNotes",token,"native","1")
assert(not files.CampNotes:find('"bad"',1,true))
print("World data Lua fixtures passed")
