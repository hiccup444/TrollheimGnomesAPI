#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLBehaviorTree
{
struct type_BtActivationToken
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtActivationToken";
    inline static constexpr wchar_t field_Activation[] = L"Activation";
    inline static constexpr wchar_t field_Instance[] = L"Instance";
    inline static constexpr wchar_t field_Occurrence[] = L"Occurrence";
};

struct type_BtActorArg
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtActorArg";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
};

struct type_BtActorProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtActorProvider";
    inline static constexpr wchar_t fn_Evaluate[] = L"/Script/OLBehaviorTree.BtActorProvider:Evaluate";
    inline static constexpr wchar_t fn_Read[] = L"/Script/OLBehaviorTree.BtActorProvider:Read";
    inline static constexpr wchar_t field_ConstantValue[] = L"ConstantValue";
};

struct type_BtActorSlot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtActorSlot";
    inline static constexpr wchar_t fn_Clear[] = L"/Script/OLBehaviorTree.BtActorSlot:Clear";
    inline static constexpr wchar_t fn_EvaluateWrite[] = L"/Script/OLBehaviorTree.BtActorSlot:EvaluateWrite";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLBehaviorTree.BtActorSlot:Write";
};

struct type_BtBoolArg
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtBoolArg";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
};

struct type_BtBoolProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtBoolProvider";
    inline static constexpr wchar_t fn_Evaluate[] = L"/Script/OLBehaviorTree.BtBoolProvider:Evaluate";
    inline static constexpr wchar_t fn_Read[] = L"/Script/OLBehaviorTree.BtBoolProvider:Read";
    inline static constexpr wchar_t field_ConstantValue[] = L"ConstantValue";
};

struct type_BtBoolSlot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtBoolSlot";
    inline static constexpr wchar_t fn_EvaluateWrite[] = L"/Script/OLBehaviorTree.BtBoolSlot:EvaluateWrite";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLBehaviorTree.BtBoolSlot:Write";
};

struct type_BtClassArg
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtClassArg";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
};

struct type_BtClassProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtClassProvider";
    inline static constexpr wchar_t fn_Evaluate[] = L"/Script/OLBehaviorTree.BtClassProvider:Evaluate";
    inline static constexpr wchar_t fn_Read[] = L"/Script/OLBehaviorTree.BtClassProvider:Read";
    inline static constexpr wchar_t field_ConstantValue[] = L"ConstantValue";
};

struct type_BtClassSlot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtClassSlot";
    inline static constexpr wchar_t fn_EvaluateWrite[] = L"/Script/OLBehaviorTree.BtClassSlot:EvaluateWrite";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLBehaviorTree.BtClassSlot:Write";
};

struct type_BtContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtContext";
    inline static constexpr wchar_t field_Data[] = L"Data";
    inline static constexpr wchar_t field_DeltaTime[] = L"DeltaTime";
    inline static constexpr wchar_t field_Owner[] = L"Owner";
    inline static constexpr wchar_t field_RuntimeOwner[] = L"RuntimeOwner";
};

struct type_BtContextFactory
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtContextFactory";
    inline static constexpr wchar_t fn_CreateContext[] = L"/Script/OLBehaviorTree.BtContextFactory:CreateContext";
};

struct type_BtControl
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl";
    inline static constexpr wchar_t fn_CheckStatus[] = L"/Script/OLBehaviorTree.BtControl:CheckStatus";
    inline static constexpr wchar_t fn_ClaimResource[] = L"/Script/OLBehaviorTree.BtControl:ClaimResource";
    inline static constexpr wchar_t fn_DrawRandom[] = L"/Script/OLBehaviorTree.BtControl:DrawRandom";
    inline static constexpr wchar_t fn_EvaluateChild[] = L"/Script/OLBehaviorTree.BtControl:EvaluateChild";
    inline static constexpr wchar_t fn_EvaluateChildren[] = L"/Script/OLBehaviorTree.BtControl:EvaluateChildren";
    inline static constexpr wchar_t fn_GetChildCount[] = L"/Script/OLBehaviorTree.BtControl:GetChildCount";
    inline static constexpr wchar_t fn_GetChildDeclaration[] = L"/Script/OLBehaviorTree.BtControl:GetChildDeclaration";
    inline static constexpr wchar_t fn_GetChildInputs[] = L"/Script/OLBehaviorTree.BtControl:GetChildInputs";
    inline static constexpr wchar_t fn_GetChildPhase[] = L"/Script/OLBehaviorTree.BtControl:GetChildPhase";
    inline static constexpr wchar_t fn_GetChildResult[] = L"/Script/OLBehaviorTree.BtControl:GetChildResult";
    inline static constexpr wchar_t fn_GetGameTime[] = L"/Script/OLBehaviorTree.BtControl:GetGameTime";
    inline static constexpr wchar_t fn_GetTickNumber[] = L"/Script/OLBehaviorTree.BtControl:GetTickNumber";
    inline static constexpr wchar_t fn_IsChildActive[] = L"/Script/OLBehaviorTree.BtControl:IsChildActive";
    inline static constexpr wchar_t fn_IsChildProtected[] = L"/Script/OLBehaviorTree.BtControl:IsChildProtected";
    inline static constexpr wchar_t fn_ProbeChild[] = L"/Script/OLBehaviorTree.BtControl:ProbeChild";
    inline static constexpr wchar_t fn_ProbeChildren[] = L"/Script/OLBehaviorTree.BtControl:ProbeChildren";
    inline static constexpr wchar_t fn_ResetChild[] = L"/Script/OLBehaviorTree.BtControl:ResetChild";
    inline static constexpr wchar_t fn_TraceDecision[] = L"/Script/OLBehaviorTree.BtControl:TraceDecision";
    inline static constexpr wchar_t fn_TryCancelChild[] = L"/Script/OLBehaviorTree.BtControl:TryCancelChild";
    inline static constexpr wchar_t fn_WasCancelled[] = L"/Script/OLBehaviorTree.BtControl:WasCancelled";
    inline static constexpr wchar_t field_MaxChildren[] = L"MaxChildren";
    inline static constexpr wchar_t field_MinChildren[] = L"MinChildren";
    inline static constexpr wchar_t field_bConcurrentChildren[] = L"bConcurrentChildren";
};

