---@meta
do
--- /Script/OLDataCoordinator.EOL_DataCoordinatorEventType
---@class TG.Script_OLDataCoordinator_EOL_DataCoordinatorEventType
---@field Added integer
---@field Updated integer
---@field Removed integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDataCoordinator.OL_DataCoordinatorActor
---@class TG.Script_OLDataCoordinator_OL_DataCoordinatorActor
---@field Data TG.Script_OLDataCoordinator_OL_DataCoordinatorDataArray
---@field DataType any
---@field DataTypeStruct any
local declaration = {}
end

do
--- /Script/OLDataCoordinator.OL_DataCoordinatorDataArray
---@class TG.Script_OLDataCoordinator_OL_DataCoordinatorDataArray
---@field CoordinatorActor TG.Script_OLDataCoordinator_OL_DataCoordinatorActor
---@field Items any
local declaration = {}
end

do
--- /Script/OLDataCoordinator.OL_DataCoordinatorEntityData
---@class TG.Script_OLDataCoordinator_OL_DataCoordinatorEntityData
---@field Data any
---@field ID any
local declaration = {}
end

do
--- /Script/OLDataCoordinator.OL_DataCoordinatorEntityEvents
---@class TG.Script_OLDataCoordinator_OL_DataCoordinatorEntityEvents
---@field DynamicCallback any
---@field ID any
local declaration = {}
end

do
--- /Script/OLDataCoordinator.OL_DataCoordinatorSubsystem
---@class TG.Script_OLDataCoordinator_OL_DataCoordinatorSubsystem
---@field DataCoordinators any
---@field GetEntityData fun(self: TG.Script_OLDataCoordinator_OL_DataCoordinatorSubsystem, DataType: any, Entity: any): any
---@field RegisterEntityEvent fun(self: TG.Script_OLDataCoordinator_OL_DataCoordinatorSubsystem, DataType: any, Entity: any, Delegate: any)
---@field RemoveEntity fun(self: TG.Script_OLDataCoordinator_OL_DataCoordinatorSubsystem, DataType: any, Entity: any)
---@field SetEntityData fun(self: TG.Script_OLDataCoordinator_OL_DataCoordinatorSubsystem, DataType: any, Entity: any, Data: any)
---@field UnregisterEntityEvent fun(self: TG.Script_OLDataCoordinator_OL_DataCoordinatorSubsystem, DataType: any, Entity: any, Delegate: any)
local declaration = {}
end
