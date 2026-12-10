-- Run from the kit root with Lua 5.4.
local shared = "Binaries/Win64/ue4ss/Mods/shared/"
package.path = shared .. "?.lua;" .. shared .. "?/?.lua;" .. package.path
local defs = {
    {"Visible", "Show markers", "", "boolean", false},
    {"Distance", "Range", " m", "integer", 100, 25, 500, 25},
    {"Scale", "Scale", "x", "float", 1.0, .5, 2, .05},
    {"Style", "Marker style", "", "choice", "Compass", "Compass Dot Ring", {Dot="Small dot"}},
}
local values = {Visible=false, Distance=100, Scale=1.0, Style="Dot"}
local received, changes, revision = {}, 0, 0
local stopped, closed, available, schema, tick = 0, 0, true
local failuresLeft, attempts = 1, 0
package.loaded["TrollheimAPI.settings"] = {
    revision = function() return revision end,
    register = function(id, rows, page)
        assert(id == "NativeDemo" and page.label == "Native Demo" and page.file == "options.ini")
        schema = rows
        return {get=function(_, key) return values[key] end, isRegistered=function() return true end,
                unregister=function() closed=closed+1 end}
    end
}
package.loadlib = function(path, name)
    assert(path:match("/NativeDemo/dlls/main.dll$"))
    if name == "TrollheimSettingsAliveV1" then return function(g) return g == 42 and available end end
    if name == "TrollheimDescribeV1" then
        return function(i)
            if i == 0 then return "Native Demo", "options.ini", #defs end
            return table.unpack(defs[i])
        end
    end
    assert(name == "TrollheimApplyV1")
    return function(key, value)
        if not available then return false end
        if key == "Scale" then
            attempts = attempts + 1
            if failuresLeft > 0 then
                failuresLeft = failuresLeft - 1
                return nil, "test callback exception"
            end
        end
        received[key], changes = value, changes + 1
        return true
    end
end
function LoopInGameThreadWithDelay(_, fn) tick = fn; return 7 end
function CancelDelayedAction(id) assert(id == 7); stopped = stopped + 1 end
local stop = require("TrollheimAPI.native").register("NativeDemo",42)
assert(schema.Visible.default == false and schema.Visible.order == 1)
assert(schema.Scale.min == .5 and schema.Scale.max == 2 and schema.Scale.step == .05)
assert(schema.Distance.suffix == " m" and schema.Style.options[3] == "Ring")
assert(schema.Style.labels.Dot == "Small dot" and schema.Style.labels.Ring == nil)
tick(); tick()
assert(received.Visible == false and received.Scale == nil and changes == 3 and attempts == 1)
tick()
assert(received.Visible == false and received.Style == "Dot" and changes == 4)
assert(received.Scale == 1.0 and attempts == 2)
values.Visible, values.Scale, revision = true, 1.25, 1
tick(); tick()
assert(received.Visible == true and received.Scale == 1.25 and changes == 6)
failuresLeft, values.Scale, revision = 10, 1.5, 2
for _ = 1, 30 do tick() end
assert(attempts == 7 and changes == 6)
values.Distance, revision = 75, 3
tick()
assert(attempts == 7 and received.Distance == 75)
failuresLeft, values.Scale, revision = 0, 1.75, 4
tick()
assert(attempts == 8 and received.Scale == 1.75 and changes == 8)
available, values.Scale, revision = false, 1.8, 5
tick(); stop()
available, revision = true, 6
tick()
assert(stopped == 1 and closed == 1 and changes == 8)
local real = dofile(shared .. "TrollheimAPI/settings.lua")
package.loaded["TrollheimAPI.settings"] = real
defs[4][6] = "Compass Compass Ring"
local ok, reason = pcall(dofile(shared .. "TrollheimAPI/native.lua").register, "NativeDemo",42)
assert(not ok and tostring(reason):find("duplicate choice ID"))
print("Native schema, typed startup values, changed keys and callback teardown passed.")
