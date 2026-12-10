local diag = require("TrollheimAPI.diagnostics")
local helpers = require("UEHelpers")
local API = {}
local cache = {}

-- Only reflected definitions are cached. Worlds, actors and components change during travel.
local function live(object)
    if object and object:IsValid() then return object end
end

---@param path string Full Unreal object path, including the /Script/ or /Game/ prefix.
function API.resolve(path)
    assert(type(path) == "string" and path:sub(1, 1) == "/", "expected a full Unreal object path")
    return live(StaticFindObject(path))
end

local function definition(path)
    -- Blueprint classes can unload and be replaced during travel.
    if path:sub(1, 8) ~= "/Script/" then return API.resolve(path) end
    local object = live(cache[path])
    diag.count("reflection", object and "hits" or "misses")
    if not object then
        object = API.resolve(path)
        cache[path] = object
    end
    return object
end

function API.isA(object, classPath)
    local class = definition(classPath)
    return live(object) ~= nil and class ~= nil and object:IsA(class)
end

-- Supply an actor or other world context for server-side gameplay.
function API.world(context)
    if context == nil then context = helpers.GetGameViewportClient() end
    if live(context) then return live(context:GetWorld()) end
end

function API.controller(world, index)
    world = world or API.world()
    local statics = definition("/Script/Engine.Default__GameplayStatics")
    if live(world) and statics then return live(statics:GetPlayerController(world, index or 0)) end
end

function API.pawn(controller)
    if live(controller) then return live(controller:K2_GetPawn()) end
end

function API.component(actor, classPath)
    if not live(actor) then return nil end
    local class = definition(classPath)
    if class then return live(actor:GetComponentByClass(class)) end
end

function API.worldSubsystem(world, classPath)
    if not live(world) then return nil end
    local class = definition(classPath)
    local lib = definition("/Script/Engine.Default__SubsystemBlueprintLibrary")
    if class and lib then return live(lib:GetWorldSubsystem(world, class)) end
end

API.assets = {}
-- Takes the asset path, for example /Game/UI/WBP_Panel.WBP_Panel, without a _C suffix.
function API.assets.blueprintClass(assetPath)
    assert(type(assetPath) == "string" and assetPath:match("^/[^:]+%.[^/.:]+$"),
        "expected a Blueprint asset path with its object name")
    local path = assetPath .. "_C"
    local class = definition(path)
    if class then return class end
    LoadAsset(assetPath)
    return definition(path)
end

-- Compare objects borrowed in the same game-thread call.
local function sameObject(previous, current)
    if not previous or not current then return previous == nil and current == nil end
    return live(previous) ~= nil and previous:GetAddress() == current:GetAddress()
end

-- The weak pointer keeps the engine's serial number across garbage collection.
local function weakMatches(ref, object)
    return ref and object and sameObject(ref:Get(), object) or false
end

local function weakObject(object)
    local kismet = definition("/Script/Engine.Default__KismetSystemLibrary")
    if kismet and live(object) then
        local ref = kismet:Conv_ObjectToSoftObjectReference(object):GetWeakPtr()
        if weakMatches(ref, object) then return ref end
    end
end

-- Carry the engine's weak identity across samples. A new actor can reuse the
-- old address before the next sample, even if the previous raw wrapper looks valid.
local function trackObject(previous, object)
    if weakMatches(previous, object) then return previous, false end
    if object then return weakObject(object), true end
    return nil, previous ~= nil
end

return {api=API, live=live, definition=definition, sameObject=sameObject,
        weakObject=weakObject, weakMatches=weakMatches, trackObject=trackObject}
