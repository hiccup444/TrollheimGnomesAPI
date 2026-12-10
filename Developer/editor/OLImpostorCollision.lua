---@meta
do
--- /Script/OLImpostorCollision.OL_HitProcessor
---@class TG.Script_OLImpostorCollision_OL_HitProcessor
---@field ProcessorClass any
local declaration = {}
end

do
--- /Script/OLImpostorCollision.OL_ImpostorCollisionActor
---@class TG.Script_OLImpostorCollision_OL_ImpostorCollisionActor
---@field InstanceIndex integer
---@field OwnerObject any
local declaration = {}
end

do
--- /Script/OLImpostorCollision.OL_ImpostorCollisionSettings
---@class TG.Script_OLImpostorCollision_OL_ImpostorCollisionSettings
---@field ActorPoolStartCount integer
local declaration = {}
end

do
--- /Script/OLImpostorCollision.OL_ImpostorCollisionSubsystem
---@class TG.Script_OLImpostorCollision_OL_ImpostorCollisionSubsystem
---@field GridQuerySubsystem TG.Script_OLGridQuery_OL_GridQuerySubsystem
---@field QueryAndLockImpostorCollision fun(self: TG.Script_OLImpostorCollision_OL_ImpostorCollisionSubsystem, TraceLocation: any, QueryRadius: number, GridsToQuery: any, OutImpostorHandles: any)
---@field UnlockImpostorCollisions fun(self: TG.Script_OLImpostorCollision_OL_ImpostorCollisionSubsystem, OutImpostorHandles: any)
local declaration = {}
end

do
--- /Script/OLImpostorCollision.OL_ImpostorHandle
---@class TG.Script_OLImpostorCollision_OL_ImpostorHandle
local declaration = {}
end

do
--- /Script/OLImpostorCollision.OL_ImpostorPool
---@class TG.Script_OLImpostorCollision_OL_ImpostorPool
---@field AvailableActors any
---@field ReservedActors any
local declaration = {}
end

do
--- /Script/OLImpostorCollision.OL_PooledObject
---@class TG.Script_OLImpostorCollision_OL_PooledObject
---@field PooledActor TG.Script_OLImpostorCollision_OL_ImpostorCollisionActor
local declaration = {}
end
