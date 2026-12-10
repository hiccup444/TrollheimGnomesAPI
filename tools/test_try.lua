local try = dofile("Binaries/Win64/ue4ss/Mods/shared/TrollheimAPI/try.lua")
local function values(...) return ... end
for _, flag in ipairs({false, true}) do
    local ok, result = try(values, flag)
    assert(ok and result == flag)
end
local results = table.pack(try(values, nil, nil, 3, nil))
assert(results.n == 5 and results[1] and results[4] == 3)
local ok, reason = try(error, "failed", 0)
assert(not ok and reason == "failed")
ok, reason = try(values, nil, "missing")
assert(not ok and reason == "missing")
ok, reason = try(values, false, "missing")
assert(not ok and reason == "missing")
