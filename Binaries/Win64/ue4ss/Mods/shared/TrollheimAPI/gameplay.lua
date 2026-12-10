local core = require("TrollheimAPI.core")
local API, live = core.api, core.live

---@class TrollheimComponents
---@field backpack fun(actor: any): TG.Script_Angelscript_BackpackInventoryComponent?
---@field inventory fun(actor: any): TG.Script_VallhundGame_OL_InventoryComponent?
---@field equipment fun(actor: any): TG.Script_VallhundGame_OL_EquipmentComponent?
---@field crafting fun(actor: any): TG.Script_Angelscript_CraftingComponent?
---@field construction fun(actor: any): TG.Script_Angelscript_ConstructionComponent_AS?
---@field upgrades fun(actor: any): TG.Script_Angelscript_UpgradesComponent?
---@field cooking fun(actor: any): TG.Script_Angelscript_MealCookingComponent?
---@field harvest fun(actor: any): TG.Script_Angelscript_NonDestructiveHarvestComponent?
---@field interaction fun(actor: any): TG.Script_Angelscript_InteractionProviderComponent?
---@field quests fun(actor: any): TG.Script_VallhundGame_OL_QuestProviderComponent?
---@field dialogue fun(actor: any): TG.Script_VallhundGame_OL_PlayerDialogueComponent?
---@field abilities fun(actor: any): TG.Script_VallhundGame_VallhundAbilitySystemComponent?
---@field combatStatuses fun(actor: any): TG.Script_Angelscript_CombatStatusesComponent?
---@field destructibleHealth fun(actor: any): TG.Script_Angelscript_DestructibleHealthComponent?
---@field movement fun(actor: any): TG.Script_VallhundGame_OL_BaseCharacterMovementComponent?
API.components = {}
local componentPaths = {
    backpack = "/Script/Angelscript.BackpackInventoryComponent",
    inventory = "/Script/VallhundGame.OL_InventoryComponent",
    equipment = "/Script/VallhundGame.OL_EquipmentComponent",
    crafting = "/Script/Angelscript.CraftingComponent",
    construction = "/Script/Angelscript.ConstructionComponent_AS",
    upgrades = "/Script/Angelscript.UpgradesComponent",
    cooking = "/Script/Angelscript.MealCookingComponent",
    harvest = "/Script/Angelscript.NonDestructiveHarvestComponent",
    interaction = "/Script/Angelscript.InteractionProviderComponent",
    quests = "/Script/VallhundGame.OL_QuestProviderComponent",
    dialogue = "/Script/VallhundGame.OL_PlayerDialogueComponent",
    abilities = "/Script/VallhundGame.VallhundAbilitySystemComponent",
    combatStatuses = "/Script/Angelscript.CombatStatusesComponent",
    destructibleHealth = "/Script/Angelscript.DestructibleHealthComponent",
    movement = "/Script/VallhundGame.OL_BaseCharacterMovementComponent"
}
for name, path in pairs(componentPaths) do
    API.components[name] = function(actor) return API.component(actor, path) end
end

API.inventory = {}
function API.inventory.summary(actor)
    local inventory = API.components.backpack(actor) or API.components.inventory(actor)
    if not inventory then return nil end
    return { count = inventory:GetItemCount(), weight = inventory:GetTotalWeight(), full = inventory:IsFull() }
end

API.crafting = {}
function API.crafting.process(station)
    local component = API.components.crafting(station)
    if component then return live(component.CraftingProcess) end
end

