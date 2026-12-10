-- Normalize service results at a mod boundary while preserving successful values.
return function(fn, ...)
    local results = table.pack(pcall(fn, ...))
    if not results[1] then return false, tostring(results[2]) end
    if (results[2] == nil or results[2] == false) and type(results[3]) == "string" then
        return false, results[3]
    end
    return table.unpack(results, 1, results.n)
end
