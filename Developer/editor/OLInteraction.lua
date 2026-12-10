---@meta
do
--- /Script/OLInteraction.CollisionSnapshot
---@class TG.Script_OLInteraction_CollisionSnapshot
local declaration = {}
end

do
--- /Script/OLInteraction.CollisionSnapshots
---@class TG.Script_OLInteraction_CollisionSnapshots
local declaration = {}
end

do
--- /Script/OLInteraction.InstancedMeshInteractableData
---@class TG.Script_OLInteraction_InstancedMeshInteractableData
---@field Actor any
---@field MeshInstancedSnapshots TG.Script_OLInteraction_MeshInstancedSnapshots
local declaration = {}
end

do
--- /Script/OLInteraction.InteractableCollisionSettings
---@class TG.Script_OLInteraction_InteractableCollisionSettings
---@field CollisionChannel integer
local declaration = {}
end

do
--- /Script/OLInteraction.MeshInstancedSnapshots
---@class TG.Script_OLInteraction_MeshInstancedSnapshots
---@field Indices any
---@field InteractableFoliage any
local declaration = {}
end

do
--- /Script/OLInteraction.OL_InteractableFoliage
---@class TG.Script_OLInteraction_OL_InteractableFoliage
---@field Index integer
---@field InstancedStaticMeshComponent any
---@field MeshComponent any
---@field GetComponentAndIndex fun(self: TG.Script_OLInteraction_OL_InteractableFoliage, OutComponent: any, OutIndex: integer)
---@field GetMesh fun(self: TG.Script_OLInteraction_OL_InteractableFoliage): any
local declaration = {}
end

do
--- /Script/OLInteraction.OL_InteractableFoliageActorPool
---@class TG.Script_OLInteraction_OL_InteractableFoliageActorPool
---@field Pool any
local declaration = {}
end

do
--- /Script/OLInteraction.OL_InteractionSubsystem
---@class TG.Script_OLInteraction_OL_InteractionSubsystem
---@field ActorCollisions any
---@field ActorPool TG.Script_OLInteraction_OL_InteractableFoliageActorPool
---@field MeshInstanceCollisions any
---@field ApplyCollisionToActor fun(self: TG.Script_OLInteraction_OL_InteractionSubsystem, InActorsToApplyCollisionTo: any, CollisionSettings: TG.Script_OLInteraction_InteractableCollisionSettings)
---@field ApplyCollisionToFoliage fun(self: TG.Script_OLInteraction_OL_InteractionSubsystem, MeshInstancedSnapshots: any, CollisionSettings: TG.Script_OLInteraction_InteractableCollisionSettings)
---@field FilterTraceResultByValidSnapshots fun(self: TG.Script_OLInteraction_OL_InteractionSubsystem, InOutHitResult: any)
---@field GetActorsWithEnabledCollision fun(self: TG.Script_OLInteraction_OL_InteractionSubsystem): any
local declaration = {}
end

do
--- /Script/OLInteraction.PooledFoliageActors
---@class TG.Script_OLInteraction_PooledFoliageActors
---@field Actors any
local declaration = {}
end

do
--- /Script/OLInteraction.SnapshotCollisionConfig
---@class TG.Script_OLInteraction_SnapshotCollisionConfig
local declaration = {}
end
