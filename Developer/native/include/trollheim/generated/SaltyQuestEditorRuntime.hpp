#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::SaltyQuestEditorRuntime
{
struct type_EOL_QuestFlowType
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.EOL_QuestFlowType";
    inline static constexpr auto value_And = 0;
    inline static constexpr auto value_Or = 1;
    inline static constexpr auto value_EOL_MAX = 2;
};

struct type_EOL_QuestObjectiveEntryDisplayType
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.EOL_QuestObjectiveEntryDisplayType";
    inline static constexpr auto value_Completed = 0;
    inline static constexpr auto value_Active = 1;
    inline static constexpr auto value_Locked = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_OL_ActiveObjectiveBundle
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_ActiveObjectiveBundle";
    inline static constexpr wchar_t field_FlowType[] = L"FlowType";
    inline static constexpr wchar_t field_ObjectiveBundle[] = L"ObjectiveBundle";
    inline static constexpr wchar_t field_bUsesFlow[] = L"bUsesFlow";
};

struct type_OL_ActiveObjectiveBundleEntry
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_ActiveObjectiveBundleEntry";
    inline static constexpr wchar_t field_DisplayType[] = L"DisplayType";
    inline static constexpr wchar_t field_NodeID[] = L"NodeID";
};

struct type_OL_ActiveQuestObjective
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_ActiveQuestObjective";
    inline static constexpr wchar_t field_AuxState[] = L"AuxState";
    inline static constexpr wchar_t field_QuestObjective[] = L"QuestObjective";
    inline static constexpr wchar_t field_RepresentationState[] = L"RepresentationState";
};

struct type_OL_QuestAction
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestAction";
};