struct type_BtControl_CooldownAfterCompletion
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_CooldownAfterCompletion";
};

struct type_BtControl_Decorator
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Decorator";
};

struct type_BtControl_Duration
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Duration";
};

struct type_BtControl_Every
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Every";
};

struct type_BtControl_ForceFailure
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_ForceFailure";
};

struct type_BtControl_ForceSuccess
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_ForceSuccess";
};

struct type_BtControl_MainWithCompanions
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_MainWithCompanions";
};

struct type_BtControl_ParallelAll
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_ParallelAll";
};

struct type_BtControl_Random
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Random";
};

struct type_BtControl_Recover
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Recover";
};

struct type_BtControl_Repeat
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Repeat";
};

struct type_BtControl_Resource
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Resource";
};

struct type_BtControl_Retry
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Retry";
};

struct type_BtControl_Selector
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Selector";
};

struct type_BtControl_Sequence
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Sequence";
};

struct type_BtControl_Services
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Services";
};

struct type_BtControl_Timeout
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Timeout";
};

struct type_BtControl_Wait
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_Wait";
};

struct type_BtControl_WeightedRandom
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtControl_WeightedRandom";
};

struct type_BtCurrentLocationProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtCurrentLocationProvider";
};

struct type_BtDebugNode
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtDebugNode";
    inline static constexpr wchar_t field_Activation[] = L"Activation";
    inline static constexpr wchar_t field_Bindings[] = L"Bindings";
    inline static constexpr wchar_t field_CancellationAge[] = L"CancellationAge";
    inline static constexpr wchar_t field_ClassPath[] = L"ClassPath";
    inline static constexpr wchar_t field_Decisions[] = L"Decisions";
    inline static constexpr wchar_t field_ExitReason[] = L"ExitReason";
    inline static constexpr wchar_t field_Index[] = L"Index";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_Observations[] = L"Observations";
    inline static constexpr wchar_t field_Parent[] = L"Parent";
    inline static constexpr wchar_t field_Path[] = L"Path";
    inline static constexpr wchar_t field_Phase[] = L"Phase";
    inline static constexpr wchar_t field_ProtectionReason[] = L"ProtectionReason";
    inline static constexpr wchar_t field_Resource[] = L"Resource";
    inline static constexpr wchar_t field_Result[] = L"Result";
    inline static constexpr wchar_t field_Scope[] = L"Scope";
    inline static constexpr wchar_t field_SourceFile[] = L"SourceFile";
    inline static constexpr wchar_t field_SourceLine[] = L"SourceLine";
    inline static constexpr wchar_t field_Values[] = L"Values";
    inline static constexpr wchar_t field_WorkMilliseconds[] = L"WorkMilliseconds";
    inline static constexpr wchar_t field_bAwaitingAcknowledgement[] = L"bAwaitingAcknowledgement";
    inline static constexpr wchar_t field_bProtected[] = L"bProtected";
};

struct type_BtDebugSnapshot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtDebugSnapshot";
    inline static constexpr wchar_t field_ComponentName[] = L"ComponentName";
    inline static constexpr wchar_t field_DefinitionVersion[] = L"DefinitionVersion";
    inline static constexpr wchar_t field_DroppedEvents[] = L"DroppedEvents";
    inline static constexpr wchar_t field_DroppedNodes[] = L"DroppedNodes";
    inline static constexpr wchar_t field_DroppedValues[] = L"DroppedValues";
    inline static constexpr wchar_t field_Error[] = L"Error";
    inline static constexpr wchar_t field_Events[] = L"Events";
    inline static constexpr wchar_t field_GameTime[] = L"GameTime";
    inline static constexpr wchar_t field_Instance[] = L"Instance";
    inline static constexpr wchar_t field_Nodes[] = L"Nodes";
    inline static constexpr wchar_t field_OwnerName[] = L"OwnerName";
    inline static constexpr wchar_t field_Revision[] = L"Revision";
    inline static constexpr wchar_t field_SchemaVersion[] = L"SchemaVersion";
    inline static constexpr wchar_t field_SnapshotMilliseconds[] = L"SnapshotMilliseconds";
    inline static constexpr wchar_t field_State[] = L"State";
    inline static constexpr wchar_t field_TickMilliseconds[] = L"TickMilliseconds";
    inline static constexpr wchar_t field_TickNumber[] = L"TickNumber";
    inline static constexpr wchar_t field_TotalNodes[] = L"TotalNodes";
    inline static constexpr wchar_t field_WorldName[] = L"WorldName";
    inline static constexpr wchar_t field_bCapturedValues[] = L"bCapturedValues";
};

struct type_BtDebugValue
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtDebugValue";
    inline static constexpr wchar_t field_Activation[] = L"Activation";
    inline static constexpr wchar_t field_Deadline[] = L"Deadline";
    inline static constexpr wchar_t field_Duration[] = L"Duration";
    inline static constexpr wchar_t field_Name[] = L"Name";
    inline static constexpr wchar_t field_SampleTick[] = L"SampleTick";
    inline static constexpr wchar_t field_SampleTime[] = L"SampleTime";
    inline static constexpr wchar_t field_Value[] = L"Value";
};

