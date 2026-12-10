---@meta
do
--- /Script/OLPersistentReferences.EOL_ReferenceStatus
---@class TG.Script_OLPersistentReferences_EOL_ReferenceStatus
---@field Empty integer
---@field Unavailable integer
---@field Initializing integer
---@field TypeMismatch integer
---@field MissingComponent integer
---@field AmbiguousComponent integer
---@field Available integer
---@field Removed integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLPersistentReferences.OL_PersistentReference
---@class TG.Script_OLPersistentReferences_OL_PersistentReference
---@field ID any
local declaration = {}
end

do
--- /Script/OLPersistentReferences.OL_ReferenceBinding
---@class TG.Script_OLPersistentReferences_OL_ReferenceBinding
---@field Generation integer
---@field ID any
local declaration = {}
end

do
--- /Script/OLPersistentReferences.OL_ReferenceConsumerLifetimeComponent
---@class TG.Script_OLPersistentReferences_OL_ReferenceConsumerLifetimeComponent
local declaration = {}
end

do
--- /Script/OLPersistentReferences.OL_ReferenceObservation
---@class TG.Script_OLPersistentReferences_OL_ReferenceObservation
---@field ComponentType any
---@field ExpectedType any
---@field OnChanged any
---@field GetStatus fun(self: TG.Script_OLPersistentReferences_OL_ReferenceObservation): integer
---@field IsActive fun(self: TG.Script_OLPersistentReferences_OL_ReferenceObservation): boolean
---@field OnConsumerEndPlay fun(self: TG.Script_OLPersistentReferences_OL_ReferenceObservation, Actor: any, Reason: integer)
---@field Stop fun(self: TG.Script_OLPersistentReferences_OL_ReferenceObservation)
local declaration = {}
end

do
--- /Script/OLPersistentReferences.OL_ReferenceSubsystem
---@class TG.Script_OLPersistentReferences_OL_ReferenceSubsystem
---@field BeginBinding fun(self: TG.Script_OLPersistentReferences_OL_ReferenceSubsystem, Object: any, Identity: any): TG.Script_OLPersistentReferences_OL_ReferenceBinding
---@field BeginSavedBinding fun(self: TG.Script_OLPersistentReferences_OL_ReferenceSubsystem, Object: any): TG.Script_OLPersistentReferences_OL_ReferenceBinding
---@field OnActorEndPlay fun(self: TG.Script_OLPersistentReferences_OL_ReferenceSubsystem, Actor: any, Reason: integer)
---@field Publish fun(self: TG.Script_OLPersistentReferences_OL_ReferenceSubsystem, Binding: TG.Script_OLPersistentReferences_OL_ReferenceBinding): boolean
---@field RemovePermanently fun(self: TG.Script_OLPersistentReferences_OL_ReferenceSubsystem, Binding: TG.Script_OLPersistentReferences_OL_ReferenceBinding): boolean
---@field Withdraw fun(self: TG.Script_OLPersistentReferences_OL_ReferenceSubsystem, Binding: TG.Script_OLPersistentReferences_OL_ReferenceBinding): boolean
local declaration = {}
end
