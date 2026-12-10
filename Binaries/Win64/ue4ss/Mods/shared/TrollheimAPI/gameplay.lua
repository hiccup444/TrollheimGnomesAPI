local core = require("TrollheimAPI.core")
local API, live = require("TrollheimAPI.lifecycle"), core.live

---@class TrollheimBackpack : TG.Script_VallhundGame_OL_InventoryComponent, TG.Script_Angelscript_BackpackInventoryComponent

---@class TrollheimComponents
---@field backpack fun(actor: any): TrollheimBackpack?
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
---@class TrollheimInventorySummary
---@field count integer
---@field weight integer
---@field full boolean

---@return TrollheimInventorySummary?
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
---@param callback TrollheimCraftCallback
---@return fun()? stop
---@return string? error
function API.crafting.onCrafted(callback)
    return require("TrollheimAPI.events").onCrafted(callback)
end

API.construction = {}
function API.construction.mode(builder)
    local component = API.components.construction(builder)
    if component then return live(component.CurrentConstructionMode) end
end

API.quests = {}
---@class TrollheimTrackedQuest
---@field tag string Quest gameplay tag.
---@field title? string Display title from the game's quest asset.
---@field active? boolean
---@field completed? boolean
---@field readyForTurnIn? boolean

---@class TrollheimQuestSnapshot
---@field tracked? TrollheimTrackedQuest The quest selected in the journal.

---@param world any
---@return TrollheimQuestSnapshot? snapshot
function API.quests.snapshot(world)
    if not live(world) then return nil end
    local worlds = core.definition("/Script/VallhundGame.Default__OL_WorldFunctionLibrary")
    if not worlds or not worlds:IsInMainLevel(world) then return nil end
    local subsystem = API.worldSubsystem(world, "/Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystem")
    if not subsystem or not subsystem.bQuestsLoaded then return nil end
    local state
    if not subsystem.bInitialized then
        -- Guest subsystems receive quest state without setting the host initialization flag.
        state = live(subsystem:GetQuestReplicationActor(world))
        if not state then return nil end
    end
    local tag = subsystem:GetCurrentlyTrackedQuest()
    local name = tag.TagName:ToString()
    if name == "None" or name == "" then return {} end
    local quest = {tag=name}
    local asset = live(subsystem:GetQuestAssetByTag(tag))
    if asset then
        local title = asset:GetQuestName():ToString()
        if title ~= "" then quest.title = title end
    end
    state = state or live(subsystem:GetQuestReplicationActor(world))
    if state then
        quest.active = state:IsQuestActive(tag)
        quest.completed = state:IsQuestCompleted(tag)
        quest.readyForTurnIn = state:IsQuestReadyForTurnIn(tag)
    end
    return {tracked=quest}
end

-- A false answer means the provider exists and dialogue will not progress a quest.
function API.quests.wouldTalkProgress(providerActor, world)
    local component = API.components.quests(providerActor)
    if component and live(world) then return component:WouldTalkProgressQuest(world) end
end

local roster = require("TrollheimAPI.roster")
API.players = {}
---@class TrollheimPartyMember
---@field name string Display name in the roster sample.
---@field id? integer Session-local ID when unique in that roster.
---@field isLocal? boolean Whether a local controller owned this player state, when known.

---@class TrollheimPartyPlayer : TrollheimPartyMember
---@field position? {X:number, Y:number, Z:number}
---@field characterName? string Gnome name when mapMarkers is requested.
---@field markerId? integer Active world-map marker handle when available.

-- A remote player can have a replicated state before their pawn is relevant.
local function playerRows(world, options)
    local visit
    if options and options.mapMarkers and live(world) then
        local identity=API.worldSubsystem(world,"/Script/VallhundGame.OL_VaesenIdentitySubsystem")
        visit=function(player,row,pawn)
            local character=identity and live(identity:FindPlayerIdentity(player))
            if character then row.characterName=character:GetDisplayName():ToString() end
            local marker=pawn and API.component(pawn,"/Script/OLWorldMap.OL_MarkerRegistrarComponent")
            if marker then row.markerId=marker:GetActiveHandle().ID end
        end
    end
    local rows = roster(world,visit)
    return rows
end

-- Callers opting into bounded staleness share a copied roster across UE4SS Lua states.
local rosterWorld,rosterState
---@param options? {mapMarkers?: boolean, maxAgeMs?: number}
---@return TrollheimPartyPlayer[]
function API.players.list(world, options)
    local age=options and options.maxAgeMs
    local gs=age and live(world) and live(world.GameState)
    if not gs or type(age)~="number" or age<=0 or not ModRef then return playerRows(world,options) end
    local key="TrollheimAPI/roster/"..(options.mapMarkers and "map" or "players")
    local identity=world:GetAddress().."/"..gs:GetAddress()
    local changed=rosterWorld and (not core.weakMatches(rosterWorld,world) or not core.weakMatches(rosterState,gs))
    if changed or not rosterWorld then
        rosterWorld,rosterState=core.weakObject(world),core.weakObject(gs)
    end
    if not rosterWorld or not rosterState then return playerRows(world,options) end
    local json=require("TrollheimAPI.world_json")
    local now=os.clock()
    local ok,wire=pcall(ModRef.GetSharedVariable,ModRef,key)
    if ok and not changed and type(wire)=="string" then
        local owner,time,body=wire:match("^(%S+) (%S+) (.*)$")
        local stamp=tonumber(time)
        if owner==identity and stamp and now>=stamp and (now-stamp)*1000<math.min(age,1000) then
            local decoded,rows=pcall(json.decode,body)
            if decoded and type(rows)=="table" then return rows end
        end
    end
    local rows=playerRows(world,options)
    local encoded,body=pcall(json.encode,rows)
    if encoded then pcall(ModRef.SetSharedVariable,ModRef,key,identity.." "..now.." "..body) end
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