struct type_BtDefinition
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtDefinition";
    inline static constexpr wchar_t fn_Compile[] = L"/Script/OLBehaviorTree.BtDefinition:Compile";
    inline static constexpr wchar_t fn_CompileWithGlobals[] = L"/Script/OLBehaviorTree.BtDefinition:CompileWithGlobals";
    inline static constexpr wchar_t fn_GetGlobalOccurrences[] = L"/Script/OLBehaviorTree.BtDefinition:GetGlobalOccurrences";
    inline static constexpr wchar_t fn_GetLastError[] = L"/Script/OLBehaviorTree.BtDefinition:GetLastError";
    inline static constexpr wchar_t fn_GetOccurrenceCount[] = L"/Script/OLBehaviorTree.BtDefinition:GetOccurrenceCount";
    inline static constexpr wchar_t fn_GetOccurrenceDefinition[] = L"/Script/OLBehaviorTree.BtDefinition:GetOccurrenceDefinition";
    inline static constexpr wchar_t fn_GetOccurrencePath[] = L"/Script/OLBehaviorTree.BtDefinition:GetOccurrencePath";
    inline static constexpr wchar_t fn_GetVersion[] = L"/Script/OLBehaviorTree.BtDefinition:GetVersion";
    inline static constexpr wchar_t fn_IsCompiled[] = L"/Script/OLBehaviorTree.BtDefinition:IsCompiled";
    inline static constexpr wchar_t field_GlobalOccurrences[] = L"GlobalOccurrences";
    inline static constexpr wchar_t field_LastError[] = L"LastError";
    inline static constexpr wchar_t field_Occurrences[] = L"Occurrences";
    inline static constexpr wchar_t field_Version[] = L"Version";
    inline static constexpr wchar_t field_bCompiled[] = L"bCompiled";
};

struct type_BtDefinitionFactory
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtDefinitionFactory";
    inline static constexpr wchar_t fn_Build[] = L"/Script/OLBehaviorTree.BtDefinitionFactory:Build";
};

struct type_BtDuration
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtDuration";
    inline static constexpr wchar_t field_Seconds[] = L"Seconds";
};

struct type_BtDurationArg
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtDurationArg";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
};

struct type_BtDurationProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtDurationProvider";
    inline static constexpr wchar_t fn_Evaluate[] = L"/Script/OLBehaviorTree.BtDurationProvider:Evaluate";
    inline static constexpr wchar_t fn_Read[] = L"/Script/OLBehaviorTree.BtDurationProvider:Read";
    inline static constexpr wchar_t field_ConstantValue[] = L"ConstantValue";
};

struct type_BtDurationSlot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtDurationSlot";
    inline static constexpr wchar_t fn_EvaluateWrite[] = L"/Script/OLBehaviorTree.BtDurationSlot:EvaluateWrite";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLBehaviorTree.BtDurationSlot:Write";
};

struct type_BtEvent
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtEvent";
    inline static constexpr wchar_t field_Payload[] = L"Payload";
    inline static constexpr wchar_t field_Tag[] = L"Tag";
};

struct type_BtFloatArg
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtFloatArg";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
};

struct type_BtFloatProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtFloatProvider";
    inline static constexpr wchar_t fn_Evaluate[] = L"/Script/OLBehaviorTree.BtFloatProvider:Evaluate";
    inline static constexpr wchar_t fn_Read[] = L"/Script/OLBehaviorTree.BtFloatProvider:Read";
    inline static constexpr wchar_t field_ConstantValue[] = L"ConstantValue";
};

struct type_BtFloatSlot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtFloatSlot";
    inline static constexpr wchar_t fn_EvaluateWrite[] = L"/Script/OLBehaviorTree.BtFloatSlot:EvaluateWrite";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLBehaviorTree.BtFloatSlot:Write";
};

struct type_BtGuard
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtGuard";
    inline static constexpr wchar_t fn_CanContinue[] = L"/Script/OLBehaviorTree.BtGuard:CanContinue";
    inline static constexpr wchar_t fn_CanEnter[] = L"/Script/OLBehaviorTree.BtGuard:CanEnter";
};

