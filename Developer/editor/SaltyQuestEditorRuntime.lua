---@meta
do
--- /Script/SaltyQuestEditorRuntime.EOL_QuestFlowType
---@class TG.Script_SaltyQuestEditorRuntime_EOL_QuestFlowType
---@field And integer
---@field Or integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.EOL_QuestObjectiveEntryDisplayType
---@class TG.Script_SaltyQuestEditorRuntime_EOL_QuestObjectiveEntryDisplayType
---@field Completed integer
---@field Active integer
---@field Locked integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_ActiveObjectiveBundle
---@class TG.Script_SaltyQuestEditorRuntime_OL_ActiveObjectiveBundle
---@field FlowType integer
---@field ObjectiveBundle any
---@field bUsesFlow boolean
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_ActiveObjectiveBundleEntry
---@class TG.Script_SaltyQuestEditorRuntime_OL_ActiveObjectiveBundleEntry
---@field DisplayType integer
---@field NodeID any
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_ActiveQuestObjective
---@class TG.Script_SaltyQuestEditorRuntime_OL_ActiveQuestObjective
---@field AuxState any
---@field QuestObjective TG.Script_SaltyQuestEditorRuntime_OL_QuestObjective
---@field RepresentationState any
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestAction
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestAction
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestActionAngelscriptBase
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestActionAngelscriptBase: TG.Script_SaltyQuestEditorRuntime_OL_QuestAction
---@field K2_CanExecute fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestActionAngelscriptBase, WorldContext: any, PlayerContext: any): boolean
---@field K2_ExecuteAction fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestActionAngelscriptBase, WorldContext: any, PlayerContext: any)
---@field K2_Validate fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestActionAngelscriptBase, ValidationContext: TG.Script_OLUtils_OL_ValidationContext)
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestAsset
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset
---@field EndNode TG.Script_SaltyQuestEditorRuntime_OL_QuestEndNode
---@field HiddenQuest boolean
---@field QuestDescription any
---@field QuestName any
---@field QuestTag any
---@field QuestType any
---@field FindUniqueStartAction fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset, ActionClass: any): TG.Script_SaltyQuestEditorRuntime_OL_QuestAction
---@field GetObjectiveName fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset, ObjectiveID: any): any
---@field GetObjectiveState fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset, WorldContext: any, ObjectiveID: any): any
---@field GetQuestDescription fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset): any
---@field GetQuestName fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset): any
---@field GetQuestTag fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset): any
---@field GetQuestType fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset): any
---@field IsHiddenQuest fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset): boolean
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestBaseNode
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestBaseNode
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestEndNode
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestEndNode: TG.Script_SaltyQuestEditorRuntime_OL_QuestBaseNode
---@field CompletionActions any
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestFlowNode
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestFlowNode: TG.Script_SaltyQuestEditorRuntime_OL_QuestBaseNode
---@field QuestFlowType integer
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestFunctionLibrary
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestFunctionLibrary
---@field GetActiveObjectivesBundleFromQuest fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestFunctionLibrary, WorldContext: any, QuestAsset: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset): any
---@field GetCompletedObjectivesBundleFromQuest fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestFunctionLibrary, WorldContext: any, QuestAsset: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset): any
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestObjective
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestObjective
---@field Objective any
---@field Quest any
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestReplicationActor
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor
---@field ActiveObjectives any
---@field ActiveQuests any
---@field CompletedObjectives any
---@field CompletedQuests any
---@field OnObjectiveActivated any
---@field OnObjectiveCompleted any
---@field OnObjectiveRepresentationChanged any
---@field OnQuestActivated any
---@field OnQuestCompleted any
---@field QuestsReadyForTurnIn any
---@field GetActiveObjectives fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor): any
---@field GetActiveObjectivesForQuest fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Quest: any): any
---@field GetActiveQuests fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor): any
---@field GetCompletedObjectives fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor): any
---@field GetCompletedObjectivesForQuest fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Quest: any): any
---@field GetCompletedQuests fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor): any
---@field GetQuestObjectiveAuxState fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Objective: TG.Script_SaltyQuestEditorRuntime_OL_QuestObjective): any
---@field GetQuestObjectiveState fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Objective: TG.Script_SaltyQuestEditorRuntime_OL_QuestObjective): any
---@field GetQuestsReadyForTurnIn fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor): any
---@field IsObjectiveActive fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Objective: TG.Script_SaltyQuestEditorRuntime_OL_QuestObjective): boolean
---@field IsObjectiveCompleted fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Objective: TG.Script_SaltyQuestEditorRuntime_OL_QuestObjective): boolean
---@field IsQuestActive fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Quest: any): boolean
---@field IsQuestCompleted fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Quest: any): boolean
---@field IsQuestPendingActivation fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Quest: any): boolean
---@field IsQuestReadyForTurnIn fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Quest: any): boolean
---@field MC_ActivateObjective fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Objective: TG.Script_SaltyQuestEditorRuntime_OL_QuestObjective, RepresentationState: any)
---@field MC_ActivateQuest fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Quest: any, EffectingPlayer: any)
---@field MC_CompleteObjective fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Objective: TG.Script_SaltyQuestEditorRuntime_OL_QuestObjective)
---@field MC_CompleteQuest fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Quest: any, EffectingPlayer: any)
---@field MC_MarkQuestReadyForTurnIn fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Quest: any)
---@field MC_OnRepresentationChanged fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Objective: TG.Script_SaltyQuestEditorRuntime_OL_QuestObjective, RepresentationState: any)
---@field OnRep_ActiveQuests fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor, Previous: any)
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestStartCondition
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestStartCondition
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestStartConditionAngelscriptBase
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestStartConditionAngelscriptBase: TG.Script_SaltyQuestEditorRuntime_OL_QuestStartCondition
---@field K2_GetDebugConditionContext fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestStartConditionAngelscriptBase, WorldContextObject: any): any
---@field K2_IsConditionMet fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestStartConditionAngelscriptBase, WorldContext: any): boolean
---@field K2_Validate fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestStartConditionAngelscriptBase, ValidationContext: TG.Script_OLUtils_OL_ValidationContext)
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestStartCondition_And
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestStartCondition_And: TG.Script_SaltyQuestEditorRuntime_OL_QuestStartCondition_Logic
---@field Conditions any
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestStartCondition_CompletedQuest
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestStartCondition_CompletedQuest: TG.Script_SaltyQuestEditorRuntime_OL_QuestStartCondition
---@field QuestTag any
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestStartCondition_Logic
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestStartCondition_Logic: TG.Script_SaltyQuestEditorRuntime_OL_QuestStartCondition
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestStartCondition_Or
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestStartCondition_Or: TG.Script_SaltyQuestEditorRuntime_OL_QuestStartCondition_Logic
---@field Conditions any
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestStartNode
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestStartNode: TG.Script_SaltyQuestEditorRuntime_OL_QuestBaseNode
---@field DebugStartActions any
---@field StartActions any
---@field StartConditions any
---@field Triggers any
---@field bAutoTrack boolean
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestStartTrigger_FinishedQuest
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestStartTrigger_FinishedQuest: TG.Script_OLCallbackSystem_OL_CallbackObjectTriggerBase
---@field QuestTag any
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystem
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestStateSubsystem
---@field CurrentlyTrackedQuest any
---@field LoadedQuests any
---@field OnCurrentlyTrackedQuestChanged any
---@field OnQuestDeactivated any
---@field OnQuestReplicationActorBecameAvailable any
---@field OnQuestStartedUntracked any
---@field ProcessedCompletionQuests any
---@field QuestReplicationActor TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor
---@field SaveObject TG.Script_SaltyQuestEditorRuntime_OL_QuestSubsystemSaveObject
---@field bInitialized boolean
---@field bQuestsLoaded boolean
---@field DevelopmentCompleteQuest fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestStateSubsystem, QuestTag: any, PlayerContext: any)
---@field GetCurrentlyTrackedQuest fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestStateSubsystem): any
---@field GetQuestAssetByTag fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestStateSubsystem, QuestTag: any): TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset
---@field GetQuestReplicationActor fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestStateSubsystem, WorldContext: any): TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor
---@field StartQuests fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestStateSubsystem)
---@field TrackQuest fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestStateSubsystem, QuestTag: any): boolean
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestStateSubsystemSaveHandler
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestStateSubsystemSaveHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestSubsystemSaveObject
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestSubsystemSaveObject
---@field ActiveObjectives any
---@field ActiveQuests any
---@field CompletedObjectives any
---@field CompletedQuests any
---@field CurrentlyTrackedQuest any
---@field QuestsReadyForTurnIn any
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestTrigger_FinishedQuest
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestTrigger_FinishedQuest: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field QuestTag any
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestVerb
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestVerb
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestVerbAngelscriptBase
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerb
---@field K2_GetAuxState fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase, WorldContext: any): any
---@field K2_GetPayloadCategory fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase): any
---@field K2_GetPayloadType fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase): any
---@field K2_GetToReplicateVerbRepresentationState fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase, WorldContext: any): any
---@field K2_GetVerbEditorTitle fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase): any
---@field K2_GetVerbState fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase, WorldContext: any, RepresentationState: any): any
---@field K2_ProcessTrigger fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase, WorldContext: any, Payload: any): boolean
---@field K2_RemoveWorldState fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase, WorldContext: any)
---@field K2_SetAuxState fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase, WorldContext: any, AuxData: any)
---@field K2_SetupAuxState fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase, WorldContext: any): any
---@field K2_SetupWorldState fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase, WorldContext: any, QuestAsset: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset)
---@field K2_ShouldComplete fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase, WorldContext: any): boolean
---@field K2_Validate fun(self: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase, ValidationContext: TG.Script_OLUtils_OL_ValidationContext)
local declaration = {}
end

do
--- /Script/SaltyQuestEditorRuntime.OL_QuestVerbNode
---@class TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbNode: TG.Script_SaltyQuestEditorRuntime_OL_QuestBaseNode
---@field ReachedActions any
---@field Verb TG.Script_SaltyQuestEditorRuntime_OL_QuestVerb
---@field VerbTitle any
local declaration = {}
end
