#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLDialogue
{
struct type_EOL_DialogueAnimationLineEndMode
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.EOL_DialogueAnimationLineEndMode";
    inline static constexpr auto value_KeepAnimation = 0;
    inline static constexpr auto value_StopAnimation = 1;
    inline static constexpr auto value_PlaySection = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_EOL_DialogueConditionOperation
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.EOL_DialogueConditionOperation";
    inline static constexpr auto value_All = 0;
    inline static constexpr auto value_Any = 1;
    inline static constexpr auto value_Not = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_OL_DialogeAudio
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogeAudio";
    inline static constexpr wchar_t field_Audio[] = L"Audio";
    inline static constexpr wchar_t field_AudioTarget[] = L"AudioTarget";
};

struct type_OL_Dialogue
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_Dialogue";
    inline static constexpr wchar_t field_ExpectedParticipants[] = L"ExpectedParticipants";
};

struct type_OL_DialogueAction
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueAction";
};

struct type_OL_DialogueActionAngelscriptBase
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueActionAngelscriptBase";
    inline static constexpr wchar_t fn_K2_ApplyAction[] = L"/Script/OLDialogue.OL_DialogueActionAngelscriptBase:K2_ApplyAction";
    inline static constexpr wchar_t fn_K2_DescribeAction[] = L"/Script/OLDialogue.OL_DialogueActionAngelscriptBase:K2_DescribeAction";
    inline static constexpr wchar_t fn_K2_Validate[] = L"/Script/OLDialogue.OL_DialogueActionAngelscriptBase:K2_Validate";
};

struct type_OL_DialogueActionNode
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueActionNode";
    inline static constexpr wchar_t field_Actions[] = L"Actions";
    inline static constexpr wchar_t field_Condition[] = L"Condition";
};

struct type_OL_DialogueAnimation
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueAnimation";
    inline static constexpr wchar_t field_AnimationSectionName[] = L"AnimationSectionName";
    inline static constexpr wchar_t field_AnimationTag[] = L"AnimationTag";
    inline static constexpr wchar_t field_AnimationTarget[] = L"AnimationTarget";
    inline static constexpr wchar_t field_LineEndMode[] = L"LineEndMode";
    inline static constexpr wchar_t field_LineEndSection[] = L"LineEndSection";
};

struct type_OL_DialogueBaseNode
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueBaseNode";
};

struct type_OL_DialogueChoice
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueChoice";
    inline static constexpr wchar_t field_ChoiceText[] = L"ChoiceText";
};

struct type_OL_DialogueCondition
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueCondition";
};

struct type_OL_DialogueConditionAngelscriptBase
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueConditionAngelscriptBase";
    inline static constexpr wchar_t fn_K2_DoesConditionPass[] = L"/Script/OLDialogue.OL_DialogueConditionAngelscriptBase:K2_DoesConditionPass";
    inline static constexpr wchar_t fn_K2_Validate[] = L"/Script/OLDialogue.OL_DialogueConditionAngelscriptBase:K2_Validate";
};

struct type_OL_DialogueConditionComposite
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueConditionComposite";
    inline static constexpr wchar_t field_Conditions[] = L"Conditions";
    inline static constexpr wchar_t field_Operation[] = L"Operation";
};

struct type_OL_DialogueContentNode
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueContentNode";
    inline static constexpr wchar_t field_Choices[] = L"Choices";
    inline static constexpr wchar_t field_Condition[] = L"Condition";
    inline static constexpr wchar_t field_Lines[] = L"Lines";
    inline static constexpr wchar_t field_Speaker[] = L"Speaker";
    inline static constexpr wchar_t field_bReentryNode[] = L"bReentryNode";
};

struct type_OL_DialogueContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueContext";
    inline static constexpr wchar_t field_Dialogue[] = L"Dialogue";
    inline static constexpr wchar_t field_DialogueInstance[] = L"DialogueInstance";
    inline static constexpr wchar_t field_Participants[] = L"Participants";
    inline static constexpr wchar_t field_PrimaryPlayer[] = L"PrimaryPlayer";
    inline static constexpr wchar_t field_World[] = L"World";
};

