---@meta
do
--- /Script/OLCallbackSystem.OL_CallbackObjectAngelscriptBase
---@class TG.Script_OLCallbackSystem_OL_CallbackObjectAngelscriptBase: TG.Script_OLCallbackSystem_OL_CallbackObjectTriggerBase
---@field K2_DescribeCallback fun(self: TG.Script_OLCallbackSystem_OL_CallbackObjectAngelscriptBase, WorldContext: any): any
---@field K2_GetPayloadCategory fun(self: TG.Script_OLCallbackSystem_OL_CallbackObjectAngelscriptBase): any
---@field K2_GetPayloadType fun(self: TG.Script_OLCallbackSystem_OL_CallbackObjectAngelscriptBase): any
---@field K2_ProcessCallback fun(self: TG.Script_OLCallbackSystem_OL_CallbackObjectAngelscriptBase, WorldContext: any, Payload: any): boolean
---@field K2_Validate fun(self: TG.Script_OLCallbackSystem_OL_CallbackObjectAngelscriptBase, ValidationContext: TG.Script_OLUtils_OL_ValidationContext)
local declaration = {}
end

do
--- /Script/OLCallbackSystem.OL_CallbackObjectInterface
---@class TG.Script_OLCallbackSystem_OL_CallbackObjectInterface
local declaration = {}
end

do
--- /Script/OLCallbackSystem.OL_CallbackObjectTriggerBase
---@class TG.Script_OLCallbackSystem_OL_CallbackObjectTriggerBase
local declaration = {}
end

do
--- /Script/OLCallbackSystem.OL_CallbackSubsystem
---@class TG.Script_OLCallbackSystem_OL_CallbackSubsystem
---@field CallbackTypes any
---@field K2_Callbacks any
---@field EmitCallback fun(self: TG.Script_OLCallbackSystem_OL_CallbackSubsystem, Category: any, Payload: any)
---@field Get fun(self: TG.Script_OLCallbackSystem_OL_CallbackSubsystem, WorldContextObject: any): TG.Script_OLCallbackSystem_OL_CallbackSubsystem
---@field RegisterCallback fun(self: TG.Script_OLCallbackSystem_OL_CallbackSubsystem, Category: any, Type: any, CallbackDelegate: any): boolean
---@field UnregisterCallback fun(self: TG.Script_OLCallbackSystem_OL_CallbackSubsystem, Category: any, CallbackDelegate: any)
local declaration = {}
end

do
--- /Script/OLCallbackSystem.OL_CallbackSubsystemDebugPayloadType
---@class TG.Script_OLCallbackSystem_OL_CallbackSubsystemDebugPayloadType: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field Message string
local declaration = {}
end

do
--- /Script/OLCallbackSystem.OL_CallbackSubsystemPayloadType
---@class TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field PlayerContext any
local declaration = {}
end
