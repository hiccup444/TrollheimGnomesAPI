return function(pawn)
    local dead = pawn:GetIsDead()
    if type(dead) == "boolean" then return not dead end
end