struct type_OL_DialogueDelayedAction
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueDelayedAction";
};

struct type_OL_DialogueDelayedActionNode
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueDelayedActionNode";
    inline static constexpr wchar_t field_Actions[] = L"Actions";
    inline static constexpr wchar_t field_Condition[] = L"Condition";
};

struct type_OL_DialogueExampleParticipant
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueExampleParticipant";
    inline static constexpr wchar_t field_ParticipantTag[] = L"ParticipantTag";
};

struct type_OL_DialogueInstance
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueInstance";
    inline static constexpr wchar_t fn_AbortDialogue[] = L"/Script/OLDialogue.OL_DialogueInstance:AbortDialogue";
    inline static constexpr wchar_t fn_GetCurrentDialogueLine[] = L"/Script/OLDialogue.OL_DialogueInstance:GetCurrentDialogueLine";
    inline static constexpr wchar_t fn_GetDialogueContext[] = L"/Script/OLDialogue.OL_DialogueInstance:GetDialogueContext";
    inline static constexpr wchar_t fn_HasEnded[] = L"/Script/OLDialogue.OL_DialogueInstance:HasEnded";
    inline static constexpr wchar_t fn_HasStarted[] = L"/Script/OLDialogue.OL_DialogueInstance:HasStarted";
    inline static constexpr wchar_t fn_InterruptDialogue[] = L"/Script/OLDialogue.OL_DialogueInstance:InterruptDialogue";
    inline static constexpr wchar_t fn_IsActive[] = L"/Script/OLDialogue.OL_DialogueInstance:IsActive";
    inline static constexpr wchar_t fn_IsInterrupted[] = L"/Script/OLDialogue.OL_DialogueInstance:IsInterrupted";
    inline static constexpr wchar_t fn_OnContextActorEndPlay[] = L"/Script/OLDialogue.OL_DialogueInstance:OnContextActorEndPlay";
    inline static constexpr wchar_t fn_OnRep_Context[] = L"/Script/OLDialogue.OL_DialogueInstance:OnRep_Context";
    inline static constexpr wchar_t fn_OnRep_State[] = L"/Script/OLDialogue.OL_DialogueInstance:OnRep_State";
    inline static constexpr wchar_t fn_OnSpeakingLineFinished[] = L"/Script/OLDialogue.OL_DialogueInstance:OnSpeakingLineFinished";
    inline static constexpr wchar_t fn_RegisterChoice[] = L"/Script/OLDialogue.OL_DialogueInstance:RegisterChoice";
    inline static constexpr wchar_t fn_ResetDialogue[] = L"/Script/OLDialogue.OL_DialogueInstance:ResetDialogue";
    inline static constexpr wchar_t fn_ResumeDialogue[] = L"/Script/OLDialogue.OL_DialogueInstance:ResumeDialogue";
    inline static constexpr wchar_t fn_Server_AdvanceDialogue[] = L"/Script/OLDialogue.OL_DialogueInstance:Server_AdvanceDialogue";
    inline static constexpr wchar_t fn_Server_InterruptDialogue[] = L"/Script/OLDialogue.OL_DialogueInstance:Server_InterruptDialogue";
    inline static constexpr wchar_t fn_Server_ResetDialogue[] = L"/Script/OLDialogue.OL_DialogueInstance:Server_ResetDialogue";
    inline static constexpr wchar_t fn_Server_ResumeDialogue[] = L"/Script/OLDialogue.OL_DialogueInstance:Server_ResumeDialogue";
    inline static constexpr wchar_t fn_Server_StartDialogue[] = L"/Script/OLDialogue.OL_DialogueInstance:Server_StartDialogue";
    inline static constexpr wchar_t fn_StartDialogue[] = L"/Script/OLDialogue.OL_DialogueInstance:StartDialogue";
    inline static constexpr wchar_t field_Context[] = L"Context";
    inline static constexpr wchar_t field_LastPresentedState[] = L"LastPresentedState";
    inline static constexpr wchar_t field_LocalPlayerController[] = L"LocalPlayerController";
    inline static constexpr wchar_t field_OnDialogueFinished[] = L"OnDialogueFinished";
    inline static constexpr wchar_t field_OnDialogueInterrupted[] = L"OnDialogueInterrupted";
    inline static constexpr wchar_t field_OnDialogueLineEndedDelegate[] = L"OnDialogueLineEndedDelegate";
    inline static constexpr wchar_t field_OnDialogueLineStartedDelegate[] = L"OnDialogueLineStartedDelegate";
    inline static constexpr wchar_t field_OnDialogueNodeAdvanced[] = L"OnDialogueNodeAdvanced";
    inline static constexpr wchar_t field_OnDialogueResumed[] = L"OnDialogueResumed";
    inline static constexpr wchar_t field_SpeakerTagToActorMap[] = L"SpeakerTagToActorMap";
    inline static constexpr wchar_t field_State[] = L"State";
};

