---@meta
do
--- /Script/OLBehaviorTree.BtActivationToken
---@class TG.Script_OLBehaviorTree_BtActivationToken
---@field Activation integer
---@field Instance any
---@field Occurrence integer
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtActorArg
---@class TG.Script_OLBehaviorTree_BtActorArg
---@field Provider TG.Script_OLBehaviorTree_BtActorProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtActorProvider
---@class TG.Script_OLBehaviorTree_BtActorProvider: TG.Script_OLBehaviorTree_BtProvider
---@field ConstantValue any
---@field Evaluate fun(self: TG.Script_OLBehaviorTree_BtActorProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Read fun(self: TG.Script_OLBehaviorTree_BtActorProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtActorSlot
---@class TG.Script_OLBehaviorTree_BtActorSlot: TG.Script_OLBehaviorTree_BtActorProvider
---@field Clear fun(self: TG.Script_OLBehaviorTree_BtActorSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext): boolean
---@field EvaluateWrite fun(self: TG.Script_OLBehaviorTree_BtActorSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Write fun(self: TG.Script_OLBehaviorTree_BtActorSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtBoolArg
---@class TG.Script_OLBehaviorTree_BtBoolArg
---@field Provider TG.Script_OLBehaviorTree_BtBoolProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtBoolProvider
---@class TG.Script_OLBehaviorTree_BtBoolProvider: TG.Script_OLBehaviorTree_BtProvider
---@field ConstantValue boolean
---@field Evaluate fun(self: TG.Script_OLBehaviorTree_BtBoolProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: boolean): boolean
---@field Read fun(self: TG.Script_OLBehaviorTree_BtBoolProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: boolean): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtBoolSlot
---@class TG.Script_OLBehaviorTree_BtBoolSlot: TG.Script_OLBehaviorTree_BtBoolProvider
---@field EvaluateWrite fun(self: TG.Script_OLBehaviorTree_BtBoolSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: boolean): boolean
---@field Write fun(self: TG.Script_OLBehaviorTree_BtBoolSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: boolean): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtClassArg
---@class TG.Script_OLBehaviorTree_BtClassArg
---@field Provider TG.Script_OLBehaviorTree_BtClassProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtClassProvider
---@class TG.Script_OLBehaviorTree_BtClassProvider: TG.Script_OLBehaviorTree_BtProvider
---@field ConstantValue any
---@field Evaluate fun(self: TG.Script_OLBehaviorTree_BtClassProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Read fun(self: TG.Script_OLBehaviorTree_BtClassProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtClassSlot
---@class TG.Script_OLBehaviorTree_BtClassSlot: TG.Script_OLBehaviorTree_BtClassProvider
---@field EvaluateWrite fun(self: TG.Script_OLBehaviorTree_BtClassSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Write fun(self: TG.Script_OLBehaviorTree_BtClassSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtContext
---@class TG.Script_OLBehaviorTree_BtContext
---@field Data any
---@field DeltaTime number
---@field Owner any
---@field RuntimeOwner any
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtContextFactory
---@class TG.Script_OLBehaviorTree_BtContextFactory
---@field CreateContext fun(self: TG.Script_OLBehaviorTree_BtContextFactory, Owner: any, Error: string): TG.Script_OLBehaviorTree_BtContext
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl
---@class TG.Script_OLBehaviorTree_BtControl: TG.Script_OLBehaviorTree_BtRuntimeNode
---@field MaxChildren integer
---@field MinChildren integer
---@field bConcurrentChildren boolean
---@field CheckStatus fun(self: TG.Script_OLBehaviorTree_BtControl): integer
---@field ClaimResource fun(self: TG.Script_OLBehaviorTree_BtControl, Resource: any): boolean
---@field DrawRandom fun(self: TG.Script_OLBehaviorTree_BtControl): number
---@field EvaluateChild fun(self: TG.Script_OLBehaviorTree_BtControl, Child: integer, bAllowWork: boolean): integer
---@field EvaluateChildren fun(self: TG.Script_OLBehaviorTree_BtControl, bAllowWork: boolean): integer
---@field GetChildCount fun(self: TG.Script_OLBehaviorTree_BtControl): integer
---@field GetChildDeclaration fun(self: TG.Script_OLBehaviorTree_BtControl, Child: integer): TG.Script_OLBehaviorTree_BtNodeDefinition
---@field GetChildInputs fun(self: TG.Script_OLBehaviorTree_BtControl, Child: integer): TG.Script_OLBehaviorTree_BtProviderContext
---@field GetChildPhase fun(self: TG.Script_OLBehaviorTree_BtControl, Child: integer): integer
---@field GetChildResult fun(self: TG.Script_OLBehaviorTree_BtControl, Child: integer): integer
---@field GetGameTime fun(self: TG.Script_OLBehaviorTree_BtControl): number
---@field GetTickNumber fun(self: TG.Script_OLBehaviorTree_BtControl): integer
---@field IsChildActive fun(self: TG.Script_OLBehaviorTree_BtControl, Child: integer): boolean
---@field IsChildProtected fun(self: TG.Script_OLBehaviorTree_BtControl, Child: integer): boolean
---@field ProbeChild fun(self: TG.Script_OLBehaviorTree_BtControl, Child: integer): boolean
---@field ProbeChildren fun(self: TG.Script_OLBehaviorTree_BtControl): boolean
---@field ResetChild fun(self: TG.Script_OLBehaviorTree_BtControl, Child: integer): boolean
---@field TraceDecision fun(self: TG.Script_OLBehaviorTree_BtControl, Kind: integer, Detail: string, Result: integer)
---@field TryCancelChild fun(self: TG.Script_OLBehaviorTree_BtControl, Child: integer): boolean
---@field WasCancelled fun(self: TG.Script_OLBehaviorTree_BtControl): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_CooldownAfterCompletion
---@class TG.Script_OLBehaviorTree_BtControl_CooldownAfterCompletion: TG.Script_OLBehaviorTree_BtControl_Duration
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Decorator
---@class TG.Script_OLBehaviorTree_BtControl_Decorator: TG.Script_OLBehaviorTree_BtControl
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Duration
---@class TG.Script_OLBehaviorTree_BtControl_Duration: TG.Script_OLBehaviorTree_BtControl_Decorator
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Every
---@class TG.Script_OLBehaviorTree_BtControl_Every: TG.Script_OLBehaviorTree_BtControl_Duration
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_ForceFailure
---@class TG.Script_OLBehaviorTree_BtControl_ForceFailure: TG.Script_OLBehaviorTree_BtControl_Decorator
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_ForceSuccess
---@class TG.Script_OLBehaviorTree_BtControl_ForceSuccess: TG.Script_OLBehaviorTree_BtControl_Decorator
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_MainWithCompanions
---@class TG.Script_OLBehaviorTree_BtControl_MainWithCompanions: TG.Script_OLBehaviorTree_BtControl
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_ParallelAll
---@class TG.Script_OLBehaviorTree_BtControl_ParallelAll: TG.Script_OLBehaviorTree_BtControl
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Random
---@class TG.Script_OLBehaviorTree_BtControl_Random: TG.Script_OLBehaviorTree_BtControl
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Recover
---@class TG.Script_OLBehaviorTree_BtControl_Recover: TG.Script_OLBehaviorTree_BtControl
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Repeat
---@class TG.Script_OLBehaviorTree_BtControl_Repeat: TG.Script_OLBehaviorTree_BtControl_Decorator
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Resource
---@class TG.Script_OLBehaviorTree_BtControl_Resource: TG.Script_OLBehaviorTree_BtControl_Decorator
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Retry
---@class TG.Script_OLBehaviorTree_BtControl_Retry: TG.Script_OLBehaviorTree_BtControl_Repeat
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Selector
---@class TG.Script_OLBehaviorTree_BtControl_Selector: TG.Script_OLBehaviorTree_BtControl
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Sequence
---@class TG.Script_OLBehaviorTree_BtControl_Sequence: TG.Script_OLBehaviorTree_BtControl
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Services
---@class TG.Script_OLBehaviorTree_BtControl_Services: TG.Script_OLBehaviorTree_BtControl
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Timeout
---@class TG.Script_OLBehaviorTree_BtControl_Timeout: TG.Script_OLBehaviorTree_BtControl_Duration
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_Wait
---@class TG.Script_OLBehaviorTree_BtControl_Wait: TG.Script_OLBehaviorTree_BtControl_Duration
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtControl_WeightedRandom
---@class TG.Script_OLBehaviorTree_BtControl_WeightedRandom: TG.Script_OLBehaviorTree_BtControl_Random
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtCurrentLocationProvider
---@class TG.Script_OLBehaviorTree_BtCurrentLocationProvider: TG.Script_OLBehaviorTree_BtVectorProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtDebugNode
---@class TG.Script_OLBehaviorTree_BtDebugNode
---@field Activation integer
---@field Bindings string
---@field CancellationAge number
---@field ClassPath string
---@field Decisions any
---@field ExitReason integer
---@field Index integer
---@field Label string
---@field Observations any
---@field Parent integer
---@field Path string
---@field Phase integer
---@field ProtectionReason string
---@field Resource string
---@field Result integer
---@field Scope integer
---@field SourceFile string
---@field SourceLine integer
---@field Values any
---@field WorkMilliseconds number
---@field bAwaitingAcknowledgement boolean
---@field bProtected boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtDebugSnapshot
---@class TG.Script_OLBehaviorTree_BtDebugSnapshot
---@field ComponentName string
---@field DefinitionVersion any
---@field DroppedEvents integer
---@field DroppedNodes integer
---@field DroppedValues integer
---@field Error string
---@field Events any
---@field GameTime number
---@field Instance any
---@field Nodes any
---@field OwnerName string
---@field Revision integer
---@field SchemaVersion integer
---@field SnapshotMilliseconds number
---@field State integer
---@field TickMilliseconds number
---@field TickNumber integer
---@field TotalNodes integer
---@field WorldName string
---@field bCapturedValues boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtDebugValue
---@class TG.Script_OLBehaviorTree_BtDebugValue
---@field Activation integer
---@field Deadline number
---@field Duration number
---@field Name string
---@field SampleTick integer
---@field SampleTime number
---@field Value string
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtDefinition
---@class TG.Script_OLBehaviorTree_BtDefinition
---@field GlobalOccurrences any
---@field LastError string
---@field Occurrences any
---@field Version any
---@field bCompiled boolean
---@field Compile fun(self: TG.Script_OLBehaviorTree_BtDefinition, Root: TG.Script_OLBehaviorTree_BtNodeDefinition): boolean
---@field CompileWithGlobals fun(self: TG.Script_OLBehaviorTree_BtDefinition, Root: TG.Script_OLBehaviorTree_BtNodeDefinition, Globals: any): boolean
---@field GetGlobalOccurrences fun(self: TG.Script_OLBehaviorTree_BtDefinition): any
---@field GetLastError fun(self: TG.Script_OLBehaviorTree_BtDefinition): string
---@field GetOccurrenceCount fun(self: TG.Script_OLBehaviorTree_BtDefinition): integer
---@field GetOccurrenceDefinition fun(self: TG.Script_OLBehaviorTree_BtDefinition, Index: integer): TG.Script_OLBehaviorTree_BtNodeDefinition
---@field GetOccurrencePath fun(self: TG.Script_OLBehaviorTree_BtDefinition, Index: integer): string
---@field GetVersion fun(self: TG.Script_OLBehaviorTree_BtDefinition): any
---@field IsCompiled fun(self: TG.Script_OLBehaviorTree_BtDefinition): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtDefinitionFactory
---@class TG.Script_OLBehaviorTree_BtDefinitionFactory
---@field Build fun(self: TG.Script_OLBehaviorTree_BtDefinitionFactory): TG.Script_OLBehaviorTree_BtDefinition
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtDuration
---@class TG.Script_OLBehaviorTree_BtDuration
---@field Seconds number
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtDurationArg
---@class TG.Script_OLBehaviorTree_BtDurationArg
---@field Provider TG.Script_OLBehaviorTree_BtDurationProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtDurationProvider
---@class TG.Script_OLBehaviorTree_BtDurationProvider: TG.Script_OLBehaviorTree_BtProvider
---@field ConstantValue TG.Script_OLBehaviorTree_BtDuration
---@field Evaluate fun(self: TG.Script_OLBehaviorTree_BtDurationProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: TG.Script_OLBehaviorTree_BtDuration): boolean
---@field Read fun(self: TG.Script_OLBehaviorTree_BtDurationProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: TG.Script_OLBehaviorTree_BtDuration): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtDurationSlot
---@class TG.Script_OLBehaviorTree_BtDurationSlot: TG.Script_OLBehaviorTree_BtDurationProvider
---@field EvaluateWrite fun(self: TG.Script_OLBehaviorTree_BtDurationSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: TG.Script_OLBehaviorTree_BtDuration): boolean
---@field Write fun(self: TG.Script_OLBehaviorTree_BtDurationSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: TG.Script_OLBehaviorTree_BtDuration): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtEvent
---@class TG.Script_OLBehaviorTree_BtEvent
---@field Payload any
---@field Tag any
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtFloatArg
---@class TG.Script_OLBehaviorTree_BtFloatArg
---@field Provider TG.Script_OLBehaviorTree_BtFloatProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtFloatProvider
---@class TG.Script_OLBehaviorTree_BtFloatProvider: TG.Script_OLBehaviorTree_BtProvider
---@field ConstantValue number
---@field Evaluate fun(self: TG.Script_OLBehaviorTree_BtFloatProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: number): boolean
---@field Read fun(self: TG.Script_OLBehaviorTree_BtFloatProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: number): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtFloatSlot
---@class TG.Script_OLBehaviorTree_BtFloatSlot: TG.Script_OLBehaviorTree_BtFloatProvider
---@field EvaluateWrite fun(self: TG.Script_OLBehaviorTree_BtFloatSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: number): boolean
---@field Write fun(self: TG.Script_OLBehaviorTree_BtFloatSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: number): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtGuard
---@class TG.Script_OLBehaviorTree_BtGuard
---@field CanContinue fun(self: TG.Script_OLBehaviorTree_BtGuard, Context: TG.Script_OLBehaviorTree_BtContext): boolean
---@field CanEnter fun(self: TG.Script_OLBehaviorTree_BtGuard, Context: TG.Script_OLBehaviorTree_BtContext): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtInstance
---@class TG.Script_OLBehaviorTree_BtInstance
---@field Callbacks any
---@field CancellationTimeout number
---@field Context TG.Script_OLBehaviorTree_BtContext
---@field Definition TG.Script_OLBehaviorTree_BtDefinition
---@field EventBatch any
---@field LastError string
---@field MaxWorkPerTick integer
---@field Nodes any
---@field RandomSeed integer
---@field TraceEvents any
---@field AcknowledgeCancellation fun(self: TG.Script_OLBehaviorTree_BtInstance, Token: TG.Script_OLBehaviorTree_BtActivationToken): boolean
---@field Complete fun(self: TG.Script_OLBehaviorTree_BtInstance, Token: TG.Script_OLBehaviorTree_BtActivationToken, Result: integer): boolean
---@field GetActivationToken fun(self: TG.Script_OLBehaviorTree_BtInstance, OccurrenceId: integer): TG.Script_OLBehaviorTree_BtActivationToken
---@field GetContext fun(self: TG.Script_OLBehaviorTree_BtInstance): TG.Script_OLBehaviorTree_BtContext
---@field GetDebugSnapshot fun(self: TG.Script_OLBehaviorTree_BtInstance): TG.Script_OLBehaviorTree_BtDebugSnapshot
---@field GetDefinition fun(self: TG.Script_OLBehaviorTree_BtInstance): TG.Script_OLBehaviorTree_BtDefinition
---@field GetDroppedTraceEvents fun(self: TG.Script_OLBehaviorTree_BtInstance): integer
---@field GetGameTime fun(self: TG.Script_OLBehaviorTree_BtInstance): number
---@field GetLastError fun(self: TG.Script_OLBehaviorTree_BtInstance): string
---@field GetNode fun(self: TG.Script_OLBehaviorTree_BtInstance, OccurrenceId: integer): TG.Script_OLBehaviorTree_BtRuntimeNode
---@field GetNodeCount fun(self: TG.Script_OLBehaviorTree_BtInstance): integer
---@field GetPhase fun(self: TG.Script_OLBehaviorTree_BtInstance, OccurrenceId: integer): integer
---@field GetResult fun(self: TG.Script_OLBehaviorTree_BtInstance, OccurrenceId: integer): integer
---@field GetState fun(self: TG.Script_OLBehaviorTree_BtInstance): integer
---@field GetTraceEvents fun(self: TG.Script_OLBehaviorTree_BtInstance): any
---@field HasActiveWork fun(self: TG.Script_OLBehaviorTree_BtInstance): boolean
---@field Initialize fun(self: TG.Script_OLBehaviorTree_BtInstance, InDefinition: TG.Script_OLBehaviorTree_BtDefinition, InContext: TG.Script_OLBehaviorTree_BtContext): boolean
---@field IsInitialized fun(self: TG.Script_OLBehaviorTree_BtInstance): boolean
---@field Reset fun(self: TG.Script_OLBehaviorTree_BtInstance)
---@field SendEvent fun(self: TG.Script_OLBehaviorTree_BtInstance, Event: TG.Script_OLBehaviorTree_BtEvent): boolean
---@field SetDebugCaptureEnabled fun(self: TG.Script_OLBehaviorTree_BtInstance, bEnabled: boolean)
---@field Start fun(self: TG.Script_OLBehaviorTree_BtInstance): boolean
---@field Stop fun(self: TG.Script_OLBehaviorTree_BtInstance, Reason: integer)
---@field Tick fun(self: TG.Script_OLBehaviorTree_BtInstance, DeltaTime: number): integer
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtIntArg
---@class TG.Script_OLBehaviorTree_BtIntArg
---@field Provider TG.Script_OLBehaviorTree_BtIntProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtIntProvider
---@class TG.Script_OLBehaviorTree_BtIntProvider: TG.Script_OLBehaviorTree_BtProvider
---@field ConstantValue integer
---@field Evaluate fun(self: TG.Script_OLBehaviorTree_BtIntProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: integer): boolean
---@field Read fun(self: TG.Script_OLBehaviorTree_BtIntProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: integer): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtIntSlot
---@class TG.Script_OLBehaviorTree_BtIntSlot: TG.Script_OLBehaviorTree_BtIntProvider
---@field EvaluateWrite fun(self: TG.Script_OLBehaviorTree_BtIntSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: integer): boolean
---@field Write fun(self: TG.Script_OLBehaviorTree_BtIntSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: integer): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtNameArg
---@class TG.Script_OLBehaviorTree_BtNameArg
---@field Provider TG.Script_OLBehaviorTree_BtNameProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtNameProvider
---@class TG.Script_OLBehaviorTree_BtNameProvider: TG.Script_OLBehaviorTree_BtProvider
---@field ConstantValue any
---@field Evaluate fun(self: TG.Script_OLBehaviorTree_BtNameProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Read fun(self: TG.Script_OLBehaviorTree_BtNameProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtNameSlot
---@class TG.Script_OLBehaviorTree_BtNameSlot: TG.Script_OLBehaviorTree_BtNameProvider
---@field EvaluateWrite fun(self: TG.Script_OLBehaviorTree_BtNameSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Write fun(self: TG.Script_OLBehaviorTree_BtNameSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtNodeDefinition
---@class TG.Script_OLBehaviorTree_BtNodeDefinition
---@field Bindings any
---@field Children any
---@field ConfigurationError string
---@field Guards any
---@field Inputs any
---@field Kind integer
---@field Label any
---@field NodeClass any
---@field ProtectionReason string
---@field SharedSubtree TG.Script_OLBehaviorTree_BtSubtreeDefinition
---@field SubtreeRoot TG.Script_OLBehaviorTree_BtNodeDefinition
---@field bSealed boolean
---@field bUninterruptible boolean
---@field GetChild fun(self: TG.Script_OLBehaviorTree_BtNodeDefinition, Index: integer): TG.Script_OLBehaviorTree_BtNodeDefinition
---@field GetChildCount fun(self: TG.Script_OLBehaviorTree_BtNodeDefinition): integer
---@field GetKind fun(self: TG.Script_OLBehaviorTree_BtNodeDefinition): integer
---@field GetLabel fun(self: TG.Script_OLBehaviorTree_BtNodeDefinition): any
---@field GetProtectionReason fun(self: TG.Script_OLBehaviorTree_BtNodeDefinition): string
---@field GetProvider fun(self: TG.Script_OLBehaviorTree_BtNodeDefinition, Name: any): TG.Script_OLBehaviorTree_BtProvider
---@field IsSealed fun(self: TG.Script_OLBehaviorTree_BtNodeDefinition): boolean
---@field IsUninterruptible fun(self: TG.Script_OLBehaviorTree_BtNodeDefinition): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtNodeOccurrence
---@class TG.Script_OLBehaviorTree_BtNodeOccurrence
---@field Bindings any
---@field Children any
---@field Definition TG.Script_OLBehaviorTree_BtNodeDefinition
---@field NodeClass any
---@field Parent integer
---@field Path string
---@field Schema TG.Script_OLBehaviorTree_BtParameters
---@field Scope integer
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtObjectArg
---@class TG.Script_OLBehaviorTree_BtObjectArg
---@field Provider TG.Script_OLBehaviorTree_BtObjectProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtObjectProvider
---@class TG.Script_OLBehaviorTree_BtObjectProvider: TG.Script_OLBehaviorTree_BtProvider
---@field ConstantValue any
---@field Evaluate fun(self: TG.Script_OLBehaviorTree_BtObjectProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Read fun(self: TG.Script_OLBehaviorTree_BtObjectProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtObjectSlot
---@class TG.Script_OLBehaviorTree_BtObjectSlot: TG.Script_OLBehaviorTree_BtObjectProvider
---@field Clear fun(self: TG.Script_OLBehaviorTree_BtObjectSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext): boolean
---@field EvaluateWrite fun(self: TG.Script_OLBehaviorTree_BtObjectSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Write fun(self: TG.Script_OLBehaviorTree_BtObjectSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtParameterBinding
---@class TG.Script_OLBehaviorTree_BtParameterBinding
---@field CallerScope integer
---@field Parameter TG.Script_OLBehaviorTree_BtProvider
---@field Value TG.Script_OLBehaviorTree_BtProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtParameters
---@class TG.Script_OLBehaviorTree_BtParameters
---@field Entries any
---@field LastError string
---@field ActorInOut fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtActorSlot): TG.Script_OLBehaviorTree_BtActorSlot
---@field ActorInput fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtActorProvider): TG.Script_OLBehaviorTree_BtActorProvider
---@field BoolInOut fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtBoolSlot): TG.Script_OLBehaviorTree_BtBoolSlot
---@field BoolInput fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtBoolProvider): TG.Script_OLBehaviorTree_BtBoolProvider
---@field ClassInOut fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtClassSlot): TG.Script_OLBehaviorTree_BtClassSlot
---@field ClassInput fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtClassProvider): TG.Script_OLBehaviorTree_BtClassProvider
---@field DurationInOut fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtDurationSlot): TG.Script_OLBehaviorTree_BtDurationSlot
---@field DurationInput fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtDurationProvider): TG.Script_OLBehaviorTree_BtDurationProvider
---@field FloatInOut fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtFloatSlot): TG.Script_OLBehaviorTree_BtFloatSlot
---@field FloatInput fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtFloatProvider): TG.Script_OLBehaviorTree_BtFloatProvider
---@field GetCount fun(self: TG.Script_OLBehaviorTree_BtParameters): integer
---@field GetLastError fun(self: TG.Script_OLBehaviorTree_BtParameters): string
---@field GetParameter fun(self: TG.Script_OLBehaviorTree_BtParameters, Index: integer): TG.Script_OLBehaviorTree_BtProvider
---@field IntInOut fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtIntSlot): TG.Script_OLBehaviorTree_BtIntSlot
---@field IntInput fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtIntProvider): TG.Script_OLBehaviorTree_BtIntProvider
---@field IsSealed fun(self: TG.Script_OLBehaviorTree_BtParameters): boolean
---@field NameInOut fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtNameSlot): TG.Script_OLBehaviorTree_BtNameSlot
---@field NameInput fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtNameProvider): TG.Script_OLBehaviorTree_BtNameProvider
---@field ObjectInOut fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtObjectSlot): TG.Script_OLBehaviorTree_BtObjectSlot
---@field ObjectInput fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtObjectProvider): TG.Script_OLBehaviorTree_BtObjectProvider
---@field TagInOut fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtTagSlot): TG.Script_OLBehaviorTree_BtTagSlot
---@field TagInput fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtTagProvider): TG.Script_OLBehaviorTree_BtTagProvider
---@field TagsInOut fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtTagsSlot): TG.Script_OLBehaviorTree_BtTagsSlot
---@field TagsInput fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtTagsProvider): TG.Script_OLBehaviorTree_BtTagsProvider
---@field VectorInOut fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtVectorSlot): TG.Script_OLBehaviorTree_BtVectorSlot
---@field VectorInput fun(self: TG.Script_OLBehaviorTree_BtParameters, Name: any, Default: TG.Script_OLBehaviorTree_BtVectorProvider): TG.Script_OLBehaviorTree_BtVectorProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtProvider
---@class TG.Script_OLBehaviorTree_BtProvider
---@field ParameterName any
---@field Schema TG.Script_OLBehaviorTree_BtParameters
---@field GetParameterName fun(self: TG.Script_OLBehaviorTree_BtProvider): any
---@field GetValueType fun(self: TG.Script_OLBehaviorTree_BtProvider): integer
---@field IsParameter fun(self: TG.Script_OLBehaviorTree_BtProvider): boolean
---@field IsWritable fun(self: TG.Script_OLBehaviorTree_BtProvider): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtProviderContext
---@class TG.Script_OLBehaviorTree_BtProviderContext
---@field Context TG.Script_OLBehaviorTree_BtContext
---@field Instance any
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtQueuedCallback
---@class TG.Script_OLBehaviorTree_BtQueuedCallback
---@field Event TG.Script_OLBehaviorTree_BtEvent
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtRuntimeNode
---@class TG.Script_OLBehaviorTree_BtRuntimeNode
---@field Context TG.Script_OLBehaviorTree_BtContext
---@field Instance any
---@field OccurrenceId integer
---@field AcknowledgeCancellation fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode, Token: TG.Script_OLBehaviorTree_BtActivationToken): boolean
---@field CanContinue fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode): boolean
---@field CanEnter fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode): boolean
---@field Cancel fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode, Reason: integer): boolean
---@field Complete fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode, Token: TG.Script_OLBehaviorTree_BtActivationToken, Result: integer): boolean
---@field Enter fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode): integer
---@field Exit fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode, Reason: integer)
---@field GetActivationToken fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode): TG.Script_OLBehaviorTree_BtActivationToken
---@field GetContext fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode): TG.Script_OLBehaviorTree_BtContext
---@field GetDeclaration fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode): TG.Script_OLBehaviorTree_BtNodeDefinition
---@field GetInputs fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode): TG.Script_OLBehaviorTree_BtProviderContext
---@field GetOccurrenceId fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode): integer
---@field Initialize fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode, InContext: TG.Script_OLBehaviorTree_BtContext): boolean
---@field OnEvent fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode, Event: TG.Script_OLBehaviorTree_BtEvent)
---@field RecordDebugTimer fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode, Name: any, Deadline: number, Duration: number)
---@field RecordDebugValue fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode, Name: any, Value: string)
---@field SendEvent fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode, Event: TG.Script_OLBehaviorTree_BtEvent): boolean
---@field Tick fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode, DeltaTime: number): integer
---@field ValidateDeclaration fun(self: TG.Script_OLBehaviorTree_BtRuntimeNode, Declaration: TG.Script_OLBehaviorTree_BtNodeDefinition, Error: string): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtRuntimeSubsystem
---@class TG.Script_OLBehaviorTree_BtRuntimeSubsystem
---@field Definitions any
---@field Retired any
---@field GetPendingCleanupCount fun(self: TG.Script_OLBehaviorTree_BtRuntimeSubsystem): integer
---@field InvalidateDefinitions fun(self: TG.Script_OLBehaviorTree_BtRuntimeSubsystem)
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtSetTo
---@class TG.Script_OLBehaviorTree_BtSetTo: TG.Script_OLBehaviorTree_BtTask
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtSubtree
---@class TG.Script_OLBehaviorTree_BtSubtree: TG.Script_OLBehaviorTree_BtControl
---@field Build fun(self: TG.Script_OLBehaviorTree_BtSubtree): TG.Script_OLBehaviorTree_BtNodeDefinition
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtSubtreeDefinition
---@class TG.Script_OLBehaviorTree_BtSubtreeDefinition
---@field Label any
---@field Parameters TG.Script_OLBehaviorTree_BtParameters
---@field Root TG.Script_OLBehaviorTree_BtNodeDefinition
---@field GetLabel fun(self: TG.Script_OLBehaviorTree_BtSubtreeDefinition): any
---@field GetRoot fun(self: TG.Script_OLBehaviorTree_BtSubtreeDefinition): TG.Script_OLBehaviorTree_BtNodeDefinition
---@field IsSealed fun(self: TG.Script_OLBehaviorTree_BtSubtreeDefinition): boolean
---@field SetRoot fun(self: TG.Script_OLBehaviorTree_BtSubtreeDefinition, InRoot: TG.Script_OLBehaviorTree_BtNodeDefinition)
---@field TrySetRoot fun(self: TG.Script_OLBehaviorTree_BtSubtreeDefinition, InRoot: TG.Script_OLBehaviorTree_BtNodeDefinition): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtTagArg
---@class TG.Script_OLBehaviorTree_BtTagArg
---@field Provider TG.Script_OLBehaviorTree_BtTagProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtTagProvider
---@class TG.Script_OLBehaviorTree_BtTagProvider: TG.Script_OLBehaviorTree_BtProvider
---@field ConstantValue any
---@field Evaluate fun(self: TG.Script_OLBehaviorTree_BtTagProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Read fun(self: TG.Script_OLBehaviorTree_BtTagProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtTagSlot
---@class TG.Script_OLBehaviorTree_BtTagSlot: TG.Script_OLBehaviorTree_BtTagProvider
---@field EvaluateWrite fun(self: TG.Script_OLBehaviorTree_BtTagSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Write fun(self: TG.Script_OLBehaviorTree_BtTagSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtTagsArg
---@class TG.Script_OLBehaviorTree_BtTagsArg
---@field Provider TG.Script_OLBehaviorTree_BtTagsProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtTagsProvider
---@class TG.Script_OLBehaviorTree_BtTagsProvider: TG.Script_OLBehaviorTree_BtProvider
---@field ConstantValue any
---@field Evaluate fun(self: TG.Script_OLBehaviorTree_BtTagsProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Read fun(self: TG.Script_OLBehaviorTree_BtTagsProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtTagsSlot
---@class TG.Script_OLBehaviorTree_BtTagsSlot: TG.Script_OLBehaviorTree_BtTagsProvider
---@field EvaluateWrite fun(self: TG.Script_OLBehaviorTree_BtTagsSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Write fun(self: TG.Script_OLBehaviorTree_BtTagsSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtTask
---@class TG.Script_OLBehaviorTree_BtTask: TG.Script_OLBehaviorTree_BtRuntimeNode
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtTraceEvent
---@class TG.Script_OLBehaviorTree_BtTraceEvent
---@field Detail string
---@field GameTime number
---@field Kind integer
---@field Reason integer
---@field Result integer
---@field TickNumber integer
---@field Token TG.Script_OLBehaviorTree_BtActivationToken
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtVectorArg
---@class TG.Script_OLBehaviorTree_BtVectorArg
---@field Provider TG.Script_OLBehaviorTree_BtVectorProvider
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtVectorProvider
---@class TG.Script_OLBehaviorTree_BtVectorProvider: TG.Script_OLBehaviorTree_BtProvider
---@field ConstantValue any
---@field Evaluate fun(self: TG.Script_OLBehaviorTree_BtVectorProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Read fun(self: TG.Script_OLBehaviorTree_BtVectorProvider, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.BtVectorSlot
---@class TG.Script_OLBehaviorTree_BtVectorSlot: TG.Script_OLBehaviorTree_BtVectorProvider
---@field EvaluateWrite fun(self: TG.Script_OLBehaviorTree_BtVectorSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
---@field Write fun(self: TG.Script_OLBehaviorTree_BtVectorSlot, Inputs: TG.Script_OLBehaviorTree_BtProviderContext, Value: any): boolean
local declaration = {}
end

do
--- /Script/OLBehaviorTree.EBtComponentState
---@class TG.Script_OLBehaviorTree_EBtComponentState
---@field Uninitialized integer
---@field Stopped integer
---@field Running integer
---@field Stopping integer
---@field Paused integer
---@field Faulted integer
---@field EBtComponentState_MAX integer
local declaration = {}
end

do
--- /Script/OLBehaviorTree.EBtExitReason
---@class TG.Script_OLBehaviorTree_EBtExitReason
---@field Succeeded integer
---@field Failed integer
---@field Cancelled integer
---@field ContinuationFailed integer
---@field Shutdown integer
---@field OwnerInvalidated integer
---@field Faulted integer
---@field EBtExitReason_MAX integer
local declaration = {}
end

do
--- /Script/OLBehaviorTree.EBtInstanceState
---@class TG.Script_OLBehaviorTree_EBtInstanceState
---@field Uninitialized integer
---@field Stopped integer
---@field Running integer
---@field Stopping integer
---@field Faulted integer
---@field EBtInstanceState_MAX integer
local declaration = {}
end

do
--- /Script/OLBehaviorTree.EBtNodeKind
---@class TG.Script_OLBehaviorTree_EBtNodeKind
---@field Invalid integer
---@field Task integer
---@field Selector integer
---@field Sequence integer
---@field ParallelAll integer
---@field Subtree integer
---@field Every integer
---@field Wait integer
---@field Timeout integer
---@field Cooldown integer
---@field Repeat integer
---@field Retry integer
---@field ForceSuccess integer
---@field ForceFailure integer
---@field MainWithCompanions integer
---@field Services integer
---@field Random integer
---@field WeightedRandom integer
---@field Recover integer
---@field Resource integer
---@field Control integer
---@field EBtNodeKind_MAX integer
local declaration = {}
end

do
--- /Script/OLBehaviorTree.EBtPhase
---@class TG.Script_OLBehaviorTree_EBtPhase
---@field Inactive integer
---@field Running integer
---@field Stopping integer
---@field Complete integer
---@field EBtPhase_MAX integer
local declaration = {}
end

do
--- /Script/OLBehaviorTree.EBtResult
---@class TG.Script_OLBehaviorTree_EBtResult
---@field Running integer
---@field Success integer
---@field Failure integer
---@field EBtResult_MAX integer
local declaration = {}
end

do
--- /Script/OLBehaviorTree.EBtTraceKind
---@class TG.Script_OLBehaviorTree_EBtTraceKind
---@field CanEnter integer
---@field CanContinue integer
---@field GuardEnter integer
---@field GuardContinue integer
---@field Enter integer
---@field Tick integer
---@field Cancel integer
---@field Acknowledged integer
---@field Exit integer
---@field Completion integer
---@field RejectedCallback integer
---@field BlockedByProtection integer
---@field ProviderRead integer
---@field ProviderWrite integer
---@field EventQueued integer
---@field EventDelivered integer
---@field EventRejected integer
---@field IntervalSkipped integer
---@field RandomChoice integer
---@field ResourceClaim integer
---@field ResourceConflict integer
---@field ResourceRelease integer
---@field Fault integer
---@field ControlProbe integer
---@field ControlStatus integer
---@field ControlEvaluate integer
---@field PreemptionFailed integer
---@field EBtTraceKind_MAX integer
local declaration = {}
end

do
--- /Script/OLBehaviorTree.EBtValueType
---@class TG.Script_OLBehaviorTree_EBtValueType
---@field Invalid integer
---@field Vector integer
---@field Actor integer
---@field Object integer
---@field Class integer
---@field Bool integer
---@field Int integer
---@field Float integer
---@field Name integer
---@field Duration integer
---@field Tag integer
---@field Tags integer
---@field EBtValueType_MAX integer
local declaration = {}
end

do
--- /Script/OLBehaviorTree.OL_BtComponent
---@class TG.Script_OLBehaviorTree_OL_BtComponent
---@field ContextFactory any
---@field DefinitionFactory any
---@field Instance TG.Script_OLBehaviorTree_BtInstance
---@field LastError string
---@field Replacement TG.Script_OLBehaviorTree_BtInstance
---@field bAutomaticTick boolean
---@field bStartAutomatically boolean
---@field Advance fun(self: TG.Script_OLBehaviorTree_OL_BtComponent, DeltaTime: number)
---@field Configure fun(self: TG.Script_OLBehaviorTree_OL_BtComponent, Definition: TG.Script_OLBehaviorTree_BtDefinition, Context: TG.Script_OLBehaviorTree_BtContext): boolean
---@field ConfigureFactories fun(self: TG.Script_OLBehaviorTree_OL_BtComponent, InDefinitionFactory: any, InContextFactory: any): boolean
---@field DebugStep fun(self: TG.Script_OLBehaviorTree_OL_BtComponent): boolean
---@field GetInstance fun(self: TG.Script_OLBehaviorTree_OL_BtComponent): TG.Script_OLBehaviorTree_BtInstance
---@field GetLastError fun(self: TG.Script_OLBehaviorTree_OL_BtComponent): string
---@field GetState fun(self: TG.Script_OLBehaviorTree_OL_BtComponent): integer
---@field GetTickRate fun(self: TG.Script_OLBehaviorTree_OL_BtComponent): number
---@field HasStopReasons fun(self: TG.Script_OLBehaviorTree_OL_BtComponent): boolean
---@field IsAuthorityOwner fun(self: TG.Script_OLBehaviorTree_OL_BtComponent): boolean
---@field IsContextReady fun(self: TG.Script_OLBehaviorTree_OL_BtComponent): boolean
---@field PauseBrain fun(self: TG.Script_OLBehaviorTree_OL_BtComponent, Reason: string)
---@field RebuildDefinition fun(self: TG.Script_OLBehaviorTree_OL_BtComponent)
---@field ResumeBrain fun(self: TG.Script_OLBehaviorTree_OL_BtComponent, Reason: string)
---@field SetStopCount fun(self: TG.Script_OLBehaviorTree_OL_BtComponent, Source: any, Count: integer)
---@field SetTickRate fun(self: TG.Script_OLBehaviorTree_OL_BtComponent, Hertz: number): boolean
local declaration = {}
end
