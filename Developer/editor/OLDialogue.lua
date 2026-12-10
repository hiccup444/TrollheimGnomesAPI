---@meta
do
--- /Script/OLDialogue.EOL_DialogueAnimationLineEndMode
---@class TG.Script_OLDialogue_EOL_DialogueAnimationLineEndMode
---@field KeepAnimation integer
---@field StopAnimation integer
---@field PlaySection integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDialogue.EOL_DialogueConditionOperation
---@class TG.Script_OLDialogue_EOL_DialogueConditionOperation
---@field All integer
---@field Any integer
---@field Not integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogeAudio
---@class TG.Script_OLDialogue_OL_DialogeAudio
---@field Audio any
---@field AudioTarget any
local declaration = {}
end

do
--- /Script/OLDialogue.OL_Dialogue
---@class TG.Script_OLDialogue_OL_Dialogue
---@field ExpectedParticipants any
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueAction
---@class TG.Script_OLDialogue_OL_DialogueAction
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueActionAngelscriptBase
---@class TG.Script_OLDialogue_OL_DialogueActionAngelscriptBase: TG.Script_OLDialogue_OL_DialogueAction
---@field K2_ApplyAction fun(self: TG.Script_OLDialogue_OL_DialogueActionAngelscriptBase, ExecutionContext: TG.Script_OLDialogue_OL_DialogueContext)
---@field K2_DescribeAction fun(self: TG.Script_OLDialogue_OL_DialogueActionAngelscriptBase): any
---@field K2_Validate fun(self: TG.Script_OLDialogue_OL_DialogueActionAngelscriptBase, ValidationContext: TG.Script_OLUtils_OL_ValidationContext)
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueActionNode
---@class TG.Script_OLDialogue_OL_DialogueActionNode: TG.Script_OLDialogue_OL_DialogueBaseNode
---@field Actions any
---@field Condition TG.Script_OLDialogue_OL_DialogueCondition
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueAnimation
---@class TG.Script_OLDialogue_OL_DialogueAnimation
---@field AnimationSectionName any
---@field AnimationTag any
---@field AnimationTarget any
---@field LineEndMode integer
---@field LineEndSection any
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueBaseNode
---@class TG.Script_OLDialogue_OL_DialogueBaseNode
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueChoice
---@class TG.Script_OLDialogue_OL_DialogueChoice
---@field ChoiceText any
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueCondition
---@class TG.Script_OLDialogue_OL_DialogueCondition
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueConditionAngelscriptBase
---@class TG.Script_OLDialogue_OL_DialogueConditionAngelscriptBase: TG.Script_OLDialogue_OL_DialogueCondition
---@field K2_DoesConditionPass fun(self: TG.Script_OLDialogue_OL_DialogueConditionAngelscriptBase, ExecutionContext: TG.Script_OLDialogue_OL_DialogueContext): boolean
---@field K2_Validate fun(self: TG.Script_OLDialogue_OL_DialogueConditionAngelscriptBase, ValidationContext: TG.Script_OLUtils_OL_ValidationContext)
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueConditionComposite
---@class TG.Script_OLDialogue_OL_DialogueConditionComposite: TG.Script_OLDialogue_OL_DialogueCondition
---@field Conditions any
---@field Operation integer
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueContentNode
---@class TG.Script_OLDialogue_OL_DialogueContentNode: TG.Script_OLDialogue_OL_DialogueBaseNode
---@field Choices any
---@field Condition TG.Script_OLDialogue_OL_DialogueCondition
---@field Lines any
---@field Speaker any
---@field bReentryNode boolean
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueContext
---@class TG.Script_OLDialogue_OL_DialogueContext
---@field Dialogue TG.Script_OLDialogue_OL_Dialogue
---@field DialogueInstance TG.Script_OLDialogue_OL_DialogueInstance
---@field Participants any
---@field PrimaryPlayer any
---@field World any
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueDelayedAction
---@class TG.Script_OLDialogue_OL_DialogueDelayedAction
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueDelayedActionNode
---@class TG.Script_OLDialogue_OL_DialogueDelayedActionNode: TG.Script_OLDialogue_OL_DialogueBaseNode
---@field Actions any
---@field Condition TG.Script_OLDialogue_OL_DialogueCondition
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueExampleParticipant
---@class TG.Script_OLDialogue_OL_DialogueExampleParticipant
---@field ParticipantTag any
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueInstance
---@class TG.Script_OLDialogue_OL_DialogueInstance
---@field Context TG.Script_OLDialogue_OL_DialogueContext
---@field LastPresentedState TG.Script_OLDialogue_OL_DialogueState
---@field LocalPlayerController any
---@field OnDialogueFinished any
---@field OnDialogueInterrupted any
---@field OnDialogueLineEndedDelegate any
---@field OnDialogueLineStartedDelegate any
---@field OnDialogueNodeAdvanced any
---@field OnDialogueResumed any
---@field SpeakerTagToActorMap any
---@field State TG.Script_OLDialogue_OL_DialogueState
---@field AbortDialogue fun(self: TG.Script_OLDialogue_OL_DialogueInstance)
---@field GetCurrentDialogueLine fun(self: TG.Script_OLDialogue_OL_DialogueInstance): TG.Script_OLDialogue_OL_DialogueLineContext
---@field GetDialogueContext fun(self: TG.Script_OLDialogue_OL_DialogueInstance): TG.Script_OLDialogue_OL_DialogueContext
---@field HasEnded fun(self: TG.Script_OLDialogue_OL_DialogueInstance): boolean
---@field HasStarted fun(self: TG.Script_OLDialogue_OL_DialogueInstance): boolean
---@field InterruptDialogue fun(self: TG.Script_OLDialogue_OL_DialogueInstance): boolean
---@field IsActive fun(self: TG.Script_OLDialogue_OL_DialogueInstance): boolean
---@field IsInterrupted fun(self: TG.Script_OLDialogue_OL_DialogueInstance): boolean
---@field OnContextActorEndPlay fun(self: TG.Script_OLDialogue_OL_DialogueInstance, Actor: any, EndPlayReason: integer)
---@field OnRep_Context fun(self: TG.Script_OLDialogue_OL_DialogueInstance)
---@field OnRep_State fun(self: TG.Script_OLDialogue_OL_DialogueInstance)
---@field OnSpeakingLineFinished fun(self: TG.Script_OLDialogue_OL_DialogueInstance, bContinueAfterFinish: boolean)
---@field RegisterChoice fun(self: TG.Script_OLDialogue_OL_DialogueInstance, Choice: integer, ExpectedRevision: integer, bWarnOnMissingNextNode: boolean): boolean
---@field ResetDialogue fun(self: TG.Script_OLDialogue_OL_DialogueInstance)
---@field ResumeDialogue fun(self: TG.Script_OLDialogue_OL_DialogueInstance): boolean
---@field Server_AdvanceDialogue fun(self: TG.Script_OLDialogue_OL_DialogueInstance, Choice: integer, ExpectedRevision: integer, bWarnOnMissingNextNode: boolean)
---@field Server_InterruptDialogue fun(self: TG.Script_OLDialogue_OL_DialogueInstance)
---@field Server_ResetDialogue fun(self: TG.Script_OLDialogue_OL_DialogueInstance)
---@field Server_ResumeDialogue fun(self: TG.Script_OLDialogue_OL_DialogueInstance)
---@field Server_StartDialogue fun(self: TG.Script_OLDialogue_OL_DialogueInstance)
---@field StartDialogue fun(self: TG.Script_OLDialogue_OL_DialogueInstance): boolean
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueLine
---@class TG.Script_OLDialogue_OL_DialogueLine
---@field Animations any
---@field Audio any
---@field Line any
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueLineContext
---@class TG.Script_OLDialogue_OL_DialogueLineContext
---@field Choices any
---@field Duration number
---@field Line TG.Script_OLDialogue_OL_DialogueLine
---@field Revision integer
---@field Speaker any
---@field SpeakerName any
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueParticipantInterface
---@class TG.Script_OLDialogue_OL_DialogueParticipantInterface
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueQuitNode
---@class TG.Script_OLDialogue_OL_DialogueQuitNode: TG.Script_OLDialogue_OL_DialogueBaseNode
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueStartNode
---@class TG.Script_OLDialogue_OL_DialogueStartNode: TG.Script_OLDialogue_OL_DialogueBaseNode
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueState
---@class TG.Script_OLDialogue_OL_DialogueState
---@field CachedCurrentNode TG.Script_OLDialogue_OL_DialogueBaseNode
---@field CachedNodeIndex integer
---@field CurrentNodeIndex integer
---@field DialoguePath any
---@field Revision integer
---@field SpeakingLineIndex integer
---@field SpeakingLineTimerHandle any
---@field bActive boolean
---@field bFinished boolean
---@field bInterrupted boolean
---@field bStarted boolean
local declaration = {}
end

do
--- /Script/OLDialogue.OL_DialogueSubsystem
---@class TG.Script_OLDialogue_OL_DialogueSubsystem
---@field SubtitleCharactersPerSecond integer
---@field CreateDialogueInstance fun(self: TG.Script_OLDialogue_OL_DialogueSubsystem, Dialogue: TG.Script_OLDialogue_OL_Dialogue, DialogueInstanceClass: any, PrimaryPlayer: any, Participants: any): TG.Script_OLDialogue_OL_DialogueInstance
---@field GetDialogueInstanceForActor fun(self: TG.Script_OLDialogue_OL_DialogueSubsystem, InActor: any): TG.Script_OLDialogue_OL_DialogueInstance
---@field GetSubtitleDuration fun(self: TG.Script_OLDialogue_OL_DialogueSubsystem, Subtitle: any): number
local declaration = {}
end
