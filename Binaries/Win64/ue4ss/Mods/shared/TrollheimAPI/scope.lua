-- A scope owns cancellation functions in the order they were acquired.
return function()
    local pending, closed = {}, false
    local scope = {}
    function scope:defer(cancel)
        assert(type(cancel) == "function", "expected a cleanup function")
        if closed then cancel() else pending[#pending+1] = cancel end
        return cancel
    end
    function scope:close()
        if closed then return end
        closed = true
        for i = #pending, 1, -1 do
            local ok, message = pcall(pending[i])
            pending[i] = nil
            if not ok then print("[TrollheimAPI] Cleanup failed: " .. tostring(message) .. "\n") end
        end
    end
    return scope
end