struct type_BtInstance
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtInstance";
    inline static constexpr wchar_t fn_AcknowledgeCancellation[] = L"/Script/OLBehaviorTree.BtInstance:AcknowledgeCancellation";
    inline static constexpr wchar_t fn_Complete[] = L"/Script/OLBehaviorTree.BtInstance:Complete";
    inline static constexpr wchar_t fn_GetActivationToken[] = L"/Script/OLBehaviorTree.BtInstance:GetActivationToken";
    inline static constexpr wchar_t fn_GetContext[] = L"/Script/OLBehaviorTree.BtInstance:GetContext";
    inline static constexpr wchar_t fn_GetDebugSnapshot[] = L"/Script/OLBehaviorTree.BtInstance:GetDebugSnapshot";
    inline static constexpr wchar_t fn_GetDefinition[] = L"/Script/OLBehaviorTree.BtInstance:GetDefinition";
    inline static constexpr wchar_t fn_GetDroppedTraceEvents[] = L"/Script/OLBehaviorTree.BtInstance:GetDroppedTraceEvents";
    inline static constexpr wchar_t fn_GetGameTime[] = L"/Script/OLBehaviorTree.BtInstance:GetGameTime";
    inline static constexpr wchar_t fn_GetLastError[] = L"/Script/OLBehaviorTree.BtInstance:GetLastError";
    inline static constexpr wchar_t fn_GetNode[] = L"/Script/OLBehaviorTree.BtInstance:GetNode";
    inline static constexpr wchar_t fn_GetNodeCount[] = L"/Script/OLBehaviorTree.BtInstance:GetNodeCount";
    inline static constexpr wchar_t fn_GetPhase[] = L"/Script/OLBehaviorTree.BtInstance:GetPhase";
    inline static constexpr wchar_t fn_GetResult[] = L"/Script/OLBehaviorTree.BtInstance:GetResult";
    inline static constexpr wchar_t fn_GetState[] = L"/Script/OLBehaviorTree.BtInstance:GetState";
    inline static constexpr wchar_t fn_GetTraceEvents[] = L"/Script/OLBehaviorTree.BtInstance:GetTraceEvents";
    inline static constexpr wchar_t fn_HasActiveWork[] = L"/Script/OLBehaviorTree.BtInstance:HasActiveWork";
    inline static constexpr wchar_t fn_Initialize[] = L"/Script/OLBehaviorTree.BtInstance:Initialize";
    inline static constexpr wchar_t fn_IsInitialized[] = L"/Script/OLBehaviorTree.BtInstance:IsInitialized";
    inline static constexpr wchar_t fn_Reset[] = L"/Script/OLBehaviorTree.BtInstance:Reset";
    inline static constexpr wchar_t fn_SendEvent[] = L"/Script/OLBehaviorTree.BtInstance:SendEvent";
    inline static constexpr wchar_t fn_SetDebugCaptureEnabled[] = L"/Script/OLBehaviorTree.BtInstance:SetDebugCaptureEnabled";
    inline static constexpr wchar_t fn_Start[] = L"/Script/OLBehaviorTree.BtInstance:Start";
    inline static constexpr wchar_t fn_Stop[] = L"/Script/OLBehaviorTree.BtInstance:Stop";
    inline static constexpr wchar_t fn_Tick[] = L"/Script/OLBehaviorTree.BtInstance:Tick";
    inline static constexpr wchar_t field_Callbacks[] = L"Callbacks";
    inline static constexpr wchar_t field_CancellationTimeout[] = L"CancellationTimeout";
    inline static constexpr wchar_t field_Context[] = L"Context";
    inline static constexpr wchar_t field_Definition[] = L"Definition";
    inline static constexpr wchar_t field_EventBatch[] = L"EventBatch";
    inline static constexpr wchar_t field_LastError[] = L"LastError";
    inline static constexpr wchar_t field_MaxWorkPerTick[] = L"MaxWorkPerTick";
    inline static constexpr wchar_t field_Nodes[] = L"Nodes";
    inline static constexpr wchar_t field_RandomSeed[] = L"RandomSeed";
    inline static constexpr wchar_t field_TraceEvents[] = L"TraceEvents";
};

struct type_BtIntArg
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtIntArg";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
};

struct type_BtIntProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtIntProvider";
    inline static constexpr wchar_t fn_Evaluate[] = L"/Script/OLBehaviorTree.BtIntProvider:Evaluate";
    inline static constexpr wchar_t fn_Read[] = L"/Script/OLBehaviorTree.BtIntProvider:Read";
    inline static constexpr wchar_t field_ConstantValue[] = L"ConstantValue";
};

struct type_BtIntSlot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtIntSlot";
    inline static constexpr wchar_t fn_EvaluateWrite[] = L"/Script/OLBehaviorTree.BtIntSlot:EvaluateWrite";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLBehaviorTree.BtIntSlot:Write";
};

struct type_BtNameArg
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtNameArg";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
};

struct type_BtNameProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtNameProvider";
    inline static constexpr wchar_t fn_Evaluate[] = L"/Script/OLBehaviorTree.BtNameProvider:Evaluate";
    inline static constexpr wchar_t fn_Read[] = L"/Script/OLBehaviorTree.BtNameProvider:Read";
    inline static constexpr wchar_t field_ConstantValue[] = L"ConstantValue";
};

struct type_BtNameSlot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtNameSlot";
    inline static constexpr wchar_t fn_EvaluateWrite[] = L"/Script/OLBehaviorTree.BtNameSlot:EvaluateWrite";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLBehaviorTree.BtNameSlot:Write";
};

struct type_BtNodeDefinition
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtNodeDefinition";
    inline static constexpr wchar_t fn_GetChild[] = L"/Script/OLBehaviorTree.BtNodeDefinition:GetChild";
    inline static constexpr wchar_t fn_GetChildCount[] = L"/Script/OLBehaviorTree.BtNodeDefinition:GetChildCount";
    inline static constexpr wchar_t fn_GetKind[] = L"/Script/OLBehaviorTree.BtNodeDefinition:GetKind";
    inline static constexpr wchar_t fn_GetLabel[] = L"/Script/OLBehaviorTree.BtNodeDefinition:GetLabel";
    inline static constexpr wchar_t fn_GetProtectionReason[] = L"/Script/OLBehaviorTree.BtNodeDefinition:GetProtectionReason";
    inline static constexpr wchar_t fn_GetProvider[] = L"/Script/OLBehaviorTree.BtNodeDefinition:GetProvider";
    inline static constexpr wchar_t fn_IsSealed[] = L"/Script/OLBehaviorTree.BtNodeDefinition:IsSealed";
    inline static constexpr wchar_t fn_IsUninterruptible[] = L"/Script/OLBehaviorTree.BtNodeDefinition:IsUninterruptible";
    inline static constexpr wchar_t field_Bindings[] = L"Bindings";
    inline static constexpr wchar_t field_Children[] = L"Children";
    inline static constexpr wchar_t field_ConfigurationError[] = L"ConfigurationError";
    inline static constexpr wchar_t field_Guards[] = L"Guards";
    inline static constexpr wchar_t field_Inputs[] = L"Inputs";
    inline static constexpr wchar_t field_Kind[] = L"Kind";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_NodeClass[] = L"NodeClass";
    inline static constexpr wchar_t field_ProtectionReason[] = L"ProtectionReason";
    inline static constexpr wchar_t field_SharedSubtree[] = L"SharedSubtree";
    inline static constexpr wchar_t field_SubtreeRoot[] = L"SubtreeRoot";
    inline static constexpr wchar_t field_bSealed[] = L"bSealed";
    inline static constexpr wchar_t field_bUninterruptible[] = L"bUninterruptible";
};

