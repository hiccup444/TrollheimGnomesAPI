local core = require("TrollheimAPI.core")
local API, live = require("TrollheimAPI.lifecycle"), core.live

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

-- Keep the crafting helper and the events module on the same subscription.
function API.crafting.onCrafted(callback)
    return require("TrollheimAPI.events").onCrafted(callback)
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

local roster = require("TrollheimAPI.roster")
API.players = {}
-- A remote player can have a replicated state before their pawn is relevant.
function API.players.list(world)
    local rows = roster(world)
    return rows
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

---@class TrollheimTimeOfDay
---@field fraction number Progress through the day, from 0 at midnight to just below 1.
---@field daysPassed integer Number of days elapsed in this world.
---@field dayLengthSeconds number Length of a full day at normal game speed.
---@return TrollheimTimeOfDay?
function API.time.snapshot(world)
    local subsystem = API.time.subsystem(world)
    local clock = subsystem and live(subsystem:GetActor())
    if not clock or not clock.HasTimeStarted then return nil end
    local time = clock:GetGameTimeOfDay()
    if time.DayLengthInSeconds <= 0 then return nil end
    return {fraction=time.CurrentTime % 1, daysPassed=time.DaysPassed, dayLengthSeconds=time.DayLengthInSeconds}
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