-- The crafting component is the receiver of the game's notification.
function API.crafting.onCrafted(callback)
    assert(type(callback) == "function", "expected a crafting callback")
    local path = "/Script/Angelscript.CraftingComponent:OnItemCrafted"
    local completion = API.resolve(path)
    if not completion then return nil, "Craft completion is unavailable" end
    local source = debug.getinfo(1, "S").source:gsub("\\", "/")
    local mods = assert(source:match("^@(.*/)[^/]+/TrollheimAPI/gameplay%.lua$"))
    local dll = mods .. "TrollheimRuntime/dlls/CraftEvents.dll"
    local subscribe, err = package.loadlib(dll, "Subscribe")
    if not subscribe then
        -- Use the UE4SS hook if the completion function supports it.
        local stop, reason = API.hook(path, function(context)
            local component = live(context:get())
            local station = component and live(component:GetOwner())
            if station then callback(station, component) end
        end)
        return stop, not stop and (tostring(err) .. ": " .. tostring(reason)) or nil
    end
    local pop, popError = package.loadlib(dll, "NextEvent")
    local close, closeError = package.loadlib(dll, "Unsubscribe")
    if not (pop and close) then return nil, popError or closeError end
    local id, reason = subscribe(completion:GetAddress())
    if not id then return nil, reason end
    local function release(lease)
        if lease.id then close(lease.id); lease.id = nil end
    end
    local lease = setmetatable({id=id}, {__gc=release})
    local timer
    local function stop()
        release(lease)
        if timer then CancelDelayedAction(timer); timer = nil end
    end
    local function drain()
        for _=1,64 do
            if not lease.id then return end
            local name, identity = pop(lease.id)
            if not name then assert(not identity, identity); return end
            local component = API.resolve(name)
            if component and component:GetAddress() == identity then
                local station = live(component:GetOwner())
                if station then callback(station, component) end
            end
        end
    end
    local ok, handle = pcall(LoopInGameThreadWithDelay, 50, function()
        local delivered, message = pcall(drain)
        if not delivered then
            stop()
            print("[TrollheimAPI] Craft subscriber stopped: " .. tostring(message) .. "\n")
        end
    end)
    if not ok then release(lease); return nil, tostring(handle) end
    timer = handle
    return stop
end

API.construction = {}
function API.construction.mode(builder)
    local component = API.components.construction(builder)
    if component then return live(component.CurrentConstructionMode) end
end

API.quests = {}
-- A false answer means the provider exists and dialogue will not progress a quest.
function API.quests.wouldTalkProgress(providerActor, world)
    local component = API.components.quests(providerActor)
    if component and live(world) then return component:WouldTalkProgressQuest(world) end
end

API.players = {}
-- Returns value snapshots. A replicated player can temporarily lack a relevant pawn.
function API.players.list(world)
    local result = {}
    if not live(world) then return result end
    local state = live(world.GameState)
    if not state then return result end
    state.PlayerArray:ForEach(function(_, entry)
        local player = live(entry:get())
        if player and not player.bIsABot then
            local row = { name = player:GetPlayerName():ToString() }
            local pawn = live(player:GetPawn())
            if pawn then
                local position = pawn:K2_GetActorLocation()
                row.position = { X = position.X, Y = position.Y, Z = position.Z }
            end
            result[#result + 1] = row
        end
    end)
    return result
end

API.map = {}
function API.map.manager(world, controller)
    if not live(world) then return nil end
    if live(controller) and core.sameObject(world, API.world(controller)) then
        local user = API.component(controller.PlayerState, "/Script/OLWorldMap.OL_MapUserComponent")
        local top = user and live(user:GetTopMap())
        if top then return top end
    end
    local state = live(world.GameState)
    if API.isA(state, "/Script/VallhundGame.VallhundGameState") then return live(state.MapManager) end
end

function API.map.project(world, location, controller)
    local manager = API.map.manager(world, controller)
    if manager and manager:IsGenerated() then
        local uv = manager:GetUVPositionFromWorldLocation(location)
        return { X = uv.X, Y = uv.Y }
    end
end

API.revel = {}
function API.revel.subsystem(world)
    return API.worldSubsystem(world, "/Script/VallhundGame.OL_RevelSubsystem")
end

API.time = {}
function API.time.subsystem(world)
    return API.worldSubsystem(world, "/Script/OLTimeOfDay.OL_TimeOfDaySubsystem")
end

function API.time.setPaused(world, paused)
    assert(type(paused) == "boolean", "expected true to pause or false to resume")
    local state = live(world) and live(world.GameState)
    if not state or not state:HasAuthority() then return false, "Host world required" end
    local clock = API.time.subsystem(world)
    if not clock then return false, "Time of day subsystem unavailable" end
    if paused then clock:PauseTime() else clock:ResumeTime() end
    return true
end

return API