struct type_BtNodeOccurrence
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtNodeOccurrence";
    inline static constexpr wchar_t field_Bindings[] = L"Bindings";
    inline static constexpr wchar_t field_Children[] = L"Children";
    inline static constexpr wchar_t field_Definition[] = L"Definition";
    inline static constexpr wchar_t field_NodeClass[] = L"NodeClass";
    inline static constexpr wchar_t field_Parent[] = L"Parent";
    inline static constexpr wchar_t field_Path[] = L"Path";
    inline static constexpr wchar_t field_Schema[] = L"Schema";
    inline static constexpr wchar_t field_Scope[] = L"Scope";
};

struct type_BtObjectArg
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtObjectArg";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
};

struct type_BtObjectProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtObjectProvider";
    inline static constexpr wchar_t fn_Evaluate[] = L"/Script/OLBehaviorTree.BtObjectProvider:Evaluate";
    inline static constexpr wchar_t fn_Read[] = L"/Script/OLBehaviorTree.BtObjectProvider:Read";
    inline static constexpr wchar_t field_ConstantValue[] = L"ConstantValue";
};

struct type_BtObjectSlot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtObjectSlot";
    inline static constexpr wchar_t fn_Clear[] = L"/Script/OLBehaviorTree.BtObjectSlot:Clear";
    inline static constexpr wchar_t fn_EvaluateWrite[] = L"/Script/OLBehaviorTree.BtObjectSlot:EvaluateWrite";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLBehaviorTree.BtObjectSlot:Write";
};

struct type_BtParameterBinding
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtParameterBinding";
    inline static constexpr wchar_t field_CallerScope[] = L"CallerScope";
    inline static constexpr wchar_t field_Parameter[] = L"Parameter";
    inline static constexpr wchar_t field_Value[] = L"Value";
};

struct type_BtParameters
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtParameters";
    inline static constexpr wchar_t fn_ActorInOut[] = L"/Script/OLBehaviorTree.BtParameters:ActorInOut";
    inline static constexpr wchar_t fn_ActorInput[] = L"/Script/OLBehaviorTree.BtParameters:ActorInput";
    inline static constexpr wchar_t fn_BoolInOut[] = L"/Script/OLBehaviorTree.BtParameters:BoolInOut";
    inline static constexpr wchar_t fn_BoolInput[] = L"/Script/OLBehaviorTree.BtParameters:BoolInput";
    inline static constexpr wchar_t fn_ClassInOut[] = L"/Script/OLBehaviorTree.BtParameters:ClassInOut";
    inline static constexpr wchar_t fn_ClassInput[] = L"/Script/OLBehaviorTree.BtParameters:ClassInput";
    inline static constexpr wchar_t fn_DurationInOut[] = L"/Script/OLBehaviorTree.BtParameters:DurationInOut";
    inline static constexpr wchar_t fn_DurationInput[] = L"/Script/OLBehaviorTree.BtParameters:DurationInput";
    inline static constexpr wchar_t fn_FloatInOut[] = L"/Script/OLBehaviorTree.BtParameters:FloatInOut";
    inline static constexpr wchar_t fn_FloatInput[] = L"/Script/OLBehaviorTree.BtParameters:FloatInput";
    inline static constexpr wchar_t fn_GetCount[] = L"/Script/OLBehaviorTree.BtParameters:GetCount";
    inline static constexpr wchar_t fn_GetLastError[] = L"/Script/OLBehaviorTree.BtParameters:GetLastError";
    inline static constexpr wchar_t fn_GetParameter[] = L"/Script/OLBehaviorTree.BtParameters:GetParameter";
    inline static constexpr wchar_t fn_IntInOut[] = L"/Script/OLBehaviorTree.BtParameters:IntInOut";
    inline static constexpr wchar_t fn_IntInput[] = L"/Script/OLBehaviorTree.BtParameters:IntInput";
    inline static constexpr wchar_t fn_IsSealed[] = L"/Script/OLBehaviorTree.BtParameters:IsSealed";
    inline static constexpr wchar_t fn_NameInOut[] = L"/Script/OLBehaviorTree.BtParameters:NameInOut";
    inline static constexpr wchar_t fn_NameInput[] = L"/Script/OLBehaviorTree.BtParameters:NameInput";
    inline static constexpr wchar_t fn_ObjectInOut[] = L"/Script/OLBehaviorTree.BtParameters:ObjectInOut";
    inline static constexpr wchar_t fn_ObjectInput[] = L"/Script/OLBehaviorTree.BtParameters:ObjectInput";
    inline static constexpr wchar_t fn_TagInOut[] = L"/Script/OLBehaviorTree.BtParameters:TagInOut";
    inline static constexpr wchar_t fn_TagInput[] = L"/Script/OLBehaviorTree.BtParameters:TagInput";
    inline static constexpr wchar_t fn_TagsInOut[] = L"/Script/OLBehaviorTree.BtParameters:TagsInOut";
    inline static constexpr wchar_t fn_TagsInput[] = L"/Script/OLBehaviorTree.BtParameters:TagsInput";
    inline static constexpr wchar_t fn_VectorInOut[] = L"/Script/OLBehaviorTree.BtParameters:VectorInOut";
    inline static constexpr wchar_t fn_VectorInput[] = L"/Script/OLBehaviorTree.BtParameters:VectorInput";
    inline static constexpr wchar_t field_Entries[] = L"Entries";
    inline static constexpr wchar_t field_LastError[] = L"LastError";
};