struct type_OL_DialogueLine
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueLine";
    inline static constexpr wchar_t field_Animations[] = L"Animations";
    inline static constexpr wchar_t field_Audio[] = L"Audio";
    inline static constexpr wchar_t field_Line[] = L"Line";
};

struct type_OL_DialogueLineContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueLineContext";
    inline static constexpr wchar_t field_Choices[] = L"Choices";
    inline static constexpr wchar_t field_Duration[] = L"Duration";
    inline static constexpr wchar_t field_Line[] = L"Line";
    inline static constexpr wchar_t field_Revision[] = L"Revision";
    inline static constexpr wchar_t field_Speaker[] = L"Speaker";
    inline static constexpr wchar_t field_SpeakerName[] = L"SpeakerName";
};

struct type_OL_DialogueParticipantInterface
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueParticipantInterface";
};

struct type_OL_DialogueQuitNode
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueQuitNode";
};

struct type_OL_DialogueStartNode
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueStartNode";
};

struct type_OL_DialogueState
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueState";
    inline static constexpr wchar_t field_CachedCurrentNode[] = L"CachedCurrentNode";
    inline static constexpr wchar_t field_CachedNodeIndex[] = L"CachedNodeIndex";
    inline static constexpr wchar_t field_CurrentNodeIndex[] = L"CurrentNodeIndex";
    inline static constexpr wchar_t field_DialoguePath[] = L"DialoguePath";
    inline static constexpr wchar_t field_Revision[] = L"Revision";
    inline static constexpr wchar_t field_SpeakingLineIndex[] = L"SpeakingLineIndex";
    inline static constexpr wchar_t field_SpeakingLineTimerHandle[] = L"SpeakingLineTimerHandle";
    inline static constexpr wchar_t field_bActive[] = L"bActive";
    inline static constexpr wchar_t field_bFinished[] = L"bFinished";
    inline static constexpr wchar_t field_bInterrupted[] = L"bInterrupted";
    inline static constexpr wchar_t field_bStarted[] = L"bStarted";
};

struct type_OL_DialogueSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLDialogue.OL_DialogueSubsystem";
    inline static constexpr wchar_t fn_CreateDialogueInstance[] = L"/Script/OLDialogue.OL_DialogueSubsystem:CreateDialogueInstance";
    inline static constexpr wchar_t fn_GetDialogueInstanceForActor[] = L"/Script/OLDialogue.OL_DialogueSubsystem:GetDialogueInstanceForActor";
    inline static constexpr wchar_t fn_GetSubtitleDuration[] = L"/Script/OLDialogue.OL_DialogueSubsystem:GetSubtitleDuration";
    inline static constexpr wchar_t field_SubtitleCharactersPerSecond[] = L"SubtitleCharactersPerSecond";
};

}
