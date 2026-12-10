---@meta
do
--- /Script/OLCommonMultiplayer.EOL_ReplicationState
---@class TG.Script_OLCommonMultiplayer_EOL_ReplicationState
---@field Replicates integer
---@field DoNotReplicate integer
---@field EOL_ReplicationState_MAX integer
local declaration = {}
end

do
--- /Script/OLCommonMultiplayer.OL_GameStateSubsystem
---@class TG.Script_OLCommonMultiplayer_OL_GameStateSubsystem
---@field GetLocalRole fun(self: TG.Script_OLCommonMultiplayer_OL_GameStateSubsystem): integer
---@field HasAuthority fun(self: TG.Script_OLCommonMultiplayer_OL_GameStateSubsystem): boolean
---@field K2_GetGameState fun(self: TG.Script_OLCommonMultiplayer_OL_GameStateSubsystem): any
---@field ReceiveBeginPlay fun(self: TG.Script_OLCommonMultiplayer_OL_GameStateSubsystem)
---@field ReceiveEndPlay fun(self: TG.Script_OLCommonMultiplayer_OL_GameStateSubsystem, EndPlayReason: integer)
local declaration = {}
end

do
--- /Script/OLCommonMultiplayer.OL_ObjectReplicationManager
---@class TG.Script_OLCommonMultiplayer_OL_ObjectReplicationManager
---@field RegisterReplicatedObject fun(self: TG.Script_OLCommonMultiplayer_OL_ObjectReplicationManager, ObjectToRegister: TG.Script_OLCommonMultiplayer_OL_ReplicatedObject, NetCondition: integer): boolean
---@field UnregisterReplicatedObject fun(self: TG.Script_OLCommonMultiplayer_OL_ObjectReplicationManager, ObjectToUnregister: TG.Script_OLCommonMultiplayer_OL_ReplicatedObject, bDestroyObject: boolean): boolean
local declaration = {}
end

do
--- /Script/OLCommonMultiplayer.OL_ReplicatedObject
---@class TG.Script_OLCommonMultiplayer_OL_ReplicatedObject
---@field ReplicationState integer
---@field DestroyObject fun(self: TG.Script_OLCommonMultiplayer_OL_ReplicatedObject)
---@field GetOwningActor fun(self: TG.Script_OLCommonMultiplayer_OL_ReplicatedObject): any
---@field OnDestroyed fun(self: TG.Script_OLCommonMultiplayer_OL_ReplicatedObject)
local declaration = {}
end

do
--- /Script/OLCommonMultiplayer.OL_SubsystemActor
---@class TG.Script_OLCommonMultiplayer_OL_SubsystemActor
local declaration = {}
end

do
--- /Script/OLCommonMultiplayer.OL_SubsystemBackedByRepActor
---@class TG.Script_OLCommonMultiplayer_OL_SubsystemBackedByRepActor
---@field GetActor fun(self: TG.Script_OLCommonMultiplayer_OL_SubsystemBackedByRepActor): any
---@field GetWeakActor fun(self: TG.Script_OLCommonMultiplayer_OL_SubsystemBackedByRepActor): any
local declaration = {}
end