struct type_BtProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtProvider";
    inline static constexpr wchar_t fn_GetParameterName[] = L"/Script/OLBehaviorTree.BtProvider:GetParameterName";
    inline static constexpr wchar_t fn_GetValueType[] = L"/Script/OLBehaviorTree.BtProvider:GetValueType";
    inline static constexpr wchar_t fn_IsParameter[] = L"/Script/OLBehaviorTree.BtProvider:IsParameter";
    inline static constexpr wchar_t fn_IsWritable[] = L"/Script/OLBehaviorTree.BtProvider:IsWritable";
    inline static constexpr wchar_t field_ParameterName[] = L"ParameterName";
    inline static constexpr wchar_t field_Schema[] = L"Schema";
};

struct type_BtProviderContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtProviderContext";
    inline static constexpr wchar_t field_Context[] = L"Context";
    inline static constexpr wchar_t field_Instance[] = L"Instance";
};

struct type_BtQueuedCallback
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtQueuedCallback";
    inline static constexpr wchar_t field_Event[] = L"Event";
};

struct type_BtRuntimeNode
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtRuntimeNode";
    inline static constexpr wchar_t fn_AcknowledgeCancellation[] = L"/Script/OLBehaviorTree.BtRuntimeNode:AcknowledgeCancellation";
    inline static constexpr wchar_t fn_CanContinue[] = L"/Script/OLBehaviorTree.BtRuntimeNode:CanContinue";
    inline static constexpr wchar_t fn_CanEnter[] = L"/Script/OLBehaviorTree.BtRuntimeNode:CanEnter";
    inline static constexpr wchar_t fn_Cancel[] = L"/Script/OLBehaviorTree.BtRuntimeNode:Cancel";
    inline static constexpr wchar_t fn_Complete[] = L"/Script/OLBehaviorTree.BtRuntimeNode:Complete";
    inline static constexpr wchar_t fn_Enter[] = L"/Script/OLBehaviorTree.BtRuntimeNode:Enter";
    inline static constexpr wchar_t fn_Exit[] = L"/Script/OLBehaviorTree.BtRuntimeNode:Exit";
    inline static constexpr wchar_t fn_GetActivationToken[] = L"/Script/OLBehaviorTree.BtRuntimeNode:GetActivationToken";
    inline static constexpr wchar_t fn_GetContext[] = L"/Script/OLBehaviorTree.BtRuntimeNode:GetContext";
    inline static constexpr wchar_t fn_GetDeclaration[] = L"/Script/OLBehaviorTree.BtRuntimeNode:GetDeclaration";
    inline static constexpr wchar_t fn_GetInputs[] = L"/Script/OLBehaviorTree.BtRuntimeNode:GetInputs";
    inline static constexpr wchar_t fn_GetOccurrenceId[] = L"/Script/OLBehaviorTree.BtRuntimeNode:GetOccurrenceId";
    inline static constexpr wchar_t fn_Initialize[] = L"/Script/OLBehaviorTree.BtRuntimeNode:Initialize";
    inline static constexpr wchar_t fn_OnEvent[] = L"/Script/OLBehaviorTree.BtRuntimeNode:OnEvent";
    inline static constexpr wchar_t fn_RecordDebugTimer[] = L"/Script/OLBehaviorTree.BtRuntimeNode:RecordDebugTimer";
    inline static constexpr wchar_t fn_RecordDebugValue[] = L"/Script/OLBehaviorTree.BtRuntimeNode:RecordDebugValue";
    inline static constexpr wchar_t fn_SendEvent[] = L"/Script/OLBehaviorTree.BtRuntimeNode:SendEvent";
    inline static constexpr wchar_t fn_Tick[] = L"/Script/OLBehaviorTree.BtRuntimeNode:Tick";
    inline static constexpr wchar_t fn_ValidateDeclaration[] = L"/Script/OLBehaviorTree.BtRuntimeNode:ValidateDeclaration";
    inline static constexpr wchar_t field_Context[] = L"Context";
    inline static constexpr wchar_t field_Instance[] = L"Instance";
    inline static constexpr wchar_t field_OccurrenceId[] = L"OccurrenceId";
};

struct type_BtRuntimeSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtRuntimeSubsystem";
    inline static constexpr wchar_t fn_GetPendingCleanupCount[] = L"/Script/OLBehaviorTree.BtRuntimeSubsystem:GetPendingCleanupCount";
    inline static constexpr wchar_t fn_InvalidateDefinitions[] = L"/Script/OLBehaviorTree.BtRuntimeSubsystem:InvalidateDefinitions";
    inline static constexpr wchar_t field_Definitions[] = L"Definitions";
    inline static constexpr wchar_t field_Retired[] = L"Retired";
};

struct type_BtSetTo
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtSetTo";
};

struct type_BtSubtree
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtSubtree";
    inline static constexpr wchar_t fn_Build[] = L"/Script/OLBehaviorTree.BtSubtree:Build";
};

struct type_BtSubtreeDefinition
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtSubtreeDefinition";
    inline static constexpr wchar_t fn_GetLabel[] = L"/Script/OLBehaviorTree.BtSubtreeDefinition:GetLabel";
    inline static constexpr wchar_t fn_GetRoot[] = L"/Script/OLBehaviorTree.BtSubtreeDefinition:GetRoot";
    inline static constexpr wchar_t fn_IsSealed[] = L"/Script/OLBehaviorTree.BtSubtreeDefinition:IsSealed";
    inline static constexpr wchar_t fn_SetRoot[] = L"/Script/OLBehaviorTree.BtSubtreeDefinition:SetRoot";
    inline static constexpr wchar_t fn_TrySetRoot[] = L"/Script/OLBehaviorTree.BtSubtreeDefinition:TrySetRoot";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_Parameters[] = L"Parameters";
    inline static constexpr wchar_t field_Root[] = L"Root";
};