struct type_OL_QuestActionAngelscriptBase
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestActionAngelscriptBase";
    inline static constexpr wchar_t fn_K2_CanExecute[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestActionAngelscriptBase:K2_CanExecute";
    inline static constexpr wchar_t fn_K2_ExecuteAction[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestActionAngelscriptBase:K2_ExecuteAction";
    inline static constexpr wchar_t fn_K2_Validate[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestActionAngelscriptBase:K2_Validate";
};

struct type_OL_QuestAsset
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestAsset";
    inline static constexpr wchar_t fn_FindUniqueStartAction[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestAsset:FindUniqueStartAction";
    inline static constexpr wchar_t fn_GetObjectiveName[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestAsset:GetObjectiveName";
    inline static constexpr wchar_t fn_GetObjectiveState[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestAsset:GetObjectiveState";
    inline static constexpr wchar_t fn_GetQuestDescription[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestAsset:GetQuestDescription";
    inline static constexpr wchar_t fn_GetQuestName[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestAsset:GetQuestName";
    inline static constexpr wchar_t fn_GetQuestTag[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestAsset:GetQuestTag";
    inline static constexpr wchar_t fn_GetQuestType[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestAsset:GetQuestType";
    inline static constexpr wchar_t fn_IsHiddenQuest[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestAsset:IsHiddenQuest";
    inline static constexpr wchar_t field_EndNode[] = L"EndNode";
    inline static constexpr wchar_t field_HiddenQuest[] = L"HiddenQuest";
    inline static constexpr wchar_t field_QuestDescription[] = L"QuestDescription";
    inline static constexpr wchar_t field_QuestName[] = L"QuestName";
    inline static constexpr wchar_t field_QuestTag[] = L"QuestTag";
    inline static constexpr wchar_t field_QuestType[] = L"QuestType";
};

struct type_OL_QuestBaseNode
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestBaseNode";
};

struct type_OL_QuestEndNode
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestEndNode";
    inline static constexpr wchar_t field_CompletionActions[] = L"CompletionActions";
};

struct type_OL_QuestFlowNode
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestFlowNode";
    inline static constexpr wchar_t field_QuestFlowType[] = L"QuestFlowType";
};

struct type_OL_QuestFunctionLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestFunctionLibrary";
    inline static constexpr wchar_t fn_GetActiveObjectivesBundleFromQuest[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestFunctionLibrary:GetActiveObjectivesBundleFromQuest";
    inline static constexpr wchar_t fn_GetCompletedObjectivesBundleFromQuest[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestFunctionLibrary:GetCompletedObjectivesBundleFromQuest";
};

struct type_OL_QuestObjective
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestObjective";
    inline static constexpr wchar_t field_Objective[] = L"Objective";
    inline static constexpr wchar_t field_Quest[] = L"Quest";
};

struct type_OL_QuestReplicationActor
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor";
    inline static constexpr wchar_t fn_GetActiveObjectives[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:GetActiveObjectives";
    inline static constexpr wchar_t fn_GetActiveObjectivesForQuest[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:GetActiveObjectivesForQuest";
    inline static constexpr wchar_t fn_GetActiveQuests[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:GetActiveQuests";
    inline static constexpr wchar_t fn_GetCompletedObjectives[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:GetCompletedObjectives";
    inline static constexpr wchar_t fn_GetCompletedObjectivesForQuest[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:GetCompletedObjectivesForQuest";
    inline static constexpr wchar_t fn_GetCompletedQuests[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:GetCompletedQuests";
    inline static constexpr wchar_t fn_GetQuestObjectiveAuxState[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:GetQuestObjectiveAuxState";
    inline static constexpr wchar_t fn_GetQuestObjectiveState[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:GetQuestObjectiveState";
    inline static constexpr wchar_t fn_GetQuestsReadyForTurnIn[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:GetQuestsReadyForTurnIn";
    inline static constexpr wchar_t fn_IsObjectiveActive[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:IsObjectiveActive";
    inline static constexpr wchar_t fn_IsObjectiveCompleted[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:IsObjectiveCompleted";
    inline static constexpr wchar_t fn_IsQuestActive[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:IsQuestActive";
    inline static constexpr wchar_t fn_IsQuestCompleted[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:IsQuestCompleted";
    inline static constexpr wchar_t fn_IsQuestPendingActivation[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:IsQuestPendingActivation";
    inline static constexpr wchar_t fn_IsQuestReadyForTurnIn[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:IsQuestReadyForTurnIn";
    inline static constexpr wchar_t fn_MC_ActivateObjective[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:MC_ActivateObjective";
    inline static constexpr wchar_t fn_MC_ActivateQuest[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:MC_ActivateQuest";
    inline static constexpr wchar_t fn_MC_CompleteObjective[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:MC_CompleteObjective";
    inline static constexpr wchar_t fn_MC_CompleteQuest[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:MC_CompleteQuest";
    inline static constexpr wchar_t fn_MC_MarkQuestReadyForTurnIn[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:MC_MarkQuestReadyForTurnIn";
    inline static constexpr wchar_t fn_MC_OnRepresentationChanged[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:MC_OnRepresentationChanged";
    inline static constexpr wchar_t fn_OnRep_ActiveQuests[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor:OnRep_ActiveQuests";
    inline static constexpr wchar_t field_ActiveObjectives[] = L"ActiveObjectives";
    inline static constexpr wchar_t field_ActiveQuests[] = L"ActiveQuests";
    inline static constexpr wchar_t field_CompletedObjectives[] = L"CompletedObjectives";
    inline static constexpr wchar_t field_CompletedQuests[] = L"CompletedQuests";
    inline static constexpr wchar_t field_OnObjectiveActivated[] = L"OnObjectiveActivated";
    inline static constexpr wchar_t field_OnObjectiveCompleted[] = L"OnObjectiveCompleted";
    inline static constexpr wchar_t field_OnObjectiveRepresentationChanged[] = L"OnObjectiveRepresentationChanged";
    inline static constexpr wchar_t field_OnQuestActivated[] = L"OnQuestActivated";
    inline static constexpr wchar_t field_OnQuestCompleted[] = L"OnQuestCompleted";
    inline static constexpr wchar_t field_QuestsReadyForTurnIn[] = L"QuestsReadyForTurnIn";
};

struct type_OL_QuestStartCondition
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStartCondition";
};

struct type_OL_QuestStartConditionAngelscriptBase
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStartConditionAngelscriptBase";
    inline static constexpr wchar_t fn_K2_GetDebugConditionContext[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStartConditionAngelscriptBase:K2_GetDebugConditionContext";
    inline static constexpr wchar_t fn_K2_IsConditionMet[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStartConditionAngelscriptBase:K2_IsConditionMet";
    inline static constexpr wchar_t fn_K2_Validate[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStartConditionAngelscriptBase:K2_Validate";
};

struct type_OL_QuestStartCondition_And
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStartCondition_And";
    inline static constexpr wchar_t field_Conditions[] = L"Conditions";
};

struct type_OL_QuestStartCondition_CompletedQuest
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStartCondition_CompletedQuest";
    inline static constexpr wchar_t field_QuestTag[] = L"QuestTag";
};

struct type_OL_QuestStartCondition_Logic
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStartCondition_Logic";
};

struct type_OL_QuestStartCondition_Or
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStartCondition_Or";
    inline static constexpr wchar_t field_Conditions[] = L"Conditions";
};

struct type_OL_QuestStartNode
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStartNode";
    inline static constexpr wchar_t field_DebugStartActions[] = L"DebugStartActions";
    inline static constexpr wchar_t field_StartActions[] = L"StartActions";
    inline static constexpr wchar_t field_StartConditions[] = L"StartConditions";
    inline static constexpr wchar_t field_Triggers[] = L"Triggers";
    inline static constexpr wchar_t field_bAutoTrack[] = L"bAutoTrack";
};

struct type_OL_QuestStartTrigger_FinishedQuest
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStartTrigger_FinishedQuest";
    inline static constexpr wchar_t field_QuestTag[] = L"QuestTag";
};

struct type_OL_QuestStateSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystem";
    inline static constexpr wchar_t fn_DevelopmentCompleteQuest[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystem:DevelopmentCompleteQuest";
    inline static constexpr wchar_t fn_GetCurrentlyTrackedQuest[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystem:GetCurrentlyTrackedQuest";
    inline static constexpr wchar_t fn_GetQuestAssetByTag[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystem:GetQuestAssetByTag";
    inline static constexpr wchar_t fn_GetQuestReplicationActor[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystem:GetQuestReplicationActor";
    inline static constexpr wchar_t fn_StartQuests[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystem:StartQuests";
    inline static constexpr wchar_t fn_TrackQuest[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystem:TrackQuest";
    inline static constexpr wchar_t field_CurrentlyTrackedQuest[] = L"CurrentlyTrackedQuest";
    inline static constexpr wchar_t field_LoadedQuests[] = L"LoadedQuests";
    inline static constexpr wchar_t field_OnCurrentlyTrackedQuestChanged[] = L"OnCurrentlyTrackedQuestChanged";
    inline static constexpr wchar_t field_OnQuestDeactivated[] = L"OnQuestDeactivated";
    inline static constexpr wchar_t field_OnQuestReplicationActorBecameAvailable[] = L"OnQuestReplicationActorBecameAvailable";
    inline static constexpr wchar_t field_OnQuestStartedUntracked[] = L"OnQuestStartedUntracked";
    inline static constexpr wchar_t field_ProcessedCompletionQuests[] = L"ProcessedCompletionQuests";
    inline static constexpr wchar_t field_QuestReplicationActor[] = L"QuestReplicationActor";
    inline static constexpr wchar_t field_SaveObject[] = L"SaveObject";
    inline static constexpr wchar_t field_bInitialized[] = L"bInitialized";
    inline static constexpr wchar_t field_bQuestsLoaded[] = L"bQuestsLoaded";
};

struct type_OL_QuestStateSubsystemSaveHandler
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystemSaveHandler";
};

struct type_OL_QuestSubsystemSaveObject
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestSubsystemSaveObject";
    inline static constexpr wchar_t field_ActiveObjectives[] = L"ActiveObjectives";
    inline static constexpr wchar_t field_ActiveQuests[] = L"ActiveQuests";
    inline static constexpr wchar_t field_CompletedObjectives[] = L"CompletedObjectives";
    inline static constexpr wchar_t field_CompletedQuests[] = L"CompletedQuests";
    inline static constexpr wchar_t field_CurrentlyTrackedQuest[] = L"CurrentlyTrackedQuest";
    inline static constexpr wchar_t field_QuestsReadyForTurnIn[] = L"QuestsReadyForTurnIn";
};

struct type_OL_QuestTrigger_FinishedQuest
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestTrigger_FinishedQuest";
    inline static constexpr wchar_t field_QuestTag[] = L"QuestTag";
};

struct type_OL_QuestVerb
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerb";
};

struct type_OL_QuestVerbAngelscriptBase
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase";
    inline static constexpr wchar_t fn_K2_GetAuxState[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_GetAuxState";
    inline static constexpr wchar_t fn_K2_GetPayloadCategory[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_GetPayloadCategory";
    inline static constexpr wchar_t fn_K2_GetPayloadType[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_GetPayloadType";
    inline static constexpr wchar_t fn_K2_GetToReplicateVerbRepresentationState[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_GetToReplicateVerbRepresentationState";
    inline static constexpr wchar_t fn_K2_GetVerbEditorTitle[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_GetVerbEditorTitle";
    inline static constexpr wchar_t fn_K2_GetVerbState[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_GetVerbState";
    inline static constexpr wchar_t fn_K2_ProcessTrigger[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_ProcessTrigger";
    inline static constexpr wchar_t fn_K2_RemoveWorldState[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_RemoveWorldState";
    inline static constexpr wchar_t fn_K2_SetAuxState[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_SetAuxState";
    inline static constexpr wchar_t fn_K2_SetupAuxState[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_SetupAuxState";
    inline static constexpr wchar_t fn_K2_SetupWorldState[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_SetupWorldState";
    inline static constexpr wchar_t fn_K2_ShouldComplete[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_ShouldComplete";
    inline static constexpr wchar_t fn_K2_Validate[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase:K2_Validate";
};

struct type_OL_QuestVerbNode
{
    inline static constexpr wchar_t path[] = L"/Script/SaltyQuestEditorRuntime.OL_QuestVerbNode";
    inline static constexpr wchar_t field_ReachedActions[] = L"ReachedActions";
    inline static constexpr wchar_t field_Verb[] = L"Verb";
    inline static constexpr wchar_t field_VerbTitle[] = L"VerbTitle";
};

}