struct type_BtTagArg
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtTagArg";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
};

struct type_BtTagProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtTagProvider";
    inline static constexpr wchar_t fn_Evaluate[] = L"/Script/OLBehaviorTree.BtTagProvider:Evaluate";
    inline static constexpr wchar_t fn_Read[] = L"/Script/OLBehaviorTree.BtTagProvider:Read";
    inline static constexpr wchar_t field_ConstantValue[] = L"ConstantValue";
};

struct type_BtTagSlot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtTagSlot";
    inline static constexpr wchar_t fn_EvaluateWrite[] = L"/Script/OLBehaviorTree.BtTagSlot:EvaluateWrite";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLBehaviorTree.BtTagSlot:Write";
};

struct type_BtTagsArg
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtTagsArg";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
};

struct type_BtTagsProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtTagsProvider";
    inline static constexpr wchar_t fn_Evaluate[] = L"/Script/OLBehaviorTree.BtTagsProvider:Evaluate";
    inline static constexpr wchar_t fn_Read[] = L"/Script/OLBehaviorTree.BtTagsProvider:Read";
    inline static constexpr wchar_t field_ConstantValue[] = L"ConstantValue";
};

struct type_BtTagsSlot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtTagsSlot";
    inline static constexpr wchar_t fn_EvaluateWrite[] = L"/Script/OLBehaviorTree.BtTagsSlot:EvaluateWrite";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLBehaviorTree.BtTagsSlot:Write";
};

struct type_BtTask
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtTask";
};

struct type_BtTraceEvent
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtTraceEvent";
    inline static constexpr wchar_t field_Detail[] = L"Detail";
    inline static constexpr wchar_t field_GameTime[] = L"GameTime";
    inline static constexpr wchar_t field_Kind[] = L"Kind";
    inline static constexpr wchar_t field_Reason[] = L"Reason";
    inline static constexpr wchar_t field_Result[] = L"Result";
    inline static constexpr wchar_t field_TickNumber[] = L"TickNumber";
    inline static constexpr wchar_t field_Token[] = L"Token";
};

struct type_BtVectorArg
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtVectorArg";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
};

struct type_BtVectorProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtVectorProvider";
    inline static constexpr wchar_t fn_Evaluate[] = L"/Script/OLBehaviorTree.BtVectorProvider:Evaluate";
    inline static constexpr wchar_t fn_Read[] = L"/Script/OLBehaviorTree.BtVectorProvider:Read";
    inline static constexpr wchar_t field_ConstantValue[] = L"ConstantValue";
};

struct type_BtVectorSlot
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.BtVectorSlot";
    inline static constexpr wchar_t fn_EvaluateWrite[] = L"/Script/OLBehaviorTree.BtVectorSlot:EvaluateWrite";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLBehaviorTree.BtVectorSlot:Write";
};

struct type_EBtComponentState
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.EBtComponentState";
    inline static constexpr auto value_Uninitialized = 0;
    inline static constexpr auto value_Stopped = 1;
    inline static constexpr auto value_Running = 2;
    inline static constexpr auto value_Stopping = 3;
    inline static constexpr auto value_Paused = 4;
    inline static constexpr auto value_Faulted = 5;
    inline static constexpr auto value_EBtComponentState_MAX = 6;
};

struct type_EBtExitReason
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.EBtExitReason";
    inline static constexpr auto value_Succeeded = 0;
    inline static constexpr auto value_Failed = 1;
    inline static constexpr auto value_Cancelled = 2;
    inline static constexpr auto value_ContinuationFailed = 3;
    inline static constexpr auto value_Shutdown = 4;
    inline static constexpr auto value_OwnerInvalidated = 5;
    inline static constexpr auto value_Faulted = 6;
    inline static constexpr auto value_EBtExitReason_MAX = 7;
};

struct type_EBtInstanceState
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.EBtInstanceState";
    inline static constexpr auto value_Uninitialized = 0;
    inline static constexpr auto value_Stopped = 1;
    inline static constexpr auto value_Running = 2;
    inline static constexpr auto value_Stopping = 3;
    inline static constexpr auto value_Faulted = 4;
    inline static constexpr auto value_EBtInstanceState_MAX = 5;
};

struct type_EBtNodeKind
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.EBtNodeKind";
    inline static constexpr auto value_Invalid = 0;
    inline static constexpr auto value_Task = 1;
    inline static constexpr auto value_Selector = 2;
    inline static constexpr auto value_Sequence = 3;
    inline static constexpr auto value_ParallelAll = 4;
    inline static constexpr auto value_Subtree = 5;
    inline static constexpr auto value_Every = 6;
    inline static constexpr auto value_Wait = 7;
    inline static constexpr auto value_Timeout = 8;
    inline static constexpr auto value_Cooldown = 9;
    inline static constexpr auto value_Repeat = 10;
    inline static constexpr auto value_Retry = 11;
    inline static constexpr auto value_ForceSuccess = 12;
    inline static constexpr auto value_ForceFailure = 13;
    inline static constexpr auto value_MainWithCompanions = 14;
    inline static constexpr auto value_Services = 15;
    inline static constexpr auto value_Random = 16;
    inline static constexpr auto value_WeightedRandom = 17;
    inline static constexpr auto value_Recover = 18;
    inline static constexpr auto value_Resource = 19;
    inline static constexpr auto value_Control = 20;
    inline static constexpr auto value_EBtNodeKind_MAX = 21;
};

struct type_EBtPhase
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.EBtPhase";
    inline static constexpr auto value_Inactive = 0;
    inline static constexpr auto value_Running = 1;
    inline static constexpr auto value_Stopping = 2;
    inline static constexpr auto value_Complete = 3;
    inline static constexpr auto value_EBtPhase_MAX = 4;
};

struct type_EBtResult
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.EBtResult";
    inline static constexpr auto value_Running = 0;
    inline static constexpr auto value_Success = 1;
    inline static constexpr auto value_Failure = 2;
    inline static constexpr auto value_EBtResult_MAX = 3;
};

struct type_EBtTraceKind
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.EBtTraceKind";
    inline static constexpr auto value_CanEnter = 0;
    inline static constexpr auto value_CanContinue = 1;
    inline static constexpr auto value_GuardEnter = 2;
    inline static constexpr auto value_GuardContinue = 3;
    inline static constexpr auto value_Enter = 4;
    inline static constexpr auto value_Tick = 5;
    inline static constexpr auto value_Cancel = 6;
    inline static constexpr auto value_Acknowledged = 7;
    inline static constexpr auto value_Exit = 8;
    inline static constexpr auto value_Completion = 9;
    inline static constexpr auto value_RejectedCallback = 10;
    inline static constexpr auto value_BlockedByProtection = 11;
    inline static constexpr auto value_ProviderRead = 12;
    inline static constexpr auto value_ProviderWrite = 13;
    inline static constexpr auto value_EventQueued = 14;
    inline static constexpr auto value_EventDelivered = 15;
    inline static constexpr auto value_EventRejected = 16;
    inline static constexpr auto value_IntervalSkipped = 17;
    inline static constexpr auto value_RandomChoice = 18;
    inline static constexpr auto value_ResourceClaim = 19;
    inline static constexpr auto value_ResourceConflict = 20;
    inline static constexpr auto value_ResourceRelease = 21;
    inline static constexpr auto value_Fault = 22;
    inline static constexpr auto value_ControlProbe = 23;
    inline static constexpr auto value_ControlStatus = 24;
    inline static constexpr auto value_ControlEvaluate = 25;
    inline static constexpr auto value_PreemptionFailed = 26;
    inline static constexpr auto value_EBtTraceKind_MAX = 27;
};

struct type_EBtValueType
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.EBtValueType";
    inline static constexpr auto value_Invalid = 0;
    inline static constexpr auto value_Vector = 1;
    inline static constexpr auto value_Actor = 2;
    inline static constexpr auto value_Object = 3;
    inline static constexpr auto value_Class = 4;
    inline static constexpr auto value_Bool = 5;
    inline static constexpr auto value_Int = 6;
    inline static constexpr auto value_Float = 7;
    inline static constexpr auto value_Name = 8;
    inline static constexpr auto value_Duration = 9;
    inline static constexpr auto value_Tag = 10;
    inline static constexpr auto value_Tags = 11;
    inline static constexpr auto value_EBtValueType_MAX = 12;
};

struct type_OL_BtComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLBehaviorTree.OL_BtComponent";
    inline static constexpr wchar_t fn_Advance[] = L"/Script/OLBehaviorTree.OL_BtComponent:Advance";
    inline static constexpr wchar_t fn_Configure[] = L"/Script/OLBehaviorTree.OL_BtComponent:Configure";
    inline static constexpr wchar_t fn_ConfigureFactories[] = L"/Script/OLBehaviorTree.OL_BtComponent:ConfigureFactories";
    inline static constexpr wchar_t fn_DebugStep[] = L"/Script/OLBehaviorTree.OL_BtComponent:DebugStep";
    inline static constexpr wchar_t fn_GetInstance[] = L"/Script/OLBehaviorTree.OL_BtComponent:GetInstance";
    inline static constexpr wchar_t fn_GetLastError[] = L"/Script/OLBehaviorTree.OL_BtComponent:GetLastError";
    inline static constexpr wchar_t fn_GetState[] = L"/Script/OLBehaviorTree.OL_BtComponent:GetState";
    inline static constexpr wchar_t fn_GetTickRate[] = L"/Script/OLBehaviorTree.OL_BtComponent:GetTickRate";
    inline static constexpr wchar_t fn_HasStopReasons[] = L"/Script/OLBehaviorTree.OL_BtComponent:HasStopReasons";
    inline static constexpr wchar_t fn_IsAuthorityOwner[] = L"/Script/OLBehaviorTree.OL_BtComponent:IsAuthorityOwner";
    inline static constexpr wchar_t fn_IsContextReady[] = L"/Script/OLBehaviorTree.OL_BtComponent:IsContextReady";
    inline static constexpr wchar_t fn_PauseBrain[] = L"/Script/OLBehaviorTree.OL_BtComponent:PauseBrain";
    inline static constexpr wchar_t fn_RebuildDefinition[] = L"/Script/OLBehaviorTree.OL_BtComponent:RebuildDefinition";
    inline static constexpr wchar_t fn_ResumeBrain[] = L"/Script/OLBehaviorTree.OL_BtComponent:ResumeBrain";
    inline static constexpr wchar_t fn_SetStopCount[] = L"/Script/OLBehaviorTree.OL_BtComponent:SetStopCount";
    inline static constexpr wchar_t fn_SetTickRate[] = L"/Script/OLBehaviorTree.OL_BtComponent:SetTickRate";
    inline static constexpr wchar_t field_ContextFactory[] = L"ContextFactory";
    inline static constexpr wchar_t field_DefinitionFactory[] = L"DefinitionFactory";
    inline static constexpr wchar_t field_Instance[] = L"Instance";
    inline static constexpr wchar_t field_LastError[] = L"LastError";
    inline static constexpr wchar_t field_Replacement[] = L"Replacement";
    inline static constexpr wchar_t field_bAutomaticTick[] = L"bAutomaticTick";
    inline static constexpr wchar_t field_bStartAutomatically[] = L"bStartAutomatically";
};

}
