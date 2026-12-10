---@meta
do
--- /Script/VallhundGame.AOL_CaveHallActor
---@class TG.Script_VallhundGame_AOL_CaveHallActor
---@field BoxComponent any
---@field SizeX number
---@field SizeY number
---@field SizeZ number
local declaration = {}
end

do
--- /Script/VallhundGame.AbilityAsync_WaitAbilityAdded
---@class TG.Script_VallhundGame_AbilityAsync_WaitAbilityAdded
---@field OnAdded any
---@field OnAbilityAddedCallback fun(self: TG.Script_VallhundGame_AbilityAsync_WaitAbilityAdded, AbilitySpec: any)
---@field WaitAbilityAddedToActor fun(self: TG.Script_VallhundGame_AbilityAsync_WaitAbilityAdded, TargetActor: any, AbilityClass: any, TriggerOnce: boolean, TriggerIfInitiallyOwned: boolean): TG.Script_VallhundGame_AbilityAsync_WaitAbilityAdded
local declaration = {}
end

do
--- /Script/VallhundGame.AbilityAsync_WaitAbilityInstanceActivated
---@class TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceActivated
---@field OnInstanceActivated any
---@field OnAbilityInstanceActivatedCallback fun(self: TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceActivated, GameplayAbility: any)
---@field WaitAbilityActivatedActivated fun(self: TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceActivated, TargetActor: any, GameplayAbility: any, TriggerOnce: boolean, TriggerIfInitiallyActivated: boolean): TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceActivated
local declaration = {}
end

do
--- /Script/VallhundGame.AbilityAsync_WaitAbilityInstanceEnded
---@class TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceEnded
---@field OnInstanceEnded any
---@field OnAbilityInstanceEndedCallback fun(self: TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceEnded, GameplayAbility: any)
---@field WaitAbilityEndedEnded fun(self: TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceEnded, TargetActor: any, GameplayAbility: any, TriggerOnce: boolean): TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceEnded
local declaration = {}
end

do
--- /Script/VallhundGame.AbilityAsync_WaitAbilityInstanceFailed
---@class TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceFailed
---@field OnInstanceFailed any
---@field OnAbilityInstanceFailedCallback fun(self: TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceFailed, GameplayAbility: any, FailedReasonTags: any)
---@field WaitAbilityFailedFailed fun(self: TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceFailed, TargetActor: any, GameplayAbility: any, TriggerOnce: boolean): TG.Script_VallhundGame_AbilityAsync_WaitAbilityInstanceFailed
local declaration = {}
end

do
--- /Script/VallhundGame.AbilityAsync_WaitActiveGameplayEffectAdded
---@class TG.Script_VallhundGame_AbilityAsync_WaitActiveGameplayEffectAdded
---@field OnAdded any
---@field WaitActiveGameplayEffectAddedToActor fun(self: TG.Script_VallhundGame_AbilityAsync_WaitActiveGameplayEffectAdded, TargetActor: any, TriggerOnce: boolean): TG.Script_VallhundGame_AbilityAsync_WaitActiveGameplayEffectAdded
local declaration = {}
end

do
--- /Script/VallhundGame.AbilityAsync_WaitActiveGameplayEffectRemoved
---@class TG.Script_VallhundGame_AbilityAsync_WaitActiveGameplayEffectRemoved
---@field OnRemoved any
---@field WaitActiveGameplayEffectRemovedFromActor fun(self: TG.Script_VallhundGame_AbilityAsync_WaitActiveGameplayEffectRemoved, TargetActor: any, ActiveEffectHandle: any): TG.Script_VallhundGame_AbilityAsync_WaitActiveGameplayEffectRemoved
local declaration = {}
end

do
--- /Script/VallhundGame.AbilityAsync_WaitAttributesChanged
---@class TG.Script_VallhundGame_AbilityAsync_WaitAttributesChanged
---@field Changed any
---@field WaitForAttributesChanged fun(self: TG.Script_VallhundGame_AbilityAsync_WaitAttributesChanged, TargetActor: any, Attributes: any, Trigger: integer): TG.Script_VallhundGame_AbilityAsync_WaitAttributesChanged
local declaration = {}
end

do
--- /Script/VallhundGame.AbilityAsync_WaitGameplayTagContainerChanged
---@class TG.Script_VallhundGame_AbilityAsync_WaitGameplayTagContainerChanged
---@field TagContainerChanged any
---@field TagContainerWithArgsChanged any
---@field WaitGameplayTagContainerChanged fun(self: TG.Script_VallhundGame_AbilityAsync_WaitGameplayTagContainerChanged, TargetActor: any, TagContainer: any): TG.Script_VallhundGame_AbilityAsync_WaitGameplayTagContainerChanged
local declaration = {}
end

do
--- /Script/VallhundGame.AbilitySystemComponentDataAsset
---@class TG.Script_VallhundGame_AbilitySystemComponentDataAsset: TG.Script_VallhundGame_CharacterComponentDataAsset
---@field AbilitySets any
---@field DefaultBlockTags any
---@field DefaultFactionTag any
---@field InputConfigs any
local declaration = {}
end

do
--- /Script/VallhundGame.ActivityContextDebugData
---@class TG.Script_VallhundGame_ActivityContextDebugData
---@field DebugStrings any
---@field DrawLocation any
local declaration = {}
end

do
--- /Script/VallhundGame.ActivityDefinitionContext
---@class TG.Script_VallhundGame_ActivityDefinitionContext
---@field ActivityContext TG.Script_VallhundGame_OL_ActivityContext
local declaration = {}
end

do
--- /Script/VallhundGame.ActivityRequestContext
---@class TG.Script_VallhundGame_ActivityRequestContext
---@field OptionalPayload any
---@field Performer any
---@field Station any
local declaration = {}
end

do
--- /Script/VallhundGame.AgentMovementData
---@class TG.Script_VallhundGame_AgentMovementData
---@field BreakingDistance number
---@field CurrentGridTile TG.Script_VallhundGame_VallhundTile
---@field CurrentLocation any
---@field CurrentTile TG.Script_VallhundGame_VallhundTile
---@field ForwardVector any
---@field IsAccelerationBased boolean
---@field ShouldDecelerate boolean
local declaration = {}
end

do
--- /Script/VallhundGame.AssetType
---@class TG.Script_VallhundGame_AssetType
---@field Assemblies TG.Script_VallhundGame_PCGAssemblyCollectionPrimaryDataAsset
---@field AssetType integer
---@field Meshes TG.Script_VallhundGame_PCGMicroBiomeMeshCollection
---@field Resources TG.Script_VallhundGame_ResourceCollectionPrimaryDataAsset
---@field SizeCategory integer
local declaration = {}
end

do
--- /Script/VallhundGame.BehaviourComponentDataAsset
---@class TG.Script_VallhundGame_BehaviourComponentDataAsset: TG.Script_VallhundGame_CharacterComponentDataAsset
---@field AIController any
---@field BaseStateTree any
---@field BehaviorContextFactory any
---@field BehaviourTree any
---@field BrainKind integer
---@field ScriptableBehavior any
local declaration = {}
end

do
--- /Script/VallhundGame.BtAbilityRequest
---@class TG.Script_VallhundGame_BtAbilityRequest
---@field ASC any
---@field Ability any
---@field OwnerNode any
---@field Cancel fun(self: TG.Script_VallhundGame_BtAbilityRequest, bAcknowledgeWhenReleased: boolean): boolean
---@field GetAbility fun(self: TG.Script_VallhundGame_BtAbilityRequest): any
---@field GetResult fun(self: TG.Script_VallhundGame_BtAbilityRequest): integer
---@field Start fun(self: TG.Script_VallhundGame_BtAbilityRequest, Node: TG.Script_OLBehaviorTree_BtRuntimeNode, AbilitySystem: any, AbilityClass: any, Payload: any, TimeoutSeconds: number, bInRequireSuccessfulCompletion: boolean): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.BtCombatAbilityLease
---@class TG.Script_VallhundGame_BtCombatAbilityLease
---@field Owned any
---@field Activate fun(self: TG.Script_VallhundGame_BtCombatAbilityLease, Handle: any): boolean
---@field Cancel fun(self: TG.Script_VallhundGame_BtCombatAbilityLease, bAcknowledgeWhenReleased: boolean): boolean
---@field Owns fun(self: TG.Script_VallhundGame_BtCombatAbilityLease, Ability: any): boolean
---@field SendEvent fun(self: TG.Script_VallhundGame_BtCombatAbilityLease, Tag: any, Payload: any): integer
---@field Start fun(self: TG.Script_VallhundGame_BtCombatAbilityLease, Node: TG.Script_OLBehaviorTree_BtRuntimeNode, AbilitySystem: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.BtFocusScope
---@class TG.Script_VallhundGame_BtFocusScope
---@field Release fun(self: TG.Script_VallhundGame_BtFocusScope)
---@field SetPoint fun(self: TG.Script_VallhundGame_BtFocusScope, Point: any)
---@field SetTarget fun(self: TG.Script_VallhundGame_BtFocusScope, Target: any)
---@field Start fun(self: TG.Script_VallhundGame_BtFocusScope, InPawn: any, InController: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.BtGameplayAsyncEvents
---@class TG.Script_VallhundGame_BtGameplayAsyncEvents
---@field Matches fun(self: TG.Script_VallhundGame_BtGameplayAsyncEvents, Event: TG.Script_OLBehaviorTree_BtEvent, Source: any): boolean
---@field Send fun(self: TG.Script_VallhundGame_BtGameplayAsyncEvents, Node: TG.Script_OLBehaviorTree_BtRuntimeNode, Source: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.BtGameplayAsyncSignal
---@class TG.Script_VallhundGame_BtGameplayAsyncSignal
local declaration = {}
end

do
--- /Script/VallhundGame.BtGameplayAsyncSource
---@class TG.Script_VallhundGame_BtGameplayAsyncSource
---@field Source any
local declaration = {}
end

do
--- /Script/VallhundGame.BtNavigationPathQuery
---@class TG.Script_VallhundGame_BtNavigationPathQuery
---@field Navigation any
---@field Owner any
---@field Cancel fun(self: TG.Script_VallhundGame_BtNavigationPathQuery)
---@field GetResult fun(self: TG.Script_VallhundGame_BtNavigationPathQuery): integer
---@field HasNoCompletePath fun(self: TG.Script_VallhundGame_BtNavigationPathQuery): boolean
---@field MatchesEvent fun(self: TG.Script_VallhundGame_BtNavigationPathQuery, Event: TG.Script_OLBehaviorTree_BtEvent): boolean
---@field Start fun(self: TG.Script_VallhundGame_BtNavigationPathQuery, Controller: any, StartLocation: any, EndLocation: any, Node: TG.Script_OLBehaviorTree_BtRuntimeNode, Filter: any, BoundsCenter: any, BoundsExtent: any, BoundsRadius: number): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.ButtonWithTextData
---@class TG.Script_VallhundGame_ButtonWithTextData
---@field ButtonData TG.Script_VallhundGame_DebugButtonData
local declaration = {}
end

do
--- /Script/VallhundGame.CameraComponentDataAsset
---@class TG.Script_VallhundGame_CameraComponentDataAsset: TG.Script_VallhundGame_CharacterComponentDataAsset
---@field HeightOffsetCurve any
---@field InputActionLook any
---@field PPVignetteMaterial any
---@field PPXRayMaterial any
---@field SideOffsetCurve any
local declaration = {}
end

do
--- /Script/VallhundGame.CharacterComponentDataAsset
---@class TG.Script_VallhundGame_CharacterComponentDataAsset: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field ReceiveIsDataValid fun(self: TG.Script_VallhundGame_CharacterComponentDataAsset, OutErrorMessage: string): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.CharacterPrimaryDataAsset
---@class TG.Script_VallhundGame_CharacterPrimaryDataAsset: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field BaseCustomizationPresets any
---@field Character any
---@field CharacterTag any
---@field RotinnSkinParameterOverrideAsset any
---@field StartEquipment any
---@field GetComponentDataAssets fun(self: TG.Script_VallhundGame_CharacterPrimaryDataAsset, OutArray: any)
---@field GetDataAssetForComponent fun(self: TG.Script_VallhundGame_CharacterPrimaryDataAsset, InClassType: any): TG.Script_VallhundGame_CharacterComponentDataAsset
local declaration = {}
end

do
--- /Script/VallhundGame.CharacterSpawnRequest
---@class TG.Script_VallhundGame_CharacterSpawnRequest
---@field CharacterCustomization any
---@field CharacterSpawnTarget TG.Script_VallhundGame_CharacterSpawnTarget
---@field CharacterTag any
---@field DeferredSpawning boolean
---@field ExplicitCharacter any
---@field SpawnSameFrame boolean
---@field UseRotationForSpawning boolean
---@field bFindGroundAtSpawn boolean
local declaration = {}
end

do
--- /Script/VallhundGame.CharacterSpawnTarget
---@class TG.Script_VallhundGame_CharacterSpawnTarget
---@field TargetActor any
---@field TargetComponent any
---@field TargetLocation any
---@field TargetRotation any
---@field TargetTransform any
---@field TargetType integer
local declaration = {}
end

do
--- /Script/VallhundGame.ChildFiltering
---@class TG.Script_VallhundGame_ChildFiltering
---@field DistanceFadeNoise number
---@field KnockoutMax number
---@field KnockoutMin number
---@field MaxChildAmount integer
---@field SlopeFilterMax number
---@field SlopeFilterMin number
---@field SpatialNoiseMax number
---@field SpatialNoiseMin number
---@field SpatialNoiseScale number
local declaration = {}
end

do
--- /Script/VallhundGame.ChildPlacement
---@class TG.Script_VallhundGame_ChildPlacement
---@field AssetRatio number
---@field AssetSpawnRadius number
---@field HeightOffsetMax number
---@field HeightOffsetMin number
local declaration = {}
end

do
--- /Script/VallhundGame.ColoredText
---@class TG.Script_VallhundGame_ColoredText
---@field Color any
---@field Text string
---@field TextLocation any
local declaration = {}
end

do
--- /Script/VallhundGame.CommonActivatableWidgetContainerSingle
---@class TG.Script_VallhundGame_CommonActivatableWidgetContainerSingle
---@field OnDisplayedWidgetChangedDelegate any
---@field RecieveOnDisplayedWidgetChanged fun(self: TG.Script_VallhundGame_CommonActivatableWidgetContainerSingle, Widget: any)
local declaration = {}
end

do
--- /Script/VallhundGame.CommonGameplayEffects
---@class TG.Script_VallhundGame_CommonGameplayEffects
---@field GameplayEffects any
local declaration = {}
end

do
--- /Script/VallhundGame.DebugButtonData
---@class TG.Script_VallhundGame_DebugButtonData
---@field FValue number
---@field ID integer
---@field IValue integer
---@field TagValue any
---@field bValue boolean
local declaration = {}
end

do
--- /Script/VallhundGame.DebugData
---@class TG.Script_VallhundGame_DebugData
---@field DebugButtons any
---@field Headline any
---@field TitlesWithParagraphs any
local declaration = {}
end

do
--- /Script/VallhundGame.EActivityContextState
---@class TG.Script_VallhundGame_EActivityContextState
---@field Ready integer
---@field Continue integer
---@field End integer
---@field EActivityContextState_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EAssetTypeEnum
---@class TG.Script_VallhundGame_EAssetTypeEnum
---@field Resource integer
---@field Assembly integer
---@field Mesh integer
---@field EAssetTypeEnum_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ECharacterGender
---@class TG.Script_VallhundGame_ECharacterGender
---@field Male integer
---@field Female integer
---@field ECharacterGender_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ECharacterSpawnTargetType
---@class TG.Script_VallhundGame_ECharacterSpawnTargetType
---@field Actor integer
---@field Component integer
---@field Location integer
---@field Transform integer
---@field ECharacterSpawnTargetType_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ECheatExecutionTime
---@class TG.Script_VallhundGame_ECheatExecutionTime
---@field OnCheatManagerCreated integer
---@field OnPlayerPawnPossession integer
---@field ECheatExecutionTime_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EColorBlindMode
---@class TG.Script_VallhundGame_EColorBlindMode
---@field Off integer
---@field Deuteranope integer
---@field Protanope integer
---@field Tritanope integer
---@field EColorBlindMode_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ECustomMovementMode
---@class TG.Script_VallhundGame_ECustomMovementMode
---@field CMOVE_Climbing integer
---@field CMOVE_Sliding integer
---@field CMOVE_Flight integer
---@field CMOVE_Zipline integer
---@field CMOVE_Parachute integer
---@field CMOVE_External integer
---@field CMOVE_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ECustomizationValueType
---@class TG.Script_VallhundGame_ECustomizationValueType
---@field Empty integer
---@field Mesh integer
---@field Parameter integer
---@field AttachSocket integer
---@field ECustomizationValueType_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EEnvironmentParameterCustomizationType
---@class TG.Script_VallhundGame_EEnvironmentParameterCustomizationType
---@field All integer
---@field PostProcess integer
---@field SkyLight integer
---@field SkyAtmosphere integer
---@field ExponentialHeightFog integer
---@field DirectionalLight integer
---@field EEnvironmentParameterCustomizationType_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EImpactPointComplexityType
---@class TG.Script_VallhundGame_EImpactPointComplexityType
---@field NoData integer
---@field Overlap integer
---@field NoOverlap integer
---@field CorrectedOverlap integer
---@field EImpactPointComplexityType_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EImpactPointType
---@class TG.Script_VallhundGame_EImpactPointType
---@field NotSet integer
---@field NoImpactPoint integer
---@field FoundImpactPoint integer
---@field FoundImpactPointWrongTile integer
---@field FoundImpactPointOppositeNormal integer
---@field IsOverlapping integer
---@field IsOverlappingOutsideGrid integer
---@field EImpactPointType_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ELandingMode
---@class TG.Script_VallhundGame_ELandingMode
---@field NoLanding integer
---@field NormalLanding integer
---@field HardLanding integer
---@field CriticalLanding integer
---@field ELandingMode_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_BrainKind
---@class TG.Script_VallhundGame_EOL_BrainKind
---@field LegacyStateTree integer
---@field ScriptableBehaviorTree integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_ConsoleEngineValueSource
---@class TG.Script_VallhundGame_EOL_ConsoleEngineValueSource
---@field Classes integer
---@field ActorNames integer
---@field ActorClasses integer
---@field AbilityActivation integer
---@field ActiveAbilities integer
---@field ActiveEffects integer
---@field Maps integer
---@field StreamingLevels integer
---@field Keys integer
---@field AxisKeys integer
---@field Axes integer
---@field CheatScripts integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_CustomizationAssetReleasableState
---@class TG.Script_VallhundGame_EOL_CustomizationAssetReleasableState
---@field Data integer
---@field Testing integer
---@field Releasable integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_CustomizationAssetType
---@class TG.Script_VallhundGame_EOL_CustomizationAssetType
---@field Mesh integer
---@field Parameter integer
---@field Deform integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_DisplayablePerformanceStat
---@class TG.Script_VallhundGame_EOL_DisplayablePerformanceStat
---@field ClientFPS integer
---@field ServerFPS integer
---@field IdleTime integer
---@field FrameTime integer
---@field FrameTime_GameThread integer
---@field FrameTime_RenderThread integer
---@field FrameTime_RHIThread integer
---@field FrameTime_GPU integer
---@field Ping integer
---@field PacketLoss_Incoming integer
---@field PacketLoss_Outgoing integer
---@field PacketRate_Incoming integer
---@field PacketRate_Outgoing integer
---@field PacketSize_Incoming integer
---@field PacketSize_Outgoing integer
---@field Count integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_EncounterCharacterClass
---@class TG.Script_VallhundGame_EOL_EncounterCharacterClass
---@field Light integer
---@field Medium integer
---@field Heavy integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_FramePacingMode
---@class TG.Script_VallhundGame_EOL_FramePacingMode
---@field DesktopStyle integer
---@field ConsoleStyle integer
---@field MobileStyle integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_GodFeature
---@class TG.Script_VallhundGame_EOL_GodFeature
---@field Invulnerability integer
---@field FreeCraftingAndConstruction integer
---@field InfiniteStamina integer
---@field AllRecipes integer
---@field IgnoreNegativeBuffs integer
---@field Count integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_InitialBrain
---@class TG.Script_VallhundGame_EOL_InitialBrain
---@field CharacterDefault integer
---@field LegacyStateTree integer
---@field ScriptableBehaviorTree integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_RevelDebugActionType
---@class TG.Script_VallhundGame_EOL_RevelDebugActionType
---@field None integer
---@field DumpAll integer
---@field ValidateAll integer
---@field InitializeIdentity integer
---@field JoinRevel integer
---@field LeaveRevel integer
---@field SetProgression integer
---@field SetLogicalLocation integer
---@field ReleaseAvatar integer
---@field RefreshDwellingStructures integer
---@field ProbeCompetingProviders integer
---@field ProbeImmediateRelease integer
---@field CompareAuthorityGraph integer
---@field TeleportToDwelling integer
---@field TeleportToAvatar integer
---@field ClearEvents integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_RevelDebugSeverity
---@class TG.Script_VallhundGame_EOL_RevelDebugSeverity
---@field Info integer
---@field Warning integer
---@field Error integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_RevelDebugTab
---@class TG.Script_VallhundGame_EOL_RevelDebugTab
---@field Overview integer
---@field Revels integer
---@field Dwellings integer
---@field Identities integer
---@field Representations integer
---@field Structures integer
---@field Verification integer
---@field Validation integer
---@field Events integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_StreamWaterDetection
---@class TG.Script_VallhundGame_EOL_StreamWaterDetection
---@field WorldHeight integer
---@field PointAttribute integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_StructureRealizationMode
---@class TG.Script_VallhundGame_EOL_StructureRealizationMode
---@field LevelOwned integer
---@field CellMerged integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_TimedAttributeEffectIssue
---@class TG.Script_VallhundGame_EOL_TimedAttributeEffectIssue
---@field None integer
---@field MissingScriptParent integer
---@field InvalidDuration integer
---@field Stacking integer
---@field PeriodicOrExecutionEffect integer
---@field InvalidAttribute integer
---@field BlueprintMechanicsOverride integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_VaesenIdentityLibraryPhase
---@class TG.Script_VallhundGame_EOL_VaesenIdentityLibraryPhase
---@field Uninitialized integer
---@field Loading integer
---@field Ready integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_VaesenIdentityType
---@class TG.Script_VallhundGame_EOL_VaesenIdentityType
---@field RandomizedVaesen integer
---@field AuthoredVaesen integer
---@field Gnome integer
---@field Player integer
---@field Invalid integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_VaesenInitialWorldPlacement
---@class TG.Script_VallhundGame_EOL_VaesenInitialWorldPlacement
---@field CampsiteSystem integer
---@field NoAvatar integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EOL_VaesenWorldPlacement
---@class TG.Script_VallhundGame_EOL_VaesenWorldPlacement
---@field CampsiteSystem integer
---@field NoAvatar integer
---@field Player integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EPathConnectionType
---@class TG.Script_VallhundGame_EPathConnectionType
---@field None integer
---@field Walkable integer
---@field Slope integer
---@field Climbable integer
---@field Air integer
---@field EPathConnectionType_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EPathPlanRequestResult
---@class TG.Script_VallhundGame_EPathPlanRequestResult
---@field Success_PathFound integer
---@field Success_AlreadyAtGoal integer
---@field Failed_InvalidGridTilePart integer
---@field Failed_Invalid integer
---@field Failed_NoValidPath integer
---@field Failed_NoPathTiles integer
---@field Failed_StuckOnTileWithoutConnections integer
---@field EPathPlanRequestResult_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EProfilingMethod
---@class TG.Script_VallhundGame_EProfilingMethod
---@field None integer
---@field CSV integer
---@field Insights integer
---@field EProfilingMethod_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ERopeElevatorState
---@class TG.Script_VallhundGame_ERopeElevatorState
---@field Idle integer
---@field GoingUp integer
---@field Returning integer
---@field Max integer
local declaration = {}
end

do
--- /Script/VallhundGame.ESequenceState
---@class TG.Script_VallhundGame_ESequenceState
---@field Idle integer
---@field Recording integer
---@field Playing integer
---@field ESequenceState_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ESignificanceLevel
---@class TG.Script_VallhundGame_ESignificanceLevel
---@field LowSignificance integer
---@field MediumSignificance integer
---@field HighSignificance integer
---@field ESignificanceLevel_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ESizeCategory
---@class TG.Script_VallhundGame_ESizeCategory
---@field Huge integer
---@field Large integer
---@field Medium integer
---@field Small integer
---@field Tiny integer
---@field Detail integer
---@field ESizeCategory_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ESupportedInputTypeFlags
---@class TG.Script_VallhundGame_ESupportedInputTypeFlags
---@field MouseAndKeyboard integer
---@field Gamepad integer
---@field Touch integer
---@field ESupportedInputTypeFlags_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ETileAnchor
---@class TG.Script_VallhundGame_ETileAnchor
---@field TopFrontLeft integer
---@field TopFrontRight integer
---@field TopBackLeft integer
---@field TopBackRight integer
---@field BottomFrontLeft integer
---@field BottomFrontRight integer
---@field BottomBackLeft integer
---@field BottomBackRight integer
---@field MidTopFront integer
---@field MidTopBack integer
---@field MidTopLeft integer
---@field MidTopRight integer
---@field MidBottomFront integer
---@field MidBottomBack integer
---@field MidBottomLeft integer
---@field MidBottomRight integer
---@field MidFrontLeft integer
---@field MidFrontRight integer
---@field MidBackLeft integer
---@field MidBackRight integer
---@field CenterTop integer
---@field CenterBottom integer
---@field CenterFront integer
---@field CenterBack integer
---@field CenterLeft integer
---@field CenterRight integer
---@field Center integer
---@field ETileAnchor_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ETileDirection
---@class TG.Script_VallhundGame_ETileDirection
---@field Left integer
---@field Right integer
---@field Backward integer
---@field Forward integer
---@field Down integer
---@field Up integer
---@field UpLeft integer
---@field UpRight integer
---@field DownLeft integer
---@field DownRight integer
---@field ForwardLeft integer
---@field ForwardRight integer
---@field ForwardDown integer
---@field ForwardUp integer
---@field BackwardLeft integer
---@field BackwardRight integer
---@field BackwardDown integer
---@field BackwardUp integer
---@field ForwardUpLeft integer
---@field ForwardUpRight integer
---@field ForwardDownLeft integer
---@field ForwardDownRight integer
---@field BackwardUpLeft integer
---@field BackwardUpRight integer
---@field BackwardDownLeft integer
---@field BackwardDownRight integer
---@field ETileDirection_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ETileSurfaceType
---@class TG.Script_VallhundGame_ETileSurfaceType
---@field Unknown integer
---@field Walkable integer
---@field Crouchable integer
---@field Climbable integer
---@field Hangable integer
---@field Swimmable integer
---@field Slideable integer
---@field Jumpable integer
---@field NonNavigable integer
---@field Doorway integer
---@field Teleportable integer
---@field Droppable integer
---@field Obstacle integer
---@field ETileSurfaceType_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ETraceShape
---@class TG.Script_VallhundGame_ETraceShape
---@field Line integer
---@field Sphere integer
---@field Capsule integer
---@field Box integer
---@field ETraceShape_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.ETraceType
---@class TG.Script_VallhundGame_ETraceType
---@field Single integer
---@field Multi integer
---@field Any integer
---@field Blocking integer
---@field ETraceType_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EVallhundAbilityActivationPolicy
---@class TG.Script_VallhundGame_EVallhundAbilityActivationPolicy
---@field OnInputTriggered integer
---@field WhileInputActive integer
---@field OnSpawn integer
---@field OnGive integer
---@field EVallhundAbilityActivationPolicy_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EVallhundAllowBackgroundAudioSetting
---@class TG.Script_VallhundGame_EVallhundAllowBackgroundAudioSetting
---@field Off integer
---@field AllSounds integer
---@field Num integer
---@field EVallhundAllowBackgroundAudioSetting_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EVallhundBuildConfiguration
---@class TG.Script_VallhundGame_EVallhundBuildConfiguration
---@field Unknown integer
---@field Debug integer
---@field DebugGame integer
---@field Development integer
---@field Shipping integer
---@field Test integer
---@field EVallhundBuildConfiguration_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EVallhundDisplayablePerformanceStat
---@class TG.Script_VallhundGame_EVallhundDisplayablePerformanceStat
---@field ClientFPS integer
---@field ServerFPS integer
---@field IdleTime integer
---@field FrameTime integer
---@field FrameTime_GameThread integer
---@field FrameTime_RenderThread integer
---@field FrameTime_RHIThread integer
---@field FrameTime_GPU integer
---@field Ping integer
---@field PacketLoss_Incoming integer
---@field PacketLoss_Outgoing integer
---@field PacketRate_Incoming integer
---@field PacketRate_Outgoing integer
---@field PacketSize_Incoming integer
---@field PacketSize_Outgoing integer
---@field Count integer
---@field EVallhundDisplayablePerformanceStat_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EVallhundFramePacingMode
---@class TG.Script_VallhundGame_EVallhundFramePacingMode
---@field DesktopStyle integer
---@field ConsoleStyle integer
---@field MobileStyle integer
---@field EVallhundFramePacingMode_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EVallhundGamepadSensitivity
---@class TG.Script_VallhundGame_EVallhundGamepadSensitivity
---@field Invalid integer
---@field Slow integer
---@field SlowPlus integer
---@field SlowPlusPlus integer
---@field Normal integer
---@field NormalPlus integer
---@field NormalPlusPlus integer
---@field Fast integer
---@field FastPlus integer
---@field FastPlusPlus integer
---@field Insane integer
---@field MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EVallhundRayTracingQuality
---@class TG.Script_VallhundGame_EVallhundRayTracingQuality
---@field Low integer
---@field Medium integer
---@field High integer
---@field Epic integer
---@field EVallhundRayTracingQuality_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EVallhundStatDisplayMode
---@class TG.Script_VallhundGame_EVallhundStatDisplayMode
---@field Hidden integer
---@field TextOnly integer
---@field GraphOnly integer
---@field TextAndGraph integer
---@field EVallhundStatDisplayMode_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EVallhundUpscalingMode
---@class TG.Script_VallhundGame_EVallhundUpscalingMode
---@field FXAA integer
---@field TAA integer
---@field TSR integer
---@field DLSS integer
---@field EVallhundUpscalingMode_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EVallhundUpscalingQuality
---@class TG.Script_VallhundGame_EVallhundUpscalingQuality
---@field UltraQuality integer
---@field Quality integer
---@field Balanced integer
---@field Performance integer
---@field EVallhundUpscalingQuality_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EWaitAttributeTrigger
---@class TG.Script_VallhundGame_EWaitAttributeTrigger
---@field Always integer
---@field TriggerOnceInTotal integer
---@field TriggerOncePerAttribute integer
---@field EWaitAttributeTrigger_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.EWasRecentlyRenderedBehaviour
---@class TG.Script_VallhundGame_EWasRecentlyRenderedBehaviour
---@field None integer
---@field ForceHighest integer
---@field PreventLowest integer
---@field EWasRecentlyRenderedBehaviour_MAX integer
local declaration = {}
end

do
--- /Script/VallhundGame.FO_OverlapResultFunctionLibrary
---@class TG.Script_VallhundGame_FO_OverlapResultFunctionLibrary
---@field DrawDebug fun(self: TG.Script_VallhundGame_FO_OverlapResultFunctionLibrary, Overlaps: TG.Script_VallhundGame_OL_OverlapResult, Drawer: TG.Script_VallhundGame_OL_DebugDrawer)
---@field GetOverlaps fun(self: TG.Script_VallhundGame_FO_OverlapResultFunctionLibrary, Overlaps: TG.Script_VallhundGame_OL_OverlapResult): any
---@field HasBlocks fun(self: TG.Script_VallhundGame_FO_OverlapResultFunctionLibrary, Overlaps: TG.Script_VallhundGame_OL_OverlapResult): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.Filtering
---@class TG.Script_VallhundGame_Filtering
---@field KnockoutMax number
---@field KnockoutMin number
---@field SlopeFilterMax number
---@field SlopeFilterMin number
---@field SpatialNoiseMax number
---@field SpatialNoiseMin number
---@field SpatialNoiseScale number
local declaration = {}
end

do
--- /Script/VallhundGame.GASCheatManagerExtension
---@class TG.Script_VallhundGame_GASCheatManagerExtension: TG.Script_OLCheatManagerExtensions_OL_CheatManagerExtension
---@field AddAttribute fun(self: TG.Script_VallhundGame_GASCheatManagerExtension, AttributeName: string, NewValue: number)
---@field SetAttribute fun(self: TG.Script_VallhundGame_GASCheatManagerExtension, AttributeName: string, NewValue: number)
local declaration = {}
end

do
--- /Script/VallhundGame.GameplayAbilityTargetData_ClimbData
---@class TG.Script_VallhundGame_GameplayAbilityTargetData_ClimbData
---@field Data TG.Script_VallhundGame_OL_ClimbData
local declaration = {}
end

do
--- /Script/VallhundGame.GameplayAbilityTargetData_InteractableData
---@class TG.Script_VallhundGame_GameplayAbilityTargetData_InteractableData
---@field Data TG.Script_VallhundGame_OL_InteractableTargetData
local declaration = {}
end

do
--- /Script/VallhundGame.GameplayAbilityTargetData_InventoryItemTarget
---@class TG.Script_VallhundGame_GameplayAbilityTargetData_InventoryItemTarget
---@field Data TG.Script_VallhundGame_OL_InventoryItemTargetData
local declaration = {}
end

do
--- /Script/VallhundGame.GameplayAbilityTargetData_RangedFireTarget
---@class TG.Script_VallhundGame_GameplayAbilityTargetData_RangedFireTarget
---@field Data TG.Script_VallhundGame_OL_RangedFireTargetData
local declaration = {}
end

do
--- /Script/VallhundGame.GameplayTags_Abilities
---@class TG.Script_VallhundGame_GameplayTags_Abilities
---@field Interactable any
---@field Movement any
---@field Stamina any
---@field StartExternalMovement any
local declaration = {}
end

do
--- /Script/VallhundGame.GameplayTags_Assets
---@class TG.Script_VallhundGame_GameplayTags_Assets
---@field ClimbSimple any
---@field Climbable any
local declaration = {}
end

do
--- /Script/VallhundGame.GameplayTags_Attack
---@class TG.Script_VallhundGame_GameplayTags_Attack
---@field HealthDamage any
---@field KnockbackForceForward any
---@field KnockbackForceUp any
---@field MomentumHealthDamageFraction any
---@field MomentumKnockbackFraction any
---@field MomentumStaminaDamageFraction any
---@field StaminaDamage any
local declaration = {}
end

do
--- /Script/VallhundGame.GameplayTags_Character
---@class TG.Script_VallhundGame_GameplayTags_Character
---@field CategoryCharacter any
---@field Gnome any
---@field HaslTroll any
---@field Moose any
local declaration = {}
end

do
--- /Script/VallhundGame.GameplayTags_CombatStatus
---@class TG.Script_VallhundGame_GameplayTags_CombatStatus
---@field KnockedOver any
---@field OutOfBalance any
---@field Staggered any
local declaration = {}
end

do
--- /Script/VallhundGame.GameplayTags_GridQuery
---@class TG.Script_VallhundGame_GameplayTags_GridQuery
---@field GridQuery_InstancedFoliage any
---@field GridQuery_Interactable any
---@field GridQuery_Pawn any
local declaration = {}
end

do
--- /Script/VallhundGame.GauntletControllerData
---@class TG.Script_VallhundGame_GauntletControllerData
---@field MaxTimeInStateSeconds number
---@field StateTest any
---@field World any
local declaration = {}
end

do
--- /Script/VallhundGame.GnomeMovementComponentDataAsset
---@class TG.Script_VallhundGame_GnomeMovementComponentDataAsset: TG.Script_VallhundGame_CharacterComponentDataAsset
---@field AirControl number
---@field Buoyancy number
---@field CriticalLanding_RequiredTimeInAir number
---@field CrouchedHalfHeight number
---@field GroundFrictionNoControl number
---@field HardLanding_RequiredTimeInAir number
---@field HighVelocityNormalizedWalkingControl any
---@field HighVelocityThreshold number
---@field InputMappingContextCamera any
---@field InputMappingContextClimbing any
---@field InputMappingContextExternal any
---@field InputMappingContextFlight any
---@field InputMappingContextSlide any
---@field InputMappingContextWalking any
---@field InputMappingContextZipline any
---@field MaxStepHeight number
---@field MaxSwimSpeed number
---@field MaxWalkSpeed number
---@field MaxWalkSpeedCrouched number
---@field NormalLanding_RequiredTimeInAir number
---@field OrientRotationToMovement boolean
---@field RotationRate any
---@field WalkableFloorAngle number
local declaration = {}
end

do
--- /Script/VallhundGame.InventoryItem
---@class TG.Script_VallhundGame_InventoryItem
---@field Amount integer
---@field ItemAssetId any
local declaration = {}
end

do
--- /Script/VallhundGame.InventoryItemParam
---@class TG.Script_VallhundGame_InventoryItemParam
---@field Definition any
---@field Instance TG.Script_VallhundGame_OL_InventoryItemInstance
local declaration = {}
end

do
--- /Script/VallhundGame.IsPointerValidStruct
---@class TG.Script_VallhundGame_IsPointerValidStruct
---@field PointerWithUproperty any
local declaration = {}
end

do
--- /Script/VallhundGame.MeshSocketState
---@class TG.Script_VallhundGame_MeshSocketState
---@field MeshAsset any
---@field TypeTags any
---@field bHasSocketSet boolean
local declaration = {}
end

do
--- /Script/VallhundGame.MeshSocketStateArray
---@class TG.Script_VallhundGame_MeshSocketStateArray
---@field Items any
local declaration = {}
end

do
--- /Script/VallhundGame.MeshSocketStateEntry
---@class TG.Script_VallhundGame_MeshSocketStateEntry
---@field SocketName any
---@field State TG.Script_VallhundGame_MeshSocketState
local declaration = {}
end

do
--- /Script/VallhundGame.MicroBiomeHeightStampValues
---@class TG.Script_VallhundGame_MicroBiomeHeightStampValues
---@field NoiseAmplitude number
---@field NoiseFeatureScale number
---@field SizeXMax number
---@field SizeXMin number
---@field SizeYMax number
---@field SizeYMin number
local declaration = {}
end

do
--- /Script/VallhundGame.MicrobiomeData
---@class TG.Script_VallhundGame_MicrobiomeData
---@field Amount integer
---@field MicroBiomeDataAsset any
---@field Spread number
---@field StampValues TG.Script_VallhundGame_MicroBiomeHeightStampValues
---@field TargetDistanceFromStart number
---@field TargetWorldHeight number
---@field UseTargetDistanceFromStart boolean
---@field UseTargetWorldHeight boolean
local declaration = {}
end

do
--- /Script/VallhundGame.MoveToOutputData
---@class TG.Script_VallhundGame_MoveToOutputData
---@field Destination any
---@field MoveResult integer
---@field WasPartialPath boolean
local declaration = {}
end

do
--- /Script/VallhundGame.NamePart
---@class TG.Script_VallhundGame_NamePart
---@field Name any
local declaration = {}
end

do
--- /Script/VallhundGame.NavCostConfig
---@class TG.Script_VallhundGame_NavCostConfig
---@field BorderTileCost number
---@field ClimbableTileCost number
---@field DefaultSurfaceCost number
---@field DirectionCosts any
---@field MinVerticalFactor number
---@field MinZDistanceToAcknowledge number
---@field SurfaceBaseCosts any
---@field TileDirectionsConsideredAsOpenArea integer
local declaration = {}
end

do
--- /Script/VallhundGame.NavDebugData
---@class TG.Script_VallhundGame_NavDebugData
---@field AirTiles_ShowAirBorderTiles TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field AirTiles_ShowAirGridTileAirConnections TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field AirTiles_ShowAirGridTileConnections TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field AirTiles_ShowAirTileToGroundFlowField TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field AirTiles_ShowAirToGroundTileConnections TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field AirTiles_ShowCornerTiles TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field AirTiles_ShowGroundToAirTileConnections TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field AirTiles_ShowNavigatableOctreeTileConnections TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field AirTiles_ShowNavigatableOctreeTiles TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field AirTiles_ShowNeighborBorderAirTiles TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field EighthPass_ShowClimbingConnectionPoints TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field EighthPass_ShowClimbingConnections TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field EighthPass_ShowClimbingTraces TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field EighthPass_ShowGroundAndAirConnections TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field EighthPass_ShowGroundConnectionPoints TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field EighthPass_ShowGroundConnections TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field EighthPass_ShowOneWayConnections TG.Script_VallhundGame_NavDebugData_TileData
---@field EndTile any
---@field FifthPass_NeighborGrid_ShowClimbableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field FifthPass_NeighborGrid_ShowHangingTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field FifthPass_NeighborGrid_ShowImpactPoints TG.Script_VallhundGame_NavDebugData_TileData
---@field FifthPass_NeighborGrid_ShowWalkableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field FifthPass_ShowClimbableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field FifthPass_ShowHangingTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field FifthPass_ShowImpactPoints TG.Script_VallhundGame_NavDebugData_TileData
---@field FifthPass_ShowWalkableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field FirstPass_ShowNonOverlappingOctreeTiles TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field FirstPass_ShowOverlappingOctreeTiles TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field FloodFillColors any
---@field FourthPass_NeighborGrid_ShowImpactPoints TG.Script_VallhundGame_NavDebugData_TileData
---@field FourthPass_NeighborGrid_ShowSortedImpactPoints TG.Script_VallhundGame_NavDebugData_TileData
---@field FourthPass_ShowImpactPoints TG.Script_VallhundGame_NavDebugData_TileData
---@field GridTilePartIslandColors any
---@field HeightOffsetForConnectionLines number
---@field IncludeNeighborGrid boolean
---@field NinthPass_ShowBorderTiles TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field NinthPass_ShowFloodFill TG.Script_VallhundGame_NavDebugData_TileData
---@field PerformanceTrackers any
---@field RefreshPerformanceTrackers boolean
---@field SecondPass_FoundImpactPoint TG.Script_VallhundGame_NavDebugData_TileData
---@field SecondPass_FoundImpactPointOppositeNormal TG.Script_VallhundGame_NavDebugData_TileData
---@field SecondPass_FoundImpactPointWrongTile TG.Script_VallhundGame_NavDebugData_TileData
---@field SecondPass_IsOverlapping TG.Script_VallhundGame_NavDebugData_TileData
---@field SecondPass_NoImpactPoint TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_NeighborGrid_ShowAllProcessedTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_NeighborGrid_ShowClimbableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_NeighborGrid_ShowFoundImpactPointWrongTile TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_NeighborGrid_ShowStillOverlappingTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_NeighborGrid_ShowWalkableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_ShowAllProcessedTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_ShowClimbableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_ShowFoundImpactPointWrongTile TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_ShowResult TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_ShowStillOverlappingTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_ShowWalkableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_TileTraceComplexity TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_TraceOverlapTest TG.Script_VallhundGame_NavDebugData_TileData
---@field SeventhPass_TraceTest TG.Script_VallhundGame_NavDebugData_TileData
---@field ShowConnections boolean
---@field ShowGridConnections boolean
---@field ShowGridTilePartConnections TG.Script_VallhundGame_NavDebugData_TileData
---@field ShowGridTilePartIslands TG.Script_VallhundGame_NavDebugData_TileData
---@field ShowGridTileRange any
---@field ShowGridTiles boolean
---@field ShowLoadedGrids TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field ShowMainGridExtent TG.Script_VallhundGame_NavDebugData_TileData
---@field ShowMainGridNeighborTiles boolean
---@field ShowNavMemory boolean
---@field ShowOctree TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field ShowOctreeDepth integer
---@field ShowOnlyOverlappingOctree TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field ShowSelectedTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field ShowTileBorderDirection boolean
---@field ShowTiles boolean
---@field ShowTraceStep integer
---@field ShowTraceTestTry integer
---@field ShowValidBorderTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field ShowWalkToAlgorithm TG.Script_VallhundGame_NavDebugData_TileData
---@field Show_ClimbToAlgorithm TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field SixthPas_NeighborGrids_ShowAllWalkableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SixthPass_NeighborGrid_ShowUnwalkableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SixthPass_NeighborGrid_ShowWalkableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SixthPass_ShowAllWalkableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SixthPass_ShowUnwalkableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field SixthPass_ShowWalkableTiles TG.Script_VallhundGame_NavDebugData_TileData
---@field StartTile any
---@field ThirdPass_FoundImpactPointOppositeNormal TG.Script_VallhundGame_NavDebugData_TileData
---@field ThirdPass_FoundImpactPointWrongTile TG.Script_VallhundGame_NavDebugData_TileData
---@field ThirdPass_IsOverlappingNeighborGrid TG.Script_VallhundGame_NavDebugData_TileData
---@field ThirdPass_NeighborGrid_ImpactPoints TG.Script_VallhundGame_NavDebugData_TileData
---@field ThirdPass_NeighborGrid_ImpactPointsOppositeNormal TG.Script_VallhundGame_NavDebugData_TileData
---@field ThirdPass_NeighborGrid_ImpactPointsWrongTile TG.Script_VallhundGame_NavDebugData_TileData
---@field ThirdPass_NeighborGrid_NoImpactPoints TG.Script_VallhundGame_NavDebugData_TileData
---@field ThirdPass_NoImpactPoint TG.Script_VallhundGame_NavDebugData_TileData
---@field ThirdPass_ShowImpactPoints TG.Script_VallhundGame_NavDebugData_TileData
---@field TileBorderDirection integer
---@field UseDebugValues boolean
---@field UseImpactPointIndex integer
---@field UseImpactPointIndexEndTile integer
---@field UseImpactPointIndexStartTile integer
---@field SetDefaultDebugValues fun(self: TG.Script_VallhundGame_NavDebugData)
local declaration = {}
end

do
--- /Script/VallhundGame.NavDebugDataSimple_Values
---@class TG.Script_VallhundGame_NavDebugDataSimple_Values
---@field DebugData TG.Script_VallhundGame_NavDebugData_Values
---@field Show boolean
local declaration = {}
end

do
--- /Script/VallhundGame.NavDebugData_TileData
---@class TG.Script_VallhundGame_NavDebugData_TileData
---@field ImpactPointArrowColor TG.Script_VallhundGame_NavDebugData_Values
---@field ImpactPointsColor TG.Script_VallhundGame_NavDebugData_Values
---@field NormalArrowColor TG.Script_VallhundGame_NavDebugData_Values
---@field NormalColor TG.Script_VallhundGame_NavDebugData_Values
---@field ShowImpactPointArrows boolean
---@field ShowImpactPoints boolean
---@field ShowNormalArrows boolean
---@field ShowNormals boolean
---@field ShowTiles boolean
---@field ShowTraces boolean
---@field TileColor TG.Script_VallhundGame_NavDebugData_Values
---@field TraceColor any
local declaration = {}
end

do
--- /Script/VallhundGame.NavDebugData_Values
---@class TG.Script_VallhundGame_NavDebugData_Values
---@field Color any
---@field SizeMultiplier number
---@field Thickness number
local declaration = {}
end

do
--- /Script/VallhundGame.NavGenerationData
---@class TG.Script_VallhundGame_NavGenerationData
---@field CharacterCapsuleHalfHeight number
---@field CharacterCapsuleRadius number
---@field CharacterGridCoverage any
---@field CollisionProfile any
---@field GridSize integer
---@field MaxHangingAngle number
---@field MaxStepHeight number
---@field MaxWalkableSlopeAngle number
---@field TileIterationsPerGameFrame integer
---@field TileSize integer
---@field TraceMoveSimulationAsync boolean
---@field TraceProfiles TG.Script_VallhundGame_NavGenerationDataTraceProfiles
local declaration = {}
end

do
--- /Script/VallhundGame.NavGenerationDataAsset
---@class TG.Script_VallhundGame_NavGenerationDataAsset
---@field DefaultAcceptableRadius number
---@field GridTilePartPathfindingGreediness number
---@field GridTileSearches integer
---@field HierarchicalRefinementPasses integer
---@field LOSCheckRadius number
---@field LOSCollisionChannel integer
---@field NavGenerationData TG.Script_VallhundGame_NavGenerationData
---@field TilePathfindingGreediness number
---@field UseFunnelSmoothing boolean
---@field UseHierarchicalSearch boolean
---@field GetNavGenerationData fun(self: TG.Script_VallhundGame_NavGenerationDataAsset): TG.Script_VallhundGame_NavGenerationData
---@field ResetGrid fun(self: TG.Script_VallhundGame_NavGenerationDataAsset)
local declaration = {}
end

do
--- /Script/VallhundGame.NavGenerationDataTraceProfiles
---@class TG.Script_VallhundGame_NavGenerationDataTraceProfiles
---@field CapsuleTries integer
---@field CharacterCapsuleOverlapProfile TG.Script_VallhundGame_TraceProfile
---@field DistanceToTargetThreshold number
---@field GridConnectionProfile TG.Script_VallhundGame_TraceProfile
---@field MergeImpactPointsTolerance number
---@field MergeNormalsTolerance number
---@field NeighborTraceProfile TG.Script_VallhundGame_TraceProfile
---@field OctreeOverlapProfile TG.Script_VallhundGame_TraceProfile
---@field SurfaceTraceProfile TG.Script_VallhundGame_TraceProfile
local declaration = {}
end

do
--- /Script/VallhundGame.NavigationComponentDataAsset
---@class TG.Script_VallhundGame_NavigationComponentDataAsset: TG.Script_VallhundGame_CharacterComponentDataAsset
---@field BlockDetectionDistance number
---@field BlockDetectionInterval number
---@field BlockDetectionSampleCount integer
---@field NavGenerationDataAsset TG.Script_VallhundGame_NavGenerationDataAsset
---@field PathFollower any
---@field UseBlockDetection boolean
local declaration = {}
end

do
--- /Script/VallhundGame.NavigationOnScreenMessages
---@class TG.Script_VallhundGame_NavigationOnScreenMessages
---@field Duration number
---@field TextToDisplay string
---@field TimeAdded number
local declaration = {}
end

do
--- /Script/VallhundGame.NodeDetail
---@class TG.Script_VallhundGame_NodeDetail
---@field InnerBorderTile TG.Script_VallhundGame_VallhundTile
---@field OuterBorderTile TG.Script_VallhundGame_VallhundTile
local declaration = {}
end

do
--- /Script/VallhundGame.NonNavigatableTileData
---@class TG.Script_VallhundGame_NonNavigatableTileData
---@field Count integer
---@field TimeLastAccessed number
local declaration = {}
end

do
--- /Script/VallhundGame.OF_HitResultFunctionLibrary
---@class TG.Script_VallhundGame_OF_HitResultFunctionLibrary
---@field DrawDebug fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult, Drawer: TG.Script_VallhundGame_OL_DebugDrawer)
---@field GetBoneName fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
---@field GetDistance fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): number
---@field GetElementIndex fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): integer
---@field GetFaceIndex fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): integer
---@field GetHitActor fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
---@field GetHitComponent fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
---@field GetHitObjectHandle fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
---@field GetID fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): integer
---@field GetImpactNormal fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
---@field GetImpactPoint fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
---@field GetIsBlockingHit fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): boolean
---@field GetIsStartPenetrating fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): boolean
---@field GetMyBoneName fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
---@field GetMyHitID fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): integer
---@field GetNormal fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
---@field GetOffsetedLocation fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult, OffsetDistance: number): any
---@field GetPenetrationDepth fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): number
---@field GetPhysMaterial fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
---@field GetShapeLocation fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
---@field GetTime fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): number
---@field GetTraceEnd fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
---@field GetTraceStart fun(self: TG.Script_VallhundGame_OF_HitResultFunctionLibrary, Hit: TG.Script_VallhundGame_OL_HitResult): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AITask_MoveTo
---@class TG.Script_VallhundGame_OL_AITask_MoveTo
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AbilityCost
---@class TG.Script_VallhundGame_OL_AbilityCost
---@field bOnlyApplyCostOnHit boolean
---@field ReceiveApplyCost fun(self: TG.Script_VallhundGame_OL_AbilityCost, Ability: TG.Script_VallhundGame_VallhundGameplayAbility, Handle: any, ActorInfo: any)
---@field ReceiveCheckCost fun(self: TG.Script_VallhundGame_OL_AbilityCost, Ability: TG.Script_VallhundGame_VallhundGameplayAbility, Handle: any, ActorInfo: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AbilityCost_ItemTagStack
---@class TG.Script_VallhundGame_OL_AbilityCost_ItemTagStack: TG.Script_VallhundGame_OL_AbilityCost
---@field FailureTag any
---@field Quantity any
---@field Tag any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AbilityInputAction
---@class TG.Script_VallhundGame_OL_AbilityInputAction
---@field InputTag any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AbilityTask_FaceDirection
---@class TG.Script_VallhundGame_OL_AbilityTask_FaceDirection
---@field OnRotationDone any
---@field FaceDirectionTask fun(self: TG.Script_VallhundGame_OL_AbilityTask_FaceDirection, OwningAbility: any, TaskInstanceName: any, NewEventData: any, NewTargetYaw: number): TG.Script_VallhundGame_OL_AbilityTask_FaceDirection
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AbilityTask_GnomeMusicInstrument
---@class TG.Script_VallhundGame_OL_AbilityTask_GnomeMusicInstrument
---@field AudioComponent any
---@field Frequency number
---@field MSSGnomeInstrument any
---@field Volume number
---@field BeginFadeOut fun(self: TG.Script_VallhundGame_OL_AbilityTask_GnomeMusicInstrument)
---@field OnNotePlayed fun(self: TG.Script_VallhundGame_OL_AbilityTask_GnomeMusicInstrument)
---@field OnRep_Frequency fun(self: TG.Script_VallhundGame_OL_AbilityTask_GnomeMusicInstrument)
---@field OnRep_MSSGnomeInstrument fun(self: TG.Script_VallhundGame_OL_AbilityTask_GnomeMusicInstrument)
---@field OnRep_Volume fun(self: TG.Script_VallhundGame_OL_AbilityTask_GnomeMusicInstrument)
---@field PlayNote fun(self: TG.Script_VallhundGame_OL_AbilityTask_GnomeMusicInstrument, NewFrequency: number)
---@field SetInstrument fun(self: TG.Script_VallhundGame_OL_AbilityTask_GnomeMusicInstrument, NewInstrument: any)
---@field UpdateNoteFrequency fun(self: TG.Script_VallhundGame_OL_AbilityTask_GnomeMusicInstrument, NewFrequency: number)
---@field UpdateVolume fun(self: TG.Script_VallhundGame_OL_AbilityTask_GnomeMusicInstrument)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AbilityTask_MoveToLocation
---@class TG.Script_VallhundGame_OL_AbilityTask_MoveToLocation
---@field OnFailed any
---@field OnTargetLocationReached any
---@field SplineActor TG.Script_VallhundGame_OL_SplineActorProxy
---@field MoveToLocationTask fun(self: TG.Script_VallhundGame_OL_AbilityTask_MoveToLocation, OwningAbility: any, TaskInstanceName: any, InTargetWorldTransform: any, InDebugDraw: boolean, RotationSpeed: number, InStuckAcceptanceRadius: number): TG.Script_VallhundGame_OL_AbilityTask_MoveToLocation
---@field MoveToLocationTask_Granular fun(self: TG.Script_VallhundGame_OL_AbilityTask_MoveToLocation, OwningAbility: any, TaskInstanceName: any, InDebugDraw: boolean, InTargetWorldTransform: any, InAcceptanceRadius: number, InMaxDurationSeconds: number, InRepathIntervalSeconds: number, InLookAheadDistance: number, InUseCurvedSpline: boolean): TG.Script_VallhundGame_OL_AbilityTask_MoveToLocation
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ActionUserWidget
---@class TG.Script_VallhundGame_OL_ActionUserWidget
---@field EnhancedInputAction any
---@field EnhancedInputMappingContext any
---@field Icon any
---@field IconRimBrush any
---@field InputActions any
---@field InputIcon any
---@field InputKey any
---@field InputKeyIndex integer
---@field KeyboardKeyBackground any
---@field KeyboardKeyLabel any
---@field MultiCharKeyBackgroundBrush any
---@field OnInputActionBoundKeyUpdated any
---@field OnInputCanceledBinding any
---@field OnInputCompletedBinding any
---@field OnInputIconUpdated any
---@field OnInputMethodChanged any
---@field OnInputStartedBinding any
---@field ProgressDynamicMaterial any
---@field ProgressImage any
---@field ProgressMaterialBrush any
---@field ProgressMaterialParam any
---@field RootContainer any
---@field SingleCharKeyBackgroundBrush any
---@field bUseLongKeyNames boolean
---@field BP_OnActionPressed fun(self: TG.Script_VallhundGame_OL_ActionUserWidget)
---@field BP_OnActionReleased fun(self: TG.Script_VallhundGame_OL_ActionUserWidget)
---@field BP_OnActionUpdated fun(self: TG.Script_VallhundGame_OL_ActionUserWidget)
---@field GetDisplayText fun(self: TG.Script_VallhundGame_OL_ActionUserWidget): any
---@field GetIcon fun(self: TG.Script_VallhundGame_OL_ActionUserWidget): any
---@field GetIconDynamicMaterial fun(self: TG.Script_VallhundGame_OL_ActionUserWidget): any
---@field GetIsDesignTime fun(self: TG.Script_VallhundGame_OL_ActionUserWidget): boolean
---@field IsBoundToAnyKey fun(self: TG.Script_VallhundGame_OL_ActionUserWidget): boolean
---@field IsHeldAction fun(self: TG.Script_VallhundGame_OL_ActionUserWidget): boolean
---@field OnInputControlBindingsChanged fun(self: TG.Script_VallhundGame_OL_ActionUserWidget)
---@field OnInputEnded fun(self: TG.Script_VallhundGame_OL_ActionUserWidget, Instance: any)
---@field OnInputSettingsChanged fun(self: TG.Script_VallhundGame_OL_ActionUserWidget)
---@field OnInputStarted fun(self: TG.Script_VallhundGame_OL_ActionUserWidget, Instance: any)
---@field SetEnhancedInputAction fun(self: TG.Script_VallhundGame_OL_ActionUserWidget, InInputAction: any)
---@field SetEnhancedInputMappingContext fun(self: TG.Script_VallhundGame_OL_ActionUserWidget, InEnhancedInputMappingContext: any)
---@field SetInputAction fun(self: TG.Script_VallhundGame_OL_ActionUserWidget, InputActionRow: any)
---@field SetInputActionBinding fun(self: TG.Script_VallhundGame_OL_ActionUserWidget, BindingHandle: any)
---@field SetInputActionKeyIndex fun(self: TG.Script_VallhundGame_OL_ActionUserWidget, InIndex: integer)
---@field SetInputActions fun(self: TG.Script_VallhundGame_OL_ActionUserWidget, NewInputActions: any)
---@field SetKey fun(self: TG.Script_VallhundGame_OL_ActionUserWidget, InKey: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ActivateFogOfWar_Task
---@class TG.Script_VallhundGame_OL_ActivateFogOfWar_Task: TG.Script_OLTasks_OL_Task
---@field ExploreRadius integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ActivityContext
---@class TG.Script_VallhundGame_OL_ActivityContext: TG.Script_OLCommonMultiplayer_OL_ReplicatedObject
---@field ActivityContextState integer
---@field ActivityDefinition any
---@field OnActivityContextStateChange any
---@field OnCanContinueActivity any
---@field OnCanPerformActivity any
---@field OnEvaluateEffort any
---@field OnGetActivityContextDebugData any
---@field OnGetActivityContextStateStructData any
---@field OptionalPayload any
---@field OwnerActor any
---@field SlotHandle any
---@field SmartObjectComponent any
---@field TaskOwner any
---@field TaskPerformer any
---@field CanBeReached fun(self: TG.Script_VallhundGame_OL_ActivityContext, UserActor: any): any
---@field CanContinueActivity fun(self: TG.Script_VallhundGame_OL_ActivityContext, InActivityContext: TG.Script_VallhundGame_ActivityRequestContext): boolean
---@field CanPerformActivity fun(self: TG.Script_VallhundGame_OL_ActivityContext, InActivityContext: TG.Script_VallhundGame_ActivityRequestContext): boolean
---@field GetActivityContextStateStructData fun(self: TG.Script_VallhundGame_OL_ActivityContext): any
---@field GetActivityState fun(self: TG.Script_VallhundGame_OL_ActivityContext): integer
---@field GetEffort fun(self: TG.Script_VallhundGame_OL_ActivityContext, InActivityContext: TG.Script_VallhundGame_ActivityRequestContext): number
---@field GetSlotHandle fun(self: TG.Script_VallhundGame_OL_ActivityContext): any
---@field GetTaskOwner fun(self: TG.Script_VallhundGame_OL_ActivityContext): TG.Script_VallhundGame_OL_UseActivityDefinitionStateTree
---@field OnActivityClaimed fun(self: TG.Script_VallhundGame_OL_ActivityContext, InTaskPerformer: any)
---@field OnActivityUnclaimed fun(self: TG.Script_VallhundGame_OL_ActivityContext, InTaskPerformer: any)
---@field OnInitialize fun(self: TG.Script_VallhundGame_OL_ActivityContext, InOwnerActor: any, InActivityDefinition: TG.Script_VallhundGame_OL_SmartObjectActivityDefinition)
---@field SetActivityState fun(self: TG.Script_VallhundGame_OL_ActivityContext, NewState: integer)
---@field TryGetSlotWorldTransform fun(self: TG.Script_VallhundGame_OL_ActivityContext, OutTransform: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ActivityStateTreeSchema
---@class TG.Script_VallhundGame_OL_ActivityStateTreeSchema
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ActorComponent
---@class TG.Script_VallhundGame_OL_ActorComponent
---@field ReceivePostInitialize fun(self: TG.Script_VallhundGame_OL_ActorComponent)
---@field ReceivePreInitialize fun(self: TG.Script_VallhundGame_OL_ActorComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ActorComponentInterface
---@class TG.Script_VallhundGame_OL_ActorComponentInterface
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ActorComponentScriptMixinLibrary
---@class TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary
---@field BuildTreeIfOutdated fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any, Async: boolean, Force: boolean)
---@field ForceSetCollision fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any, Index: integer, CollisionType: integer)
---@field GetCollisionResponseToChannels fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any): any
---@field GetComponentDataAssetByType fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any, InType: any): TG.Script_VallhundGame_CharacterComponentDataAsset
---@field GetController fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any): any
---@field HasPhysicsBody fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any, Index: integer, BoneName: any, bGetWelded: boolean): boolean
---@field InitInstanceBody fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any, Index: integer)
---@field IsLocalPlayerController fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any): boolean
---@field IsPhysicsStateCreated fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any): boolean
---@field IsPlayerControlled fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any): boolean
---@field IsRegistered fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any): boolean
---@field RecreatePhysicsState fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any)
---@field SetCollisionResponseToChannels fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any, InContainer: any)
---@field SetGenerateHitEvents fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any, NewState: boolean)
---@field ShouldCreatePhysicsState fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any): boolean
---@field UpdateBounds fun(self: TG.Script_VallhundGame_OL_ActorComponentScriptMixinLibrary, Self: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ActorFunctionLibrary
---@class TG.Script_VallhundGame_OL_ActorFunctionLibrary
---@field OrderByDistance fun(self: TG.Script_VallhundGame_OL_ActorFunctionLibrary, SourceActor: any, ArrayToOrder: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ActorScriptMixinLibrary
---@class TG.Script_VallhundGame_OL_ActorScriptMixinLibrary
---@field GetCapsuleBoundingBox fun(self: TG.Script_VallhundGame_OL_ActorScriptMixinLibrary, InActor: any): any
---@field GetVallhundAbilitySystemComponent fun(self: TG.Script_VallhundGame_OL_ActorScriptMixinLibrary, InActor: any): TG.Script_VallhundGame_VallhundAbilitySystemComponent
---@field GetVisibleBoundingBox fun(self: TG.Script_VallhundGame_OL_ActorScriptMixinLibrary, InActor: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AnimationFunctionLibrary
---@class TG.Script_VallhundGame_OL_AnimationFunctionLibrary
---@field GetAnimNotifies fun(self: TG.Script_VallhundGame_OL_AnimationFunctionLibrary, AnimSequence: any): any
---@field GetAnimNotifyTriggerEndTime fun(self: TG.Script_VallhundGame_OL_AnimationFunctionLibrary, AnimNotify: any): number
---@field GetAnimNotifyTriggerTime fun(self: TG.Script_VallhundGame_OL_AnimationFunctionLibrary, AnimNotify: any): number
---@field GetMontageSectionLength fun(self: TG.Script_VallhundGame_OL_AnimationFunctionLibrary, Montage: any, MontageSectionName: any): any
---@field GetMontageSectionStartTime fun(self: TG.Script_VallhundGame_OL_AnimationFunctionLibrary, Montage: any, MontageSectionName: any): any
---@field IsStationaryMontage fun(self: TG.Script_VallhundGame_OL_AnimationFunctionLibrary, Montage: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AssemblyArraySpawnerContext
---@class TG.Script_VallhundGame_OL_AssemblyArraySpawnerContext
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AssetManagerFunctionLibrary
---@class TG.Script_VallhundGame_OL_AssetManagerFunctionLibrary
---@field AsyncLoadAssets fun(self: TG.Script_VallhundGame_OL_AssetManagerFunctionLibrary, AssetsToLoad: any, CallbackDelegate: any)
---@field GetPrimaryAssetObjectList fun(self: TG.Script_VallhundGame_OL_AssetManagerFunctionLibrary, PrimaryAssetType: any, ObjectList: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AssetUserDataFunctionLibrary
---@class TG.Script_VallhundGame_OL_AssetUserDataFunctionLibrary
---@field GetAssetUserData fun(self: TG.Script_VallhundGame_OL_AssetUserDataFunctionLibrary, Object: any, AssetUserDataClass: any): any
---@field GetAssetUserData_NoTypeEnsure fun(self: TG.Script_VallhundGame_OL_AssetUserDataFunctionLibrary, Object: any, AssetUserDataClass: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AttributeContribution
---@class TG.Script_VallhundGame_OL_AttributeContribution
---@field ActiveGameplayEffectHandle any
---@field Contribution number
---@field DoesQualify boolean
---@field GameplayEffectSpec any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AudioFunctionLibrary
---@class TG.Script_VallhundGame_OL_AudioFunctionLibrary
---@field SetTriggerParameter fun(self: TG.Script_VallhundGame_OL_AudioFunctionLibrary, AudioComponent: any, ParameterName: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_AutoSaveComponent
---@class TG.Script_VallhundGame_OL_AutoSaveComponent
---@field AutoSaveCounter integer
---@field CanAutoSave fun(self: TG.Script_VallhundGame_OL_AutoSaveComponent): boolean
---@field InitializeAutoSave fun(self: TG.Script_VallhundGame_OL_AutoSaveComponent, AutoSaveInterval: number, InCustomName: string, InMaxAutoSaveCount: integer)
---@field StopAutoSave fun(self: TG.Script_VallhundGame_OL_AutoSaveComponent)
---@field TryRequestAutoSave fun(self: TG.Script_VallhundGame_OL_AutoSaveComponent): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BaseAnimInstance
---@class TG.Script_VallhundGame_OL_BaseAnimInstance
---@field ScaleSpeedMultiplier number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BaseCharacterMovementComponent
---@class TG.Script_VallhundGame_OL_BaseCharacterMovementComponent
---@field CriticalLanding_RequiredTimeInAir number
---@field CurrentLandingMode integer
---@field GroundFrictionNoControl number
---@field HardLanding_RequiredTimeInAir number
---@field HighVelocityNormalizedWalkingControl any
---@field HighVelocityThreshold number
---@field LastNonZeroAccelerationVector any
---@field NormalLanding_RequiredTimeInAir number
---@field EndBranchWalking fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent)
---@field ForceCriticalLandingModeUntilLanded fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent)
---@field GetCurrentLandingMode fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): integer
---@field GetCurrentRootMotionHasOverrideVelocity fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): boolean
---@field GetExtraRootMotionVelocity fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): any
---@field GetHasAnimRootMotion fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): boolean
---@field GetHeldMoveSpeed fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): any
---@field GetIsFallingFast fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): boolean
---@field GetJumpZVelocity fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): number
---@field GetLastLandLocation fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): any
---@field GetMinTickTime fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): number
---@field GetMoveSpeedMultiplier fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): number
---@field GetRotationRateMultiplier fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): number
---@field GetStartedFallingTimeStamp fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): number
---@field GetWalkableFloorAngleBase fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): number
---@field HoldMoveSpeed fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent, Holder: any, Speed: number)
---@field IsClimbing fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent): boolean
---@field ReceiveRestart fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent)
---@field ReleaseMoveSpeed fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent, Holder: any)
---@field ResetCriticalLandingModeUntilLanded fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent)
---@field ResetFallingFast fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent)
---@field ScriptRequestDirectMove fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent, MoveVelocity: any, bForceMaxSpeed: boolean)
---@field SetExtraRootMotionVelocity fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent, ExtraVelocity: any)
---@field SetJumpZVelocity fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent, NewZVelocity: number)
---@field StartBranchWalking fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent, BranchWalkableFloorAngle: number)
---@field UpdateCurrentFloor fun(self: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent, bCanUseCachedLocation: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BaseCustomizationAsset
---@class TG.Script_VallhundGame_OL_BaseCustomizationAsset: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field AllowedCharacterTypes any
---@field AllowedGender any
---@field AllowedSlots any
---@field BlockedSlots any
---@field Icon any
---@field ReleasableState integer
---@field bShowInCustomizationScreen boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BaseLightProperties
---@class TG.Script_VallhundGame_OL_BaseLightProperties
---@field CastShadows boolean
---@field IndirectLightingIntensity number
---@field Intensity number
---@field IntensityLerpCurve any
---@field LightColor any
---@field VolumetricScatteringIntensity number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BaseVaesenIdentityData
---@class TG.Script_VallhundGame_OL_BaseVaesenIdentityData
---@field IdentityName any
---@field IdentityType integer
---@field GetAvatarClass fun(self: TG.Script_VallhundGame_OL_BaseVaesenIdentityData): any
---@field GetIdentityCustomizationPreset fun(self: TG.Script_VallhundGame_OL_BaseVaesenIdentityData): TG.Script_VallhundGame_OL_CharacterCustomizationPreset
---@field GetIdentityRuntimeDataClass fun(self: TG.Script_VallhundGame_OL_BaseVaesenIdentityData): any
---@field InitializeAvatar fun(self: TG.Script_VallhundGame_OL_BaseVaesenIdentityData, Avatar: TG.Script_VallhundGame_OL_CharacterBase)
---@field InitializeRuntimeDefaults fun(self: TG.Script_VallhundGame_OL_BaseVaesenIdentityData, RuntimeIdentity: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData)
---@field OnPreSave fun(self: TG.Script_VallhundGame_OL_BaseVaesenIdentityData)
---@field SetIdentityCustomizationPreset fun(self: TG.Script_VallhundGame_OL_BaseVaesenIdentityData, InPreset: TG.Script_VallhundGame_OL_CharacterCustomizationPreset)
---@field TryPopulateEditorPreviewRuntimeData fun(self: TG.Script_VallhundGame_OL_BaseVaesenIdentityData, DataToPopulate: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BestPerEffectDefModifierAttributeSet
---@class TG.Script_VallhundGame_OL_BestPerEffectDefModifierAttributeSet: TG.Script_VallhundGame_VallhundAttributeSet
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BiomeDistributionResult
---@class TG.Script_VallhundGame_OL_BiomeDistributionResult
---@field BiomeDistribution any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BiomeDistributionWorldSubsystem
---@class TG.Script_VallhundGame_OL_BiomeDistributionWorldSubsystem
---@field CachedBiomeDistributions any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BiomeStampSpawner
---@class TG.Script_VallhundGame_OL_BiomeStampSpawner
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Biome_ActorBudgetPayload
---@class TG.Script_VallhundGame_OL_Biome_ActorBudgetPayload
---@field MicroBiomeDataCollection any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Biome_ActorBudgetProvider
---@class TG.Script_VallhundGame_OL_Biome_ActorBudgetProvider: TG.Script_OLDynamicSpawning_OL_ActorBudgetProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Biome_SpawnPointResolver
---@class TG.Script_VallhundGame_OL_Biome_SpawnPointResolver: TG.Script_OLDynamicSpawning_OL_SpawnPointResolver
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Biomes_WorldMapLayer
---@class TG.Script_VallhundGame_OL_Biomes_WorldMapLayer: TG.Script_VallhundGame_OL_VoxelHeight_WorldMapLayer
---@field StreamsMetadata any
---@field TrollPathMetadata any
---@field WaterMetadata any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BoundActionButton
---@class TG.Script_VallhundGame_OL_BoundActionButton
---@field GameInputActionWidget TG.Script_VallhundGame_OL_ActionUserWidget
---@field GamepadStyle any
---@field KeyboardStyle any
---@field ShowActionWidgetForInputType integer
---@field TouchStyle any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BtCharacterComponent
---@class TG.Script_VallhundGame_OL_BtCharacterComponent: TG.Script_OLBehaviorTree_OL_BtComponent
---@field InitialBrain integer
---@field ControllerChanged fun(self: TG.Script_VallhundGame_OL_BtCharacterComponent, Pawn: any, OldController: any, NewController: any)
---@field DeathChanged fun(self: TG.Script_VallhundGame_OL_BtCharacterComponent, Character: TG.Script_VallhundGame_OL_CharacterBase, bDead: boolean)
---@field GetSelectedBrain fun(self: TG.Script_VallhundGame_OL_BtCharacterComponent): integer
---@field HighSignificance fun(self: TG.Script_VallhundGame_OL_BtCharacterComponent)
---@field LowSignificance fun(self: TG.Script_VallhundGame_OL_BtCharacterComponent)
---@field MediumSignificance fun(self: TG.Script_VallhundGame_OL_BtCharacterComponent)
---@field OnBrainSelectionApplied fun(self: TG.Script_VallhundGame_OL_BtCharacterComponent, Kind: integer)
---@field SelectBrain fun(self: TG.Script_VallhundGame_OL_BtCharacterComponent, Kind: integer, Factory: any): boolean
---@field SetRestoring fun(self: TG.Script_VallhundGame_OL_BtCharacterComponent, bRestoring: boolean)
---@field ValidateContextFactory fun(self: TG.Script_VallhundGame_OL_BtCharacterComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BtMoveRequest
---@class TG.Script_VallhundGame_OL_BtMoveRequest: TG.Script_VallhundGame_OL_AITask_MoveTo
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BtMoveToTask
---@class TG.Script_VallhundGame_OL_BtMoveToTask: TG.Script_OLBehaviorTree_BtTask
---@field Controller any
---@field Move TG.Script_VallhundGame_OL_BtMoveRequest
---@field MoveSignal any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BuffGameplayEffect
---@class TG.Script_VallhundGame_OL_BuffGameplayEffect: TG.Script_VallhundGame_VallhundGameplayEffect
local declaration = {}
end

do
--- /Script/VallhundGame.OL_BuildingBase
---@class TG.Script_VallhundGame_OL_BuildingBase
---@field TagContainer any
---@field ReceiveGetOwnedGameplayTags fun(self: TG.Script_VallhundGame_OL_BuildingBase): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ButtonGroup
---@class TG.Script_VallhundGame_OL_ButtonGroup
---@field ClearButtonGroup fun(self: TG.Script_VallhundGame_OL_ButtonGroup)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CampsiteAnchorActor_Valin
---@class TG.Script_VallhundGame_OL_CampsiteAnchorActor_Valin: TG.Script_OLCampsites_OL_CampsiteAnchorActor
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CampsiteOccupantSpec_ActorPerSocket
---@class TG.Script_VallhundGame_OL_CampsiteOccupantSpec_ActorPerSocket: TG.Script_OLCampsites_OL_CampsiteOccupantSpec
---@field ActorClass any
---@field AttackToSocket boolean
---@field MaxCount integer
---@field PerSocketChance number
---@field RelativeTransform any
---@field ShuffleSockets boolean
---@field SocketTag any
---@field K2_OnActorSpawned fun(self: TG.Script_VallhundGame_OL_CampsiteOccupantSpec_ActorPerSocket, Campsite: TG.Script_OLCampsites_OL_CampsiteAnchorActor, SpawnedActor: any, Socket: any)
---@field ShouldPopulate fun(self: TG.Script_VallhundGame_OL_CampsiteOccupantSpec_ActorPerSocket, Campsite: TG.Script_OLCampsites_OL_CampsiteAnchorActor): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CampsiteOccupantSpec_SpawnGnome
---@class TG.Script_VallhundGame_OL_CampsiteOccupantSpec_SpawnGnome: TG.Script_VallhundGame_OL_CampsiteOccupantSpec_SpawnIdentity
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CampsiteOccupantSpec_SpawnIdentity
---@class TG.Script_VallhundGame_OL_CampsiteOccupantSpec_SpawnIdentity: TG.Script_OLCampsites_OL_CampsiteOccupantSpec
---@field Identity TG.Script_VallhundGame_OL_VaesenIdentityDescription
---@field MaxCount integer
---@field PerSocketChance number
---@field RelativeTransform any
---@field ShuffleSockets boolean
---@field SocketTag any
---@field K2_OnActorSpawned fun(self: TG.Script_VallhundGame_OL_CampsiteOccupantSpec_SpawnIdentity, Campsite: TG.Script_OLCampsites_OL_CampsiteAnchorActor, SpawnedActor: any, Socket: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CampsiteOccupantSpec_SpawnValin
---@class TG.Script_VallhundGame_OL_CampsiteOccupantSpec_SpawnValin: TG.Script_VallhundGame_OL_CampsiteOccupantSpec_SpawnIdentity
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CaveHallActor
---@class TG.Script_VallhundGame_OL_CaveHallActor
---@field BoxComponent any
---@field SizeX number
---@field SizeY number
---@field SizeZ number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterActorComponent
---@class TG.Script_VallhundGame_OL_CharacterActorComponent: TG.Script_VallhundGame_OL_ActorComponent
---@field CacheOwnerAsBaseCharacter fun(self: TG.Script_VallhundGame_OL_CharacterActorComponent): boolean
---@field CacheSprygGnomeCharacterMovementComponent fun(self: TG.Script_VallhundGame_OL_CharacterActorComponent): boolean
---@field CacheVallhundAbilitySystemComponent fun(self: TG.Script_VallhundGame_OL_CharacterActorComponent): boolean
---@field CacheVallhundCharacterMovementComponent fun(self: TG.Script_VallhundGame_OL_CharacterActorComponent): boolean
---@field GetAsBaseCharacter fun(self: TG.Script_VallhundGame_OL_CharacterActorComponent): TG.Script_VallhundGame_OL_CharacterBase
---@field GetAsCharacterMovementComponent fun(self: TG.Script_VallhundGame_OL_CharacterActorComponent): TG.Script_VallhundGame_OL_BaseCharacterMovementComponent
---@field GetAsSprygGnomeCharacterMovementComponent fun(self: TG.Script_VallhundGame_OL_CharacterActorComponent): TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent
---@field ReceiveRestart fun(self: TG.Script_VallhundGame_OL_CharacterActorComponent)
---@field ReceiveSetupInput fun(self: TG.Script_VallhundGame_OL_CharacterActorComponent, EnhancedInputComponent: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterActorComponentInterface
---@class TG.Script_VallhundGame_OL_CharacterActorComponentInterface
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterBase
---@class TG.Script_VallhundGame_OL_CharacterBase
---@field AbilitySystemComponent TG.Script_VallhundGame_VallhundAbilitySystemComponent
---@field CharacterDataAsset TG.Script_VallhundGame_CharacterPrimaryDataAsset
---@field CharacterHeadOffset any
---@field GridInstanceComponent TG.Script_OLGridQuery_OL_GridInstanceComponent
---@field HasInitializedStartEquipment boolean
---@field IsDead boolean
---@field JumpDelegate any
---@field Mass number
---@field MoveIgnoreActorsReplicated any
---@field OnCharacterBaseLaunched any
---@field OnDeadChanged any
---@field OnPlayerStateChange any
---@field OnPostLanded any
---@field ShrinkColliderDelegate any
---@field SignificanceComponent TG.Script_VallhundGame_VallhundSignificanceComponent
---@field UnshrinkColliderDelegate any
---@field VoxelLandscapeCollisionInvoker any
---@field ClientRefreshMeshBlend fun(self: TG.Script_VallhundGame_OL_CharacterBase)
---@field DoGetMovementBase fun(self: TG.Script_VallhundGame_OL_CharacterBase): any
---@field GetCharacterDataAsset fun(self: TG.Script_VallhundGame_OL_CharacterBase): TG.Script_VallhundGame_CharacterPrimaryDataAsset
---@field GetCharacterTag fun(self: TG.Script_VallhundGame_OL_CharacterBase): any
---@field GetDialogueViewTransform fun(self: TG.Script_VallhundGame_OL_CharacterBase): any
---@field GetIsDead fun(self: TG.Script_VallhundGame_OL_CharacterBase): boolean
---@field GetOwnedGameplayTags fun(self: TG.Script_VallhundGame_OL_CharacterBase, TagContainer: any)
---@field GetVallhundAbilitySystemComponent fun(self: TG.Script_VallhundGame_OL_CharacterBase): TG.Script_VallhundGame_VallhundAbilitySystemComponent
---@field IgnoreActorWhenMoving fun(self: TG.Script_VallhundGame_OL_CharacterBase, Actor: any, ShouldIgnore: boolean)
---@field InitializeStartEquipment fun(self: TG.Script_VallhundGame_OL_CharacterBase, Inventories: any)
---@field OnDespawned fun(self: TG.Script_VallhundGame_OL_CharacterBase)
---@field OnRep_IsDead fun(self: TG.Script_VallhundGame_OL_CharacterBase)
---@field OnRep_MoveIgnoreActorsReplicated fun(self: TG.Script_VallhundGame_OL_CharacterBase, OldArray: any)
---@field OnSpawned fun(self: TG.Script_VallhundGame_OL_CharacterBase)
---@field ReceiveGetSpeakerName fun(self: TG.Script_VallhundGame_OL_CharacterBase): any
---@field ReceiveGetSpeakerTag fun(self: TG.Script_VallhundGame_OL_CharacterBase): any
---@field ReceiveOnCharacterEnteredDialogue fun(self: TG.Script_VallhundGame_OL_CharacterBase, InDialogueScene: TG.Script_VallhundGame_OL_DialogueScene)
---@field ReceiveOnPlayerStateChanged fun(self: TG.Script_VallhundGame_OL_CharacterBase, NewPlayerState: any, OldPlayerState: any)
---@field ReceivePostInitializeComponents fun(self: TG.Script_VallhundGame_OL_CharacterBase)
---@field ReceiveRestart fun(self: TG.Script_VallhundGame_OL_CharacterBase)
---@field ReceiveSetupPlayerInputComponent fun(self: TG.Script_VallhundGame_OL_CharacterBase, PlayerInputComponent: any)
---@field ResetCamera fun(self: TG.Script_VallhundGame_OL_CharacterBase, SkipCameraBlend: boolean)
---@field Server_ClientReady fun(self: TG.Script_VallhundGame_OL_CharacterBase)
---@field Server_SetCharacterHiddenInGame fun(self: TG.Script_VallhundGame_OL_CharacterBase, NewHiddenInGame: boolean)
---@field SetIsDead fun(self: TG.Script_VallhundGame_OL_CharacterBase, NewDead: boolean)
---@field SetMovementBase fun(self: TG.Script_VallhundGame_OL_CharacterBase, NewBase: any, BoneName: any, NotifyActor: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationAssetButton
---@class TG.Script_VallhundGame_OL_CharacterCustomizationAssetButton
---@field AssetName any
---@field GetAssetName fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationAssetButton): any
---@field OnAssetLoaded fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationAssetButton, Asset: TG.Script_VallhundGame_OL_BaseCustomizationAsset)
---@field SetNamedAssetToPresent fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationAssetButton, AssetObjectName: any, Asset: TG.Script_VallhundGame_OL_BaseCustomizationAsset)
---@field SetUnamedAssetToPresent fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationAssetButton, Asset: TG.Script_VallhundGame_OL_BaseCustomizationAsset)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationCollection
---@class TG.Script_VallhundGame_OL_CharacterCustomizationCollection: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field CollectionCharacterType any
---@field CustomizationDeformAssets any
---@field CustomizationMeshAssets any
---@field CustomizationParameterAssets any
---@field GatherAllCustomizationAssets fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationCollection)
---@field GetAllNamesForDeforms fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationCollection): any
---@field GetAllNamesForMeshSlot fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationCollection, InSlotTag: any, InGenderTag: any): any
---@field GetAllNamesForParameterSlot fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationCollection, InSlotTag: any, InGenderTag: any): any
---@field GetCollectionCharacterType fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationCollection): any
---@field GetCustomizationDeformAsset fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationCollection, InAssetName: any): any
---@field GetCustomizationMeshAsset fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationCollection, InAssetName: any, InSlotTag: any): any
---@field GetCustomizationParameterAsset fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationCollection, InAssetName: any, InSlotTag: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationCollectionEntry
---@class TG.Script_VallhundGame_OL_CharacterCustomizationCollectionEntry
---@field EntryAsset any
---@field EntryGenderTag any
---@field EntryId any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationCollectionSlotMap
---@class TG.Script_VallhundGame_OL_CharacterCustomizationCollectionSlotMap
---@field Map any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationColorPicker
---@class TG.Script_VallhundGame_OL_CharacterCustomizationColorPicker: TG.Script_VallhundGame_OL_CharacterCustomizationAssetButton
---@field ColorVisualizer any
---@field PickColor any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationComponent
---@class TG.Script_VallhundGame_OL_CharacterCustomizationComponent: TG.Script_VallhundGame_OL_CharacterActorComponent
---@field BaseCustomizationDescriptor TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor
---@field CustomizationCollection TG.Script_VallhundGame_OL_CharacterCustomizationCollection
---@field CustomizationSlots any
---@field FinalCustomizationDescriptor TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor
---@field GeneratedCustomizationMeshes any
---@field MainCustomizationMesh any
---@field OnCustomizationUpdateFinished any
---@field SkinOverrideName any
---@field SkinOverrideParameters TG.Script_VallhundGame_OL_ParameterCustomizationAsset
---@field AddSlotOverride fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, SlotDescriptor: TG.Script_VallhundGame_OL_CustomizationSlotDescriptor, GenerateNewDescriptor: boolean)
---@field CleanupAllSlots fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent)
---@field CleanupGeneratedData fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent)
---@field ClearAllSlotOverrides fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, GenerateNewDescriptor: boolean)
---@field ClearSkinOverride fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent)
---@field CopyBaseCustomizationDescriptor fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, Out: TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor)
---@field CopyFinalCustomizationDescriptor fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, Out: TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor)
---@field HasAnyCustomization fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent): boolean
---@field OnCustomizationAssetsLoaded fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent)
---@field OnRep_FinalCustomizationDescriptor fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent)
---@field OnRep_SkinOverrideName fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent)
---@field OnSkinOverrideAssetLoaded fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, AssetPath: any, LoadedObject: any)
---@field RemoveSlotOverride fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, SlotTag: any, GenerateNewDescriptor: boolean)
---@field SetBaseCustomizationDescriptor fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, InDescriptor: TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor, GenerateNewDescriptor: boolean)
---@field SetBaseCustomizationDescriptorFromPreset fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, InPreset: TG.Script_VallhundGame_OL_CharacterCustomizationPreset, GenerateNewDescriptor: boolean)
---@field SetForcedLodLevel fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, InLodLevel: integer)
---@field SetLightChannels fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, bInLightChannel0: boolean, bInLightChannel1: boolean, bInLightChannel2: boolean)
---@field SetMainCustomizationMesh fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, InMainCustomizationMesh: any)
---@field SetSkinOverrideFromName fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationComponent, InAssetName: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationConfigurator
---@class TG.Script_VallhundGame_OL_CharacterCustomizationConfigurator
---@field CharacterGender any
---@field CharacterMeshDeform any
---@field CharacterType any
---@field CustomizationSlots any
---@field GetSlotDescriptorValue fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationConfigurator, Tag: any, CustomizationValueType: integer): any
---@field LoadFromDescriptor fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationConfigurator, InDescriptor: TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor)
---@field PopulateDescriptor fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationConfigurator, InDescriptor: TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor)
---@field Reset fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationConfigurator)
---@field SetSlotDescriptorValue fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationConfigurator, Tag: any, CustomizationValueType: integer, Value: any): boolean
---@field ToStrings fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationConfigurator, Tags: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationDescriptor
---@class TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor
---@field CharacterScale number
---@field CharacterType any
---@field CustomizationSlots any
---@field DeformData TG.Script_VallhundGame_OL_CustomizationDeformData
---@field DeformName any
---@field SkinOverrideParameters any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationDummy
---@class TG.Script_VallhundGame_OL_CharacterCustomizationDummy
---@field AnimBlueprintClass any
---@field AnimationMode integer
---@field AnimationToPlay any
---@field CustomizationComponent TG.Script_VallhundGame_OL_CharacterCustomizationComponent
---@field CustomizationData TG.Script_VallhundGame_OL_CharacterCustomizationPreset
---@field ForcedLodLevel integer
---@field GeneratedDescriptor TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor
---@field IdentityToModify any
---@field MainMeshComponent any
---@field ShouldAnimateInEditor boolean
---@field bLightingChannel0 boolean
---@field bLightingChannel1 boolean
---@field bLightingChannel2 boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationGenericButton
---@class TG.Script_VallhundGame_OL_CharacterCustomizationGenericButton: TG.Script_VallhundGame_OL_CharacterCustomizationAssetButton
---@field IconImage any
---@field SetIconImage fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationGenericButton, Texture: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationInputHandler
---@class TG.Script_VallhundGame_OL_CharacterCustomizationInputHandler
---@field ReceiveSetupPlayerInputComponent fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationInputHandler, PlayerInputComponent: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationPreset
---@class TG.Script_VallhundGame_OL_CharacterCustomizationPreset
---@field Accessory any
---@field AccessoryParameters any
---@field Back any
---@field BackParameters any
---@field Beard any
---@field BeardParameters any
---@field CharacterGender any
---@field CharacterMesh any
---@field CharacterMeshDeform any
---@field CharacterMeshParameters any
---@field CharacterScale number
---@field CharacterType any
---@field ClothingBottom any
---@field ClothingBottomParameters any
---@field ClothingTop any
---@field ClothingTopParameters any
---@field Hair any
---@field HairParameters any
---@field Hat any
---@field HatParameters any
---@field Head any
---@field SkinOverrideParameters any
---@field UnderwearBottom any
---@field UnderwearBottomParameters any
---@field UnderwearTop any
---@field UnderwearTopParameters any
---@field VoicePack any
---@field GetAccessoryNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetAccessoryParameterNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetBackNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetBackParameterNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetBeardNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetBeardParameterNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetCharacterMeshDeformNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetCharacterMeshNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetCharacterMeshParameterNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetClothingBottomNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetClothingBottomParameterNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetClothingTopNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetClothingTopParameterNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetHairNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetHairParameterNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetHatNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetHatParameterNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetHeadNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetHeadParameterNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetSkinOverrideParameters fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetUnderwearBottomNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetUnderwearBottomParameterNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetUnderwearTopNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field GetUnderwearTopParameterNames fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset): any
---@field PopulateDescriptor fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationPreset, InDescriptor: TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterCustomizationSubsystem
---@class TG.Script_VallhundGame_OL_CharacterCustomizationSubsystem
---@field CustomizationCollections any
---@field GetCustomizationCollection fun(self: TG.Script_VallhundGame_OL_CharacterCustomizationSubsystem, InCharacterType: any): TG.Script_VallhundGame_OL_CharacterCustomizationCollection
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterDeveloperSettings
---@class TG.Script_VallhundGame_OL_CharacterDeveloperSettings
---@field GnomeNames any
---@field VaesenIdentityDataCollection any
---@field VaesenNames any
---@field Get fun(self: TG.Script_VallhundGame_OL_CharacterDeveloperSettings): TG.Script_VallhundGame_OL_CharacterDeveloperSettings
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterFunctionLibrary
---@class TG.Script_VallhundGame_OL_CharacterFunctionLibrary
---@field GetCharacterDataAsset fun(self: TG.Script_VallhundGame_OL_CharacterFunctionLibrary, InActor: any): TG.Script_VallhundGame_CharacterPrimaryDataAsset
---@field GetCharacterTag fun(self: TG.Script_VallhundGame_OL_CharacterFunctionLibrary, InActor: any): any
---@field GetComponentDataAssetByType fun(self: TG.Script_VallhundGame_OL_CharacterFunctionLibrary, InActor: any, InType: any): TG.Script_VallhundGame_CharacterComponentDataAsset
---@field GetFeetTransform fun(self: TG.Script_VallhundGame_OL_CharacterFunctionLibrary, InActor: any): any
---@field GetIdentityDescription fun(self: TG.Script_VallhundGame_OL_CharacterFunctionLibrary, InActor: any): any
---@field GetIdentityRuntimeData fun(self: TG.Script_VallhundGame_OL_CharacterFunctionLibrary, InActor: any): TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field IsDead fun(self: TG.Script_VallhundGame_OL_CharacterFunctionLibrary, InActor: any): boolean
---@field IsLocallyControlled fun(self: TG.Script_VallhundGame_OL_CharacterFunctionLibrary, InActor: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterMeshCustomizationAsset
---@class TG.Script_VallhundGame_OL_CharacterMeshCustomizationAsset: TG.Script_VallhundGame_OL_SkeletalMeshCustomizationAsset
---@field MorphTargetsToApply any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterPopulationSettings
---@class TG.Script_VallhundGame_OL_CharacterPopulationSettings
---@field Layer any
---@field MaxSpawnsPerTick integer
---@field QueryAttemptsPerTick integer
---@field Stack any
---@field TickInterval number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterQuestBundle
---@class TG.Script_VallhundGame_OL_CharacterQuestBundle
---@field Conditions any
---@field Entries any
---@field AllQuestsOfTypeCompleted fun(self: TG.Script_VallhundGame_OL_CharacterQuestBundle, WorldContextObject: any, QuestType: any): boolean
---@field AreConditionsMet fun(self: TG.Script_VallhundGame_OL_CharacterQuestBundle, WorldContextObject: any): boolean
---@field GetCurrentDialogue fun(self: TG.Script_VallhundGame_OL_CharacterQuestBundle, WorldContextObject: any): TG.Script_OLDialogue_OL_Dialogue
---@field GetDialogueFromEntry fun(self: TG.Script_VallhundGame_OL_CharacterQuestBundle, InEntry: TG.Script_VallhundGame_OL_CharacterQuestBundleEntry, InQuestReplicationActor: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor): TG.Script_OLDialogue_OL_Dialogue
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterQuestBundleEntry
---@class TG.Script_VallhundGame_OL_CharacterQuestBundleEntry
---@field QuestActiveDialogue TG.Script_OLDialogue_OL_Dialogue
---@field QuestAsset TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset
---@field QuestFinishDialogue TG.Script_OLDialogue_OL_Dialogue
---@field QuestStartDialogue TG.Script_OLDialogue_OL_Dialogue
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterRepresentation
---@class TG.Script_VallhundGame_OL_CharacterRepresentation
---@field CameraRenderMaterial any
---@field CharacterPocketWorldGameplayTag any
---@field PocketCaptureInstance any
---@field RenderImage any
---@field Spinner any
---@field DestroyLevelInstance fun(self: TG.Script_VallhundGame_OL_CharacterRepresentation, LevelInstance: any)
---@field InitLevelInstance fun(self: TG.Script_VallhundGame_OL_CharacterRepresentation, LevelInstance: any)
---@field LevelReadyHook fun(self: TG.Script_VallhundGame_OL_CharacterRepresentation, LevelInstance: any)
---@field OnLevelReady fun(self: TG.Script_VallhundGame_OL_CharacterRepresentation, LevelInstance: any)
---@field SetPocketCaptureInstance fun(self: TG.Script_VallhundGame_OL_CharacterRepresentation, PocketCapture: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterSpawnHandle
---@class TG.Script_VallhundGame_OL_CharacterSpawnHandle
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterSpawningSubsystem
---@class TG.Script_VallhundGame_OL_CharacterSpawningSubsystem
---@field PendingSpawnHandles any
---@field FlushCharacterSpawning fun(self: TG.Script_VallhundGame_OL_CharacterSpawningSubsystem, WorldContextObject: any)
---@field K2_RequestCharacterSpawn fun(self: TG.Script_VallhundGame_OL_CharacterSpawningSubsystem, SpawnCallback: any, InSpawnRequest: TG.Script_VallhundGame_CharacterSpawnRequest, WorldContextObject: any): TG.Script_VallhundGame_OL_CharacterSpawnHandle
---@field OnCharacterAssetsLoaded fun(self: TG.Script_VallhundGame_OL_CharacterSpawningSubsystem, SpawnHandleId: TG.Script_VallhundGame_OL_CharacterSpawnHandle)
---@field OnCharacterPrimaryDataAssetLoaded fun(self: TG.Script_VallhundGame_OL_CharacterSpawningSubsystem, SpawnHandleId: TG.Script_VallhundGame_OL_CharacterSpawnHandle)
---@field RequestCharacterSpawn fun(self: TG.Script_VallhundGame_OL_CharacterSpawningSubsystem, InSpawnRequest: TG.Script_VallhundGame_CharacterSpawnRequest, WorldContextObject: any): TG.Script_VallhundGame_OL_CharacterSpawnHandle
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CharacterSubsystem
---@class TG.Script_VallhundGame_OL_CharacterSubsystem
---@field OnCharacterDespawned any
---@field OnCharacterSpawned any
---@field characters any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Character_ActorSpawnHandler
---@class TG.Script_VallhundGame_OL_Character_ActorSpawnHandler: TG.Script_OLDynamicSpawning_OL_ActorSpawnHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CheatDebugTriggerCheat
---@class TG.Script_VallhundGame_OL_CheatDebugTriggerCheat: TG.Script_OLDeveloperConsole_OL_ConsoleCheat
---@field Run fun(self: TG.Script_VallhundGame_OL_CheatDebugTriggerCheat, Context: TG.Script_OLDeveloperConsole_OL_ConsoleExecution, TriggerMessage: string)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CinematicSequenceComponent
---@class TG.Script_VallhundGame_OL_CinematicSequenceComponent
---@field Keyframes any
---@field MaxRecordTime number
---@field OnSequenceStateChanged any
---@field PlaybackSpeedScale number
---@field RecordingRate number
---@field SequenceState integer
---@field GetPlaybackProgress fun(self: TG.Script_VallhundGame_OL_CinematicSequenceComponent): number
---@field GetRecordingDuration fun(self: TG.Script_VallhundGame_OL_CinematicSequenceComponent): number
---@field GetSequenceState fun(self: TG.Script_VallhundGame_OL_CinematicSequenceComponent): integer
---@field HasRecording fun(self: TG.Script_VallhundGame_OL_CinematicSequenceComponent): boolean
---@field IsPlaying fun(self: TG.Script_VallhundGame_OL_CinematicSequenceComponent): boolean
---@field StartPlayback fun(self: TG.Script_VallhundGame_OL_CinematicSequenceComponent)
---@field StartRecording fun(self: TG.Script_VallhundGame_OL_CinematicSequenceComponent)
---@field StopPlayback fun(self: TG.Script_VallhundGame_OL_CinematicSequenceComponent)
---@field StopRecording fun(self: TG.Script_VallhundGame_OL_CinematicSequenceComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ClassFunctionLibrary
---@class TG.Script_VallhundGame_OL_ClassFunctionLibrary
---@field LoadClass_Synchronous_DoNotOveruseThis fun(self: TG.Script_VallhundGame_OL_ClassFunctionLibrary, SoftClass: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ClimbData
---@class TG.Script_VallhundGame_OL_ClimbData
---@field ClimbDifficulty number
---@field ClimbNormal any
---@field ClimbPosition any
---@field PhysicalMaterial any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ClothingPieceCustomizationAsset
---@class TG.Script_VallhundGame_OL_ClothingPieceCustomizationAsset: TG.Script_VallhundGame_OL_SkeletalMeshCustomizationAsset
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CollisionFilter
---@class TG.Script_VallhundGame_OL_CollisionFilter
---@field CollisionChannels any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ComboBoxKey
---@class TG.Script_VallhundGame_OL_ComboBoxKey
---@field GetOnGenerateContentWidget fun(self: TG.Script_VallhundGame_OL_ComboBoxKey): any
---@field GetOnGenerateItemWidget fun(self: TG.Script_VallhundGame_OL_ComboBoxKey): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CommonActivatableWidgetStack
---@class TG.Script_VallhundGame_OL_CommonActivatableWidgetStack
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CommonRichTextBlock
---@class TG.Script_VallhundGame_OL_CommonRichTextBlock
---@field SetFontSizeMultiplier fun(self: TG.Script_VallhundGame_OL_CommonRichTextBlock, InFontSizeMultiplier: number)
---@field SetFontSizeOverride fun(self: TG.Script_VallhundGame_OL_CommonRichTextBlock, InFontSize: number)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CommonTextBlock
---@class TG.Script_VallhundGame_OL_CommonTextBlock
---@field SetFontSizeMultiplier fun(self: TG.Script_VallhundGame_OL_CommonTextBlock, InFontSizeMultiplier: number)
---@field SetFontSizeOverride fun(self: TG.Script_VallhundGame_OL_CommonTextBlock, InFontSize: number)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CommonUserWidget
---@class TG.Script_VallhundGame_OL_CommonUserWidget
---@field WidgetGameplayTag any
---@field WidgetLockedVisibility integer
---@field WidgetUnlockedVisibility integer
---@field bForceHidden boolean
---@field AddUIVisibilityBindings fun(self: TG.Script_VallhundGame_OL_CommonUserWidget)
---@field ApplyVisibilityFromUITag fun(self: TG.Script_VallhundGame_OL_CommonUserWidget, NewVisibility: integer)
---@field GetPreferedVisibility fun(self: TG.Script_VallhundGame_OL_CommonUserWidget): integer
---@field OnVisibleUIGameplayTagsChanged fun(self: TG.Script_VallhundGame_OL_CommonUserWidget, VisibleUIGameplayTagsContainer: any)
---@field OnVisiblityChangedFromUITagChange fun(self: TG.Script_VallhundGame_OL_CommonUserWidget, NewVisibility: integer)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CommonVideoPlayer
---@class TG.Script_VallhundGame_OL_CommonVideoPlayer
---@field OnMediaOpenFailedEvent any
---@field OnPlaybackCompleteEvent any
---@field OnPlaybackPausedEvent any
---@field OnPlaybackResumedEvent any
---@field OnReadyToPlayEvent any
---@field OpenVideo fun(self: TG.Script_VallhundGame_OL_CommonVideoPlayer, Source: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ComponentFunctionLibrary
---@class TG.Script_VallhundGame_OL_ComponentFunctionLibrary
---@field GetExpected fun(self: TG.Script_VallhundGame_OL_ComponentFunctionLibrary, Component: any, Actor: any, bEnsureIfNotFound: boolean): any
---@field RegisterComponent fun(self: TG.Script_VallhundGame_OL_ComponentFunctionLibrary, InComponent: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConfigPrimaryDataAsset
---@class TG.Script_VallhundGame_OL_ConfigPrimaryDataAsset: TG.Script_VallhundGame_VallhundPrimaryDataAsset
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsoleActorClassProvider
---@class TG.Script_VallhundGame_OL_ConsoleActorClassProvider: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsoleAttributeProvider
---@class TG.Script_VallhundGame_OL_ConsoleAttributeProvider: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsoleBiomeProvider
---@class TG.Script_VallhundGame_OL_ConsoleBiomeProvider: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsoleCharacterProvider
---@class TG.Script_VallhundGame_OL_ConsoleCharacterProvider: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsoleEngineValueProvider
---@class TG.Script_VallhundGame_OL_ConsoleEngineValueProvider: TG.Script_OLDeveloperConsole_OL_ConsoleValueProvider
---@field ClassConstraint any
---@field Source integer
---@field bClassNameOnly boolean
---@field bConcreteClassesOnly boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsoleItemThumbnail
---@class TG.Script_VallhundGame_OL_ConsoleItemThumbnail: TG.Script_OLDeveloperConsole_OL_ConsoleThumbnail
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsoleLocationProvider
---@class TG.Script_VallhundGame_OL_ConsoleLocationProvider: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsoleLoreProvider
---@class TG.Script_VallhundGame_OL_ConsoleLoreProvider: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsoleLoreTypeProvider
---@class TG.Script_VallhundGame_OL_ConsoleLoreTypeProvider: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsolePlayerProvider
---@class TG.Script_VallhundGame_OL_ConsolePlayerProvider: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsoleSaveProvider
---@class TG.Script_VallhundGame_OL_ConsoleSaveProvider: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsoleUIVisibilityProvider
---@class TG.Script_VallhundGame_OL_ConsoleUIVisibilityProvider: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsumableData
---@class TG.Script_VallhundGame_OL_ConsumableData
---@field Effects any
---@field Ingredients any
---@field ItemDefinition any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ConsumableEffect
---@class TG.Script_VallhundGame_OL_ConsumableEffect
---@field EffectClass any
---@field EvaluatedAmount number
---@field Level number
---@field Multiplier number
---@field bUseEvaluatedAmount boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Counter
---@class TG.Script_VallhundGame_OL_Counter
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CounterFactoryFunctionLibrary
---@class TG.Script_VallhundGame_OL_CounterFactoryFunctionLibrary
---@field Make fun(self: TG.Script_VallhundGame_OL_CounterFactoryFunctionLibrary, InitialValue: integer): TG.Script_VallhundGame_OL_Counter
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CounterFunctionLibrary
---@class TG.Script_VallhundGame_OL_CounterFunctionLibrary
---@field Get fun(self: TG.Script_VallhundGame_OL_CounterFunctionLibrary, Counter: TG.Script_VallhundGame_OL_Counter): integer
---@field InC fun(self: TG.Script_VallhundGame_OL_CounterFunctionLibrary, Counter: TG.Script_VallhundGame_OL_Counter)
---@field IncAndGet fun(self: TG.Script_VallhundGame_OL_CounterFunctionLibrary, Counter: TG.Script_VallhundGame_OL_Counter): integer
---@field Set fun(self: TG.Script_VallhundGame_OL_CounterFunctionLibrary, Counter: TG.Script_VallhundGame_OL_Counter, Value: integer)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CustomizationDeformData
---@class TG.Script_VallhundGame_OL_CustomizationDeformData
---@field MorphTargets any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CustomizationMorphTarget
---@class TG.Script_VallhundGame_OL_CustomizationMorphTarget
---@field MorphTargetMaxValue number
---@field MorphTargetMinValue number
---@field MorphTargetName any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CustomizationScreenComponent
---@class TG.Script_VallhundGame_OL_CustomizationScreenComponent
---@field CustomizationWidgetClass any
---@field LayerTag any
---@field OpenCustomizationScreenForPlayer fun(self: TG.Script_VallhundGame_OL_CustomizationScreenComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CustomizationSlotDescriptor
---@class TG.Script_VallhundGame_OL_CustomizationSlotDescriptor
---@field SlotAttachSocket any
---@field SlotMesh any
---@field SlotParameters any
---@field SlotTag any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_CustomizationSlotEntry
---@class TG.Script_VallhundGame_OL_CustomizationSlotEntry
---@field EntryComponent any
---@field EntrySlotTag any
---@field SlotOwnsComponentLifetime boolean
---@field SlotParameters TG.Script_VallhundGame_OL_ParameterCustomizationAsset
---@field SlotSkeletalMesh TG.Script_VallhundGame_OL_SkeletalMeshCustomizationAsset
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DebugContext
---@class TG.Script_VallhundGame_OL_DebugContext
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DebugDrawFunctionLibrary
---@class TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary
---@field CreateVisualLogDrawer fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, InObject: any, Category: any): TG.Script_VallhundGame_OL_DebugDrawer
---@field CreateWorldDrawer fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, WorldContextObject: any): TG.Script_VallhundGame_OL_DebugDrawer
---@field DrawArc fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, Drawer: TG.Script_VallhundGame_OL_DebugDrawer, Location: any, Radius: number, TauRadians: number)
---@field DrawArrow fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, From: any, To: any, Headsize: number)
---@field DrawArrowDelta fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, From: any, Delta: any, Headsize: number)
---@field DrawBox fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Location: any, Extents: any)
---@field DrawCapsule fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Location: any, HalfHeight: number, Radius: number)
---@field DrawCircle fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Location: any, Radius: number)
---@field DrawCirclePercentage fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, Drawer: TG.Script_VallhundGame_OL_DebugDrawer, Location: any, Radius: number, Percentage: number)
---@field DrawCoordinateSystem fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Location: any, Size: number)
---@field DrawCoordinateSystemTransform fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Transform: any, Size: number)
---@field DrawCoordinateSystemWithRotation fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Location: any, InRotation: any, Size: number)
---@field DrawHalfCircle fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Location: any, Radius: number)
---@field DrawLine fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, From: any, To: any)
---@field DrawLineDelta fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, From: any, Delta: any)
---@field DrawSphere fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Location: any, Radius: number)
---@field SetColor fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Color: any)
---@field SetDepthPriority fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, DepthPriority: integer)
---@field SetDuration fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Duration: number)
---@field SetFacingRotation fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Direction: any)
---@field SetRotation fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Rotation: any)
---@field SetRotationWithRotator fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Rotator: any)
---@field SetRotationWithTransform fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Transform: any)
---@field SetSegmentCount fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, SegmentCount: integer)
---@field SetThickness fun(self: TG.Script_VallhundGame_OL_DebugDrawFunctionLibrary, DebugDrawer: TG.Script_VallhundGame_OL_DebugDrawer, Thickness: number)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DebugDrawer
---@class TG.Script_VallhundGame_OL_DebugDrawer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DebugStartTimeCheat
---@class TG.Script_VallhundGame_OL_DebugStartTimeCheat: TG.Script_OLDeveloperConsole_OL_ConsoleCheat
---@field Run fun(self: TG.Script_VallhundGame_OL_DebugStartTimeCheat, Context: TG.Script_OLDeveloperConsole_OL_ConsoleExecution)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DebugTextInWorldSubsystem
---@class TG.Script_VallhundGame_OL_DebugTextInWorldSubsystem: TG.Script_OLCommonMultiplayer_OL_SubsystemBackedByRepActor
---@field AddDebugTextInLocation fun(self: TG.Script_VallhundGame_OL_DebugTextInWorldSubsystem, InPlayerController: any, TextHolder: any, Location: any, TextToDisplay: string, TextColor: any)
---@field AddDebugTextOnTopOfActor fun(self: TG.Script_VallhundGame_OL_DebugTextInWorldSubsystem, InPlayerController: any, TextHolder: any, TextToDisplay: string, TextColor: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DebugTextInWorldSubsystemActor
---@class TG.Script_VallhundGame_OL_DebugTextInWorldSubsystemActor: TG.Script_OLCommonMultiplayer_OL_SubsystemActor
---@field DebugTextToDisplay any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DefaultInventoryItem
---@class TG.Script_VallhundGame_OL_DefaultInventoryItem
---@field ItemDefinition any
---@field StackCount integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DeformCustomizationAsset
---@class TG.Script_VallhundGame_OL_DeformCustomizationAsset: TG.Script_VallhundGame_OL_BaseCustomizationAsset
---@field MorphTargets any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DestructibleObject
---@class TG.Script_VallhundGame_OL_DestructibleObject
---@field IsDestroyed boolean
---@field OnObjectDestroyed any
---@field GetIsDestroyed fun(self: TG.Script_VallhundGame_OL_DestructibleObject): boolean
---@field OnRep_IsDestroyed fun(self: TG.Script_VallhundGame_OL_DestructibleObject)
---@field ReceivePostInitializeComponents fun(self: TG.Script_VallhundGame_OL_DestructibleObject)
---@field SetIsDestroyed fun(self: TG.Script_VallhundGame_OL_DestructibleObject, InIsDestroyed: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DeveloperLoreSettings
---@class TG.Script_VallhundGame_OL_DeveloperLoreSettings
---@field NPCDataAssetWidget any
---@field RecipeDataAssetWidget any
---@field ResourcesDataAssetWidget any
---@field StoriesPoemsDataAssetWidget any
---@field VaesenAdditionalDataSlotWidget any
---@field VaesenDataAssetWidget any
---@field WorldDataAssetWidget any
---@field GetDefaultSettings fun(self: TG.Script_VallhundGame_OL_DeveloperLoreSettings): TG.Script_VallhundGame_OL_DeveloperLoreSettings
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DialogueAnimationCollection
---@class TG.Script_VallhundGame_OL_DialogueAnimationCollection
---@field CharacterTag any
---@field DialogueAnimations any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DialogueAnimationSet
---@class TG.Script_VallhundGame_OL_DialogueAnimationSet
---@field AnimationSequences any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DialogueAnimationSubsystem
---@class TG.Script_VallhundGame_OL_DialogueAnimationSubsystem
---@field AnimationCollectionMap any
---@field GetRandomStationaryAnimation fun(self: TG.Script_VallhundGame_OL_DialogueAnimationSubsystem, InCharacterType: any, InAnimationTag: any): any
---@field OnAnimationCollectionsLoaded fun(self: TG.Script_VallhundGame_OL_DialogueAnimationSubsystem, AssetType: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DialogueScene
---@class TG.Script_VallhundGame_OL_DialogueScene: TG.Script_OLDialogue_OL_DialogueInstance
---@field DialogueWidget TG.Script_VallhundGame_OL_DialogueWidget
---@field LoadedDialogueWidgetClass any
---@field PrimaryPlayerPawn any
---@field AddActorToDestroyOnDialogueFinish fun(self: TG.Script_VallhundGame_OL_DialogueScene, InActor: any)
---@field EnterDialogueScene fun(self: TG.Script_VallhundGame_OL_DialogueScene, InLocalPlayerController: TG.Script_VallhundGame_VallhundPlayerController, InIsParticipant: boolean)
---@field ReceiveDialoguePlayerRepossessed fun(self: TG.Script_VallhundGame_OL_DialogueScene)
---@field ReceiveFinishDialogue fun(self: TG.Script_VallhundGame_OL_DialogueScene)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DialogueSceneTransitionParams
---@class TG.Script_VallhundGame_OL_DialogueSceneTransitionParams
---@field TransitionDuration number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DialogueSequencePlayerAction
---@class TG.Script_VallhundGame_OL_DialogueSequencePlayerAction: TG.Script_OLDialogue_OL_DialogueDelayedAction
---@field CinematicSequence any
---@field LockDialogueDuringSequence boolean
---@field OnDialogueSequenceFinished fun(self: TG.Script_VallhundGame_OL_DialogueSequencePlayerAction)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DialogueSettings
---@class TG.Script_VallhundGame_OL_DialogueSettings
---@field DialogueWidget any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DialogueWidget
---@class TG.Script_VallhundGame_OL_DialogueWidget
---@field OwningDialogueComponent TG.Script_VallhundGame_OL_PlayerDialogueComponent
---@field UpdateDialogueLine fun(self: TG.Script_VallhundGame_OL_DialogueWidget, NewLine: TG.Script_OLDialogue_OL_DialogueLineContext)
---@field UpdateDialogueText fun(self: TG.Script_VallhundGame_OL_DialogueWidget, NewText: any)
---@field UpdateSpeakerName fun(self: TG.Script_VallhundGame_OL_DialogueWidget, NewName: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DifficultyProvider
---@class TG.Script_VallhundGame_OL_DifficultyProvider
---@field GetDifficulty fun(self: TG.Script_VallhundGame_OL_DifficultyProvider): number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DirectionalLightProperties
---@class TG.Script_VallhundGame_OL_DirectionalLightProperties: TG.Script_VallhundGame_OL_BaseLightProperties
---@field DiffuseScale number
---@field DisabledBrightness number
---@field IESBrightnessScale number
---@field IESTexture any
---@field LightFunctionFadeDistance number
---@field LightFunctionMaterial any
---@field LightFunctionScale any
---@field LightSourceAngle number
---@field LightingChannels any
---@field ShadowResolutionScale number
---@field SpecularScale number
---@field ViewLightingChannels any
---@field bUseIESBrightness boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DisableWorldRendering_Task
---@class TG.Script_VallhundGame_OL_DisableWorldRendering_Task: TG.Script_OLTasks_OL_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DisplayAllCheatsCheat
---@class TG.Script_VallhundGame_OL_DisplayAllCheatsCheat: TG.Script_OLDeveloperConsole_OL_ConsoleCheat
---@field Run fun(self: TG.Script_VallhundGame_OL_DisplayAllCheatsCheat, Context: TG.Script_OLDeveloperConsole_OL_ConsoleExecution)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DragDropObject
---@class TG.Script_VallhundGame_OL_DragDropObject
---@field DragDropWidget any
---@field DragDropWidgetOrigo any
---@field PlayerController any
---@field StartDragAndDropSound any
---@field StopDragAndDropSound any
---@field K2_OnCancelDragDrop fun(self: TG.Script_VallhundGame_OL_DragDropObject)
---@field K2_OnEndDragDrop fun(self: TG.Script_VallhundGame_OL_DragDropObject)
---@field SetDragDropWidget fun(self: TG.Script_VallhundGame_OL_DragDropObject, InDragDropWidget: any, InWidgetOrigo: any)
---@field SetStartDragAndDropSound fun(self: TG.Script_VallhundGame_OL_DragDropObject, Sound: any)
---@field SetStopDragAndDropSound fun(self: TG.Script_VallhundGame_OL_DragDropObject, Sound: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DragDropSubsystem
---@class TG.Script_VallhundGame_OL_DragDropSubsystem
---@field DragDropObject TG.Script_VallhundGame_OL_DragDropObject
---@field OnDragDropEnded any
---@field OnDragDropStarted any
---@field CancelDragDrop fun(self: TG.Script_VallhundGame_OL_DragDropSubsystem)
---@field EndDragDrop fun(self: TG.Script_VallhundGame_OL_DragDropSubsystem)
---@field GetDragDropObject fun(self: TG.Script_VallhundGame_OL_DragDropSubsystem): TG.Script_VallhundGame_OL_DragDropObject
---@field IsDragging fun(self: TG.Script_VallhundGame_OL_DragDropSubsystem): boolean
---@field StartDragDrop fun(self: TG.Script_VallhundGame_OL_DragDropSubsystem, DragDropObject: TG.Script_VallhundGame_OL_DragDropObject)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DragDropWidget
---@class TG.Script_VallhundGame_OL_DragDropWidget: TG.Script_VallhundGame_VallhundActivatableWidget
---@field K2_DragDropClick fun(self: TG.Script_VallhundGame_OL_DragDropWidget, InGeometry: any, InMouseEvent: any, DragDropObject: TG.Script_VallhundGame_OL_DragDropObject): any
---@field K2_DragDropEnter fun(self: TG.Script_VallhundGame_OL_DragDropWidget, InGeometry: any, InMouseEvent: any, DragDropObject: TG.Script_VallhundGame_OL_DragDropObject)
---@field K2_DragDropLeave fun(self: TG.Script_VallhundGame_OL_DragDropWidget, InMouseEvent: any, DragDropObject: TG.Script_VallhundGame_OL_DragDropObject)
---@field K2_DragDropRelease fun(self: TG.Script_VallhundGame_OL_DragDropWidget, InGeometry: any, InMouseEvent: any, DragDropObject: TG.Script_VallhundGame_OL_DragDropObject): any
---@field K2_OnDragDropDetected fun(self: TG.Script_VallhundGame_OL_DragDropWidget, MyGeometry: any, PointerEvent: any): TG.Script_VallhundGame_OL_DragDropObject
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DroneMovementComponent
---@class TG.Script_VallhundGame_OL_DroneMovementComponent
---@field FlyRadius number
---@field SetFlyRadius fun(self: TG.Script_VallhundGame_OL_DroneMovementComponent, InFlyRadius: number)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_DronePawn
---@class TG.Script_VallhundGame_OL_DronePawn
---@field AxisModifiers any
---@field BaseTurnRate number
---@field CinematicSequenceComponent TG.Script_VallhundGame_OL_CinematicSequenceComponent
---@field CollisionComponent any
---@field CurrentFollowTarget any
---@field EjectDroneAction any
---@field EjectDroneHandle integer
---@field FollowInterpSpeed number
---@field FollowOffset any
---@field FollowSearchRadius number
---@field FollowTargetAction any
---@field FollowTargetClass any
---@field FollowTargetHandle integer
---@field GlobalSpeedModifier number
---@field InputMappingContext any
---@field LookHandle integer
---@field LookInputAction any
---@field MeshHiddenInGame boolean
---@field MovementComponent any
---@field MovementHandle integer
---@field MovementInputAction any
---@field OrbitAzimuth number
---@field OrbitElevation number
---@field OrbitMaxElevation number
---@field OrbitMinElevation number
---@field OrbitRadius number
---@field OrbitSpeed number
---@field OriginalPawn any
---@field ScrollHandle integer
---@field ScrollInputAction any
---@field SkeletalMeshComponent any
---@field TeleportOwnerToDroneAction any
---@field TeleportOwnerToDroneHandle integer
---@field ToggleShowMeshAction any
---@field ToggleShowMeshHandle integer
---@field bFollowOffsetRelativeToTarget boolean
---@field DestroyDrone fun(self: TG.Script_VallhundGame_OL_DronePawn)
---@field EjectDrone fun(self: TG.Script_VallhundGame_OL_DronePawn)
---@field GetFollowTarget fun(self: TG.Script_VallhundGame_OL_DronePawn): any
---@field InitializeDrone fun(self: TG.Script_VallhundGame_OL_DronePawn, InOriginalPawn: any, InPlayerController: any)
---@field IsFollowingTarget fun(self: TG.Script_VallhundGame_OL_DronePawn): boolean
---@field Look fun(self: TG.Script_VallhundGame_OL_DronePawn, Value: any)
---@field Move fun(self: TG.Script_VallhundGame_OL_DronePawn, Value: any)
---@field OnRep_bMeshHiddenInGame fun(self: TG.Script_VallhundGame_OL_DronePawn)
---@field Scroll fun(self: TG.Script_VallhundGame_OL_DronePawn, Value: any)
---@field TeleportOwnerToDrone fun(self: TG.Script_VallhundGame_OL_DronePawn)
---@field ToggleFollowTarget fun(self: TG.Script_VallhundGame_OL_DronePawn)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EnableWorldRendering_Task
---@class TG.Script_VallhundGame_OL_EnableWorldRendering_Task: TG.Script_OLTasks_OL_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterBudgetData
---@class TG.Script_VallhundGame_OL_EncounterBudgetData: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field CharacterCosts any
---@field EncounterTiers any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterCharacter
---@class TG.Script_VallhundGame_OL_EncounterCharacter
---@field CharacterTag any
---@field CharacterTier integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterCharacterCost
---@class TG.Script_VallhundGame_OL_EncounterCharacterCost
---@field CharacterClass integer
---@field CharacterType any
---@field Costs any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterCharacterCostOption
---@class TG.Script_VallhundGame_OL_EncounterCharacterCostOption
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterDescriptor
---@class TG.Script_VallhundGame_OL_EncounterDescriptor
---@field EncounterCharacters any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterDeveloperSettings
---@class TG.Script_VallhundGame_OL_EncounterDeveloperSettings
---@field EncounterBudgetData any
---@field EncounterPCGPointGenerationGraph any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterPOISpawner
---@class TG.Script_VallhundGame_OL_EncounterPOISpawner: TG.Script_VallhundGame_OL_EncounterSpawner
---@field GenerateInsideExclusionSpline boolean
---@field GenerationPointDistance number
---@field PCGComponent any
---@field PCGPointGenerationGraph any
---@field ShowDebug boolean
---@field SpawnPointComponent TG.Script_VallhundGame_OL_EncounterSpawnPointComponent
---@field VoxelCollisionInvoker any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterSpawnPoint
---@class TG.Script_VallhundGame_OL_EncounterSpawnPoint
---@field SpawnPointBounds any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterSpawnPointComponent
---@class TG.Script_VallhundGame_OL_EncounterSpawnPointComponent
---@field StoredSpawnPoints any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterSpawner
---@class TG.Script_VallhundGame_OL_EncounterSpawner
---@field BudgetData TG.Script_VallhundGame_OL_EncounterBudgetData
---@field DebugSpawnCycling boolean
---@field DebugTextRender any
---@field DebugTimeBetweenRefreshes number
---@field Descriptor TG.Script_VallhundGame_OL_EncounterDescriptor
---@field EncounterTier integer
---@field Spawnpoints any
---@field BP_OnCharacterSpawned fun(self: TG.Script_VallhundGame_OL_EncounterSpawner, SpawnedCharacter: any, CharacterDifficulty: number, CharacterRotinnBuff: number)
---@field BP_OnEncounterFullySpawned fun(self: TG.Script_VallhundGame_OL_EncounterSpawner)
---@field SpawnEncounter fun(self: TG.Script_VallhundGame_OL_EncounterSpawner)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterTier
---@class TG.Script_VallhundGame_OL_EncounterTier
---@field ClassLimitations any
---@field RotinnBuff number
---@field TierBudget integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EncounterTierClassLimitation
---@class TG.Script_VallhundGame_OL_EncounterTierClassLimitation
---@field Class integer
---@field ClassLimit integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EnhancedInputLocalPlayerSubsystem
---@class TG.Script_VallhundGame_OL_EnhancedInputLocalPlayerSubsystem
---@field HandleUserSettingsInitialized fun(self: TG.Script_VallhundGame_OL_EnhancedInputLocalPlayerSubsystem, Settings: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EnhancedInputUserSettings
---@class TG.Script_VallhundGame_OL_EnhancedInputUserSettings
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EnvironmentActor
---@class TG.Script_VallhundGame_OL_EnvironmentActor
---@field CustomizationType integer
---@field CyclePreset TG.Script_VallhundGame_OL_EnvironmentCyclePreset
---@field DirectionalLightComponent any
---@field DirectionalLightProperties TG.Script_VallhundGame_OL_DirectionalLightProperties
---@field ExponentialHeightFogComponent any
---@field ExponentialHeightFogProperties TG.Script_VallhundGame_OL_ExponentialHeightFogProperties
---@field SkyAtmosphereComponent any
---@field SkyAtmosphereProperties TG.Script_VallhundGame_OL_SkyAtmosphereProperties
---@field SkyLightComponent any
---@field SkyLightProperties TG.Script_VallhundGame_OL_SkyLightProperties
---@field SkySphereComponent TG.Script_VallhundGame_OL_SkySphereComponent
---@field SkySphereMaterialProperties TG.Script_VallhundGame_OL_SkySphereMaterialProperties
---@field TheatricalStagingProperties TG.Script_VallhundGame_OL_TheatricalStagingProperties
---@field TimeOfDay number
---@field TimeOfDayHourly number
---@field UpdateEnvironment fun(self: TG.Script_VallhundGame_OL_EnvironmentActor)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EnvironmentCycleEntry
---@class TG.Script_VallhundGame_OL_EnvironmentCycleEntry
---@field CenterTime number
---@field Duration number
---@field EndTime number
---@field EntryPreset TG.Script_VallhundGame_OL_EnvironmentPreset
---@field PeakEnd number
---@field PeakStart number
---@field StartTime number
---@field UseCustomPeakHours boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EnvironmentCyclePreset
---@class TG.Script_VallhundGame_OL_EnvironmentCyclePreset
---@field CycleEntries any
---@field DirectionalLightAltitude number
---@field DirectionalLightStartAngle number
---@field ExposurePreset TG.Script_VallhundGame_OL_EnvironmentExposurePreset
---@field RayTracingProperties TG.Script_VallhundGame_OL_RayTracingProperties
---@field SkySphereProperties TG.Script_VallhundGame_OL_SkySphereProperties
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EnvironmentExposurePreset
---@class TG.Script_VallhundGame_OL_EnvironmentExposurePreset
---@field ExposureEntries any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EnvironmentFunctionLibrary
---@class TG.Script_VallhundGame_OL_EnvironmentFunctionLibrary
---@field GetFogInscatteringColor fun(self: TG.Script_VallhundGame_OL_EnvironmentFunctionLibrary, FogComponent: any): any
---@field IsUsingStaticLighting fun(self: TG.Script_VallhundGame_OL_EnvironmentFunctionLibrary): boolean
---@field SetUseDynamicLighting fun(self: TG.Script_VallhundGame_OL_EnvironmentFunctionLibrary, WorldContextObject: any)
---@field SetUseStaticLighting fun(self: TG.Script_VallhundGame_OL_EnvironmentFunctionLibrary, WorldContextObject: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EnvironmentPreset
---@class TG.Script_VallhundGame_OL_EnvironmentPreset
---@field DirectionalLightProperties TG.Script_VallhundGame_OL_DirectionalLightProperties
---@field ExponentialHeightFogProperties TG.Script_VallhundGame_OL_ExponentialHeightFogProperties
---@field PostProcessSettings any
---@field SkyAtmosphereProperties TG.Script_VallhundGame_OL_SkyAtmosphereProperties
---@field SkyLightProperties TG.Script_VallhundGame_OL_SkyLightProperties
---@field SkySphereMaterialProperties TG.Script_VallhundGame_OL_SkySphereMaterialProperties
---@field TheatricalStagingProperties TG.Script_VallhundGame_OL_TheatricalStagingProperties
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EquipmentComponent
---@class TG.Script_VallhundGame_OL_EquipmentComponent: TG.Script_VallhundGame_OL_InventoryComponent
---@field EquipmentSlots any
---@field OnEquipmentChanged any
---@field OnEquipmentInitialized any
---@field GetAllEquipment fun(self: TG.Script_VallhundGame_OL_EquipmentComponent, OutEntries: any)
---@field GetEquipmentByIndex fun(self: TG.Script_VallhundGame_OL_EquipmentComponent, Index: integer, OutEntry: TG.Script_VallhundGame_OL_InventoryEntry): boolean
---@field GetEquipmentBySlotTag fun(self: TG.Script_VallhundGame_OL_EquipmentComponent, Tag: any, OutEntry: TG.Script_VallhundGame_OL_InventoryEntry): boolean
---@field GetEquipmentSlotBySlotTag fun(self: TG.Script_VallhundGame_OL_EquipmentComponent, Tag: any, OutSlot: TG.Script_VallhundGame_OL_EquipmentSlot): boolean
---@field GetEquipmentSlotIndicesByIndex fun(self: TG.Script_VallhundGame_OL_EquipmentComponent, Index: integer, OutIndices: any): boolean
---@field GetEquipmentSlotIndicesBySlotTag fun(self: TG.Script_VallhundGame_OL_EquipmentComponent, Tag: any, OutIndices: any): boolean
---@field GetIsEquipmentInitialized fun(self: TG.Script_VallhundGame_OL_EquipmentComponent): boolean
---@field MainSlotSize fun(self: TG.Script_VallhundGame_OL_EquipmentComponent): any
---@field OnEquipmentChangedEvent fun(self: TG.Script_VallhundGame_OL_EquipmentComponent): any
---@field OnInventoryIndicesChanges fun(self: TG.Script_VallhundGame_OL_EquipmentComponent, InventoryComponent: TG.Script_VallhundGame_OL_InventoryComponent, ChangedIndices: any)
---@field SmallHorizontalSlotSize fun(self: TG.Script_VallhundGame_OL_EquipmentComponent): any
---@field SmallSlotSize fun(self: TG.Script_VallhundGame_OL_EquipmentComponent): any
---@field SmallVerticalSlotSize fun(self: TG.Script_VallhundGame_OL_EquipmentComponent): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_EquipmentSlot
---@class TG.Script_VallhundGame_OL_EquipmentSlot
---@field Size any
---@field SlotTags any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExitSaveSubsystem
---@class TG.Script_VallhundGame_OL_ExitSaveSubsystem
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExplicitCharacterSpawn
---@class TG.Script_VallhundGame_OL_ExplicitCharacterSpawn
---@field ActorClass any
---@field CharacterData TG.Script_VallhundGame_CharacterPrimaryDataAsset
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExponentialHeightFogProperties
---@class TG.Script_VallhundGame_OL_ExponentialHeightFogProperties
---@field DirectionalInscatteringExponent number
---@field DirectionalInscatteringLuminance any
---@field DirectionalInscatteringStartDistance number
---@field EndDistance number
---@field FogCutoffDistance number
---@field FogDensity number
---@field FogHeightFalloff number
---@field FogInscatteringLuminance any
---@field FogMaxOpacity number
---@field FullyDirectionalInscatteringColorDistance number
---@field InscatteringColorCubemap any
---@field InscatteringColorCubemapAngle number
---@field InscatteringTextureTint any
---@field NonDirectionalInscatteringColorDistance number
---@field SkyAtmosphereAmbientContributionColorScale any
---@field StartDistance number
---@field VolumetricFogAlbedo any
---@field VolumetricFogDistance number
---@field VolumetricFogEmissive any
---@field VolumetricFogExtinctionScale number
---@field VolumetricFogNearFadeInDistance number
---@field VolumetricFogScatteringDistribution number
---@field VolumetricFogStartDistance number
---@field VolumetricFogStaticLightingScatteringIntensity number
---@field bEnableVolumetricFog boolean
---@field bOverrideLightColorsWithFogInscatteringColors boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExposurePresetEntry
---@class TG.Script_VallhundGame_OL_ExposurePresetEntry
---@field AutoExposureBias number
---@field AutoExposureHighPercent number
---@field AutoExposureLowPercent number
---@field AutoExposureMaxBrightness number
---@field AutoExposureMinBrightness number
---@field AutoExposureSpeedDown number
---@field AutoExposureSpeedUp number
---@field Duration number
---@field EndTime number
---@field HistogramLogMax number
---@field HistogramLogMin number
---@field StartTime number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExternalMoverComponent
---@class TG.Script_VallhundGame_OL_ExternalMoverComponent
---@field OnActorLeavesMover any
---@field ActorLeavesMover fun(self: TG.Script_VallhundGame_OL_ExternalMoverComponent, Actor: any)
---@field GetOnActorLeavesMover fun(self: TG.Script_VallhundGame_OL_ExternalMoverComponent): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExtractAssetEntries
---@class TG.Script_VallhundGame_OL_ExtractAssetEntries
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExtractBiomeEntries
---@class TG.Script_VallhundGame_OL_ExtractBiomeEntries
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExtractBiomeMetadataName
---@class TG.Script_VallhundGame_OL_ExtractBiomeMetadataName
---@field AttributeName string
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExtractChildEntries
---@class TG.Script_VallhundGame_OL_ExtractChildEntries
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExtractIsWaterBiome
---@class TG.Script_VallhundGame_OL_ExtractIsWaterBiome
---@field AttributeName string
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExtractStructArray
---@class TG.Script_VallhundGame_OL_ExtractStructArray
---@field ArrayPropertyName any
---@field AssetAttributeName any
---@field StructArrayPropertyName any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExtractStructArrayContext
---@class TG.Script_VallhundGame_OL_ExtractStructArrayContext
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ExtractWildcardEntries
---@class TG.Script_VallhundGame_OL_ExtractWildcardEntries
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FinalizeWorldLoad_Task
---@class TG.Script_VallhundGame_OL_FinalizeWorldLoad_Task: TG.Script_OLTasks_OL_Task
---@field TimeoutDuration number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FogOfWarSubsystem_SaveLoadHandler
---@class TG.Script_VallhundGame_OL_FogOfWarSubsystem_SaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FoliageInstancedStaticMeshComponentBase
---@class TG.Script_VallhundGame_OL_FoliageInstancedStaticMeshComponentBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FoliagePartitionActor
---@class TG.Script_VallhundGame_OL_FoliagePartitionActor
---@field PartitionActorRoot any
---@field ReplacedInstances TG.Script_VallhundGame_OL_ReplacedInstanceList
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FoliageReplacementLibrary
---@class TG.Script_VallhundGame_OL_FoliageReplacementLibrary
---@field GetStableTransformHash fun(self: TG.Script_VallhundGame_OL_FoliageReplacementLibrary, Transform: any): integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FoliageReplacementWorldSubsystem
---@class TG.Script_VallhundGame_OL_FoliageReplacementWorldSubsystem
---@field FoliagePartitionActors any
---@field RestoreRegistry TG.Script_VallhundGame_OL_FoliageRestoreRegistry
---@field RegisterRemovedInstance fun(self: TG.Script_VallhundGame_OL_FoliageReplacementWorldSubsystem, Component: TG.Script_VallhundGame_OL_InteractableFoliageStaticMeshComponent, InstanceIndex: integer, RestoreDelay: number)
---@field RegisterRestoredInstance fun(self: TG.Script_VallhundGame_OL_FoliageReplacementWorldSubsystem, Location: any)
---@field RemoveFoliageInBounds fun(self: TG.Script_VallhundGame_OL_FoliageReplacementWorldSubsystem, Bounds: any): boolean
---@field ResumeRestores fun(self: TG.Script_VallhundGame_OL_FoliageReplacementWorldSubsystem)
---@field ScheduleRestore fun(self: TG.Script_VallhundGame_OL_FoliageReplacementWorldSubsystem, Location: any, Delay: number)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FoliageReplacementWorldSubsystem_SaveLoadHandler
---@class TG.Script_VallhundGame_OL_FoliageReplacementWorldSubsystem_SaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FoliageRestoreEntry
---@class TG.Script_VallhundGame_OL_FoliageRestoreEntry
---@field ExpireTime number
---@field Location any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FoliageRestoreRegistry
---@class TG.Script_VallhundGame_OL_FoliageRestoreRegistry
---@field ExpirationQueue any
---@field HandleToExpirationTime any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FoliageStaticMeshActorSettings
---@class TG.Script_VallhundGame_OL_FoliageStaticMeshActorSettings
---@field EffectorPushMaxAngle number
---@field FrostLocalValue number
---@field FrostTileX number
---@field FrostTileY number
---@field Senescence number
---@field StemGroundTint any
---@field StemTint any
---@field StremGroundTintHeight number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FollowCamera
---@class TG.Script_VallhundGame_OL_FollowCamera
---@field CameraComponent any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_FoundGnomeInfo
---@class TG.Script_VallhundGame_OL_FoundGnomeInfo
---@field GnomeIdentity any
---@field Transform any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameDevPersonTableRow
---@class TG.Script_VallhundGame_OL_GameDevPersonTableRow
---@field Group any
---@field Name string
---@field Role any
---@field SubGroup any
---@field WithinGroupIndex integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameSaveLoadObject
---@class TG.Script_VallhundGame_OL_GameSaveLoadObject: TG.Script_OLSaveLoad_OL_LevelSaveLoadObject
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameSession
---@class TG.Script_VallhundGame_OL_GameSession
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameSettingListEntry_KBMInput
---@class TG.Script_VallhundGame_OL_GameSettingListEntry_KBMInput
---@field Button_PrimaryKey any
---@field Button_SecondaryKey any
---@field KeyAlreadyBoundWarningPanelClass any
---@field KeyboardInputSetting TG.Script_VallhundGame_OL_SettingKeyboardInput
---@field OriginalKeyToBind any
---@field PressAnyKeyPanelClass any
---@field SetPrimaryKeyText fun(self: TG.Script_VallhundGame_OL_GameSettingListEntry_KBMInput, InText: any)
---@field SetSecondaryKeyText fun(self: TG.Script_VallhundGame_OL_GameSettingListEntry_KBMInput, InText: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameSettingRegistry
---@class TG.Script_VallhundGame_OL_GameSettingRegistry
---@field AudioSettings any
---@field ControlSettings any
---@field GammaSettings any
---@field GeneralSettings any
---@field VideoSettings any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameSettingScreen
---@class TG.Script_VallhundGame_OL_GameSettingScreen
---@field ApplyInputActionData any
---@field CancelChangesInputActionData any
---@field ResetKeyBindingsInputAction any
---@field TopSettingsTabs TG.Script_VallhundGame_OL_TabListWidgetBase
---@field BP_ApplyChanges fun(self: TG.Script_VallhundGame_OL_GameSettingScreen)
---@field HandleSettingsTabSelected fun(self: TG.Script_VallhundGame_OL_GameSettingScreen, TabId: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameSettingSettings
---@class TG.Script_VallhundGame_OL_GameSettingSettings
---@field InputMappingsToRegister any
---@field KeyBindingOrderAsset any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameplayEffectLibrary
---@class TG.Script_VallhundGame_OL_GameplayEffectLibrary
---@field AddApplicationMustHaveTag fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, MustHaveTag: any)
---@field AddApplicationMustNotHaveTag fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, MustNotHaveTag: any)
---@field AddBlockAbilitiesWithTag fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, AbilitiesTagToBlock: any)
---@field AddGrantedTargetTags fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, AppendToAdded: any, AppendToRemoved: any)
---@field AddOngoingMustHaveTag fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, MustHaveTag: any)
---@field AddOngoingMustNotHaveTag fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, MustNotHaveTag: any)
---@field AddRemovalMustHaveTag fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, MustHaveTag: any)
---@field AddRemovalMustNotHaveTag fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, MustNotHaveTag: any)
---@field AddTagsThisEffectHas fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, AppendToAdded: any, AppendToRemoved: any)
---@field AdditionalEffectsGameplayEffectComponent fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, bOnApplicationCopyDataFromOriginalSpec: boolean, OnApplicationGameplayEffects: any, OnCompleteAlways: any, OnCompleteNormal: any, OnCompletePrematurely: any)
---@field AttributeBasedFloat fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Attribute: any, AttributeSource: integer, bSnapshot: boolean, SourceTagFilter: any, TargetTagFilter: any, Coefficient: number, PreMultiplyAdditiveValue: number, PostMultiplyAdditiveValue: number): any
---@field AttributeBasedFloat_Source fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Attribute: any, bSnapshot: boolean, Coefficient: number): any
---@field AttributeBasedFloat_Target fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Attribute: any, bSnapshot: boolean, Coefficient: number): any
---@field AttributeModifierInfo fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Attribute: any, Operation: integer, Modifier: any): any
---@field GameplayEffectCue fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, MagnitudeAttribute: any, MinLevel: number, MaxLevel: number, GameplayCueTags: any): any
---@field GrantedTagsCallbackComponent fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any)
---@field IsValidGameplayEffectHandle fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Handle: any): boolean
---@field ModifierMagnitudeAttributeBasedFloat fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Value: any): any
---@field ModifierMagnitudeCustomCalculationBasedFloat fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Value: any): any
---@field ModifierMagnitudeScalableFloat fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Value: any): any
---@field ModifierMagnitudeSetByCallerFloat fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Value: any): any
---@field ModifyMagnitudeCustomCalculation fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Attribute: any, ModifierOp: integer, InCalculationClass: any, Coefficient: number): any
---@field ScalableFloatValue fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Value: number): any
---@field SetByCallerFloat fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, Tag: any): any
---@field SetGrantedTargetTags fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, Added: any, Removed: any)
---@field SetTagsThisEffectHas fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, Added: any, Removed: any)
---@field TargetTagsRequirements fun(self: TG.Script_VallhundGame_OL_GameplayEffectLibrary, GameplayEffect: any, ApplicationTagReq_MustHave: any, ApplicationTagReq_MustNotHave: any, OngoingTagReq_MustHave: any, OngoingTagReq_MustNotHave: any, RemovalTagReq_MustHave: any, RemovalTagReq_MustNotHave: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameplayEffectUIData
---@class TG.Script_VallhundGame_OL_GameplayEffectUIData
---@field Description any
---@field DisplayName any
---@field Icon any
---@field UICategory any
---@field UIIntensityStyle any
---@field UILevelMaximum integer
---@field UILevelStyle any
---@field UITags any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameplayTagMixinLibrary
---@class TG.Script_VallhundGame_OL_GameplayTagMixinLibrary
---@field GetSimpleName fun(self: TG.Script_VallhundGame_OL_GameplayTagMixinLibrary, InTag: any): any
---@field GetSubTags fun(self: TG.Script_VallhundGame_OL_GameplayTagMixinLibrary, InTagCategory: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameplayTagStack
---@class TG.Script_VallhundGame_OL_GameplayTagStack
---@field StackCount integer
---@field Tag any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameplayTagValueContainer
---@class TG.Script_VallhundGame_OL_GameplayTagValueContainer
---@field Stacks any
---@field TagToCountMap any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameplayTags_LeafCache
---@class TG.Script_VallhundGame_OL_GameplayTags_LeafCache
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GameplayTags_LeafCacheLibrary
---@class TG.Script_VallhundGame_OL_GameplayTags_LeafCacheLibrary
---@field GetAllLeafTagsFrom fun(self: TG.Script_VallhundGame_OL_GameplayTags_LeafCacheLibrary, Cache: TG.Script_VallhundGame_OL_GameplayTags_LeafCache, Root: any, From: any, OutLeaves: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GauntletController_BenchmarkNightlyClient
---@class TG.Script_VallhundGame_OL_GauntletController_BenchmarkNightlyClient: TG.Script_VallhundGame_VallhundGauntletControllerBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GauntletController_BenchmarkNightlyHost
---@class TG.Script_VallhundGame_OL_GauntletController_BenchmarkNightlyHost: TG.Script_VallhundGame_VallhundGauntletControllerBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GauntletController_CollectPSO
---@class TG.Script_VallhundGame_OL_GauntletController_CollectPSO: TG.Script_VallhundGame_VallhundGauntletControllerBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GauntletController_GameFlowClient
---@class TG.Script_VallhundGame_OL_GauntletController_GameFlowClient: TG.Script_VallhundGame_VallhundGauntletControllerBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GauntletController_GameFlowHost
---@class TG.Script_VallhundGame_OL_GauntletController_GameFlowHost: TG.Script_VallhundGame_VallhundGauntletControllerBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GenerateMap_Task
---@class TG.Script_VallhundGame_OL_GenerateMap_Task: TG.Script_OLTasks_OL_Task
---@field OnWorldGenerationCompleted fun(self: TG.Script_VallhundGame_OL_GenerateMap_Task, GeneratedMap: TG.Script_OLWorldMap_OL_MapManager)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GeneratePCG_Task
---@class TG.Script_VallhundGame_OL_GeneratePCG_Task: TG.Script_OLTasks_OL_Task
---@field FinishedPCGComponents any
---@field ForceGarbageCollectionWhenDone boolean
---@field RegisteredPCGVolumes any
---@field VolumeActorTags any
---@field WaitForAllPCGTasks TG.Script_VallhundGame_OL_WaitForAllPCGTasks_Task
---@field bShouldRunInEditorPreview boolean
---@field OnPCGGenerationFinished fun(self: TG.Script_VallhundGame_OL_GeneratePCG_Task, PCGComponent: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GenerateVoxelWorld_Task
---@class TG.Script_VallhundGame_OL_GenerateVoxelWorld_Task: TG.Script_VallhundGame_OL_VoxelTask
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GeneratedWorldMapLayer
---@class TG.Script_VallhundGame_OL_GeneratedWorldMapLayer
---@field GeneratedTextures any
---@field MapTexture any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GeneratedWorldMapManager
---@class TG.Script_VallhundGame_OL_GeneratedWorldMapManager: TG.Script_OLWorldMap_OL_MapManager
---@field CompletedLayers any
---@field LayerClasses any
---@field LayerInstances any
---@field GetLayerTexture fun(self: TG.Script_VallhundGame_OL_GeneratedWorldMapManager, TextureName: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GetMicrobiomeChild
---@class TG.Script_VallhundGame_OL_GetMicrobiomeChild: TG.Script_VallhundGame_OL_GetMicrobiomeRowBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GetMicrobiomeEntry
---@class TG.Script_VallhundGame_OL_GetMicrobiomeEntry: TG.Script_VallhundGame_OL_GetMicrobiomeRowBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GetMicrobiomeRowBase
---@class TG.Script_VallhundGame_OL_GetMicrobiomeRowBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GetMicrobiomeWildcard
---@class TG.Script_VallhundGame_OL_GetMicrobiomeWildcard: TG.Script_VallhundGame_OL_GetMicrobiomeRowBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GetNameFromSoftObjectPath
---@class TG.Script_VallhundGame_OL_GetNameFromSoftObjectPath
---@field AttributeName string
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GetSnapshotAssets
---@class TG.Script_VallhundGame_OL_GetSnapshotAssets
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GnomeNavLinksProxy
---@class TG.Script_VallhundGame_OL_GnomeNavLinksProxy
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GodCheat
---@class TG.Script_VallhundGame_OL_GodCheat: TG.Script_OLDeveloperConsole_OL_ConsoleDefinitions
---@field ReadGod fun(self: TG.Script_VallhundGame_OL_GodCheat, Context: TG.Script_OLDeveloperConsole_OL_ConsoleStateContext)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GrantedAbilitySetFunctionLibrary
---@class TG.Script_VallhundGame_OL_GrantedAbilitySetFunctionLibrary
---@field TakeFromAbilitySystem fun(self: TG.Script_VallhundGame_OL_GrantedAbilitySetFunctionLibrary, GrantedHandles: TG.Script_VallhundGame_VallhundAbilitySet_GrantedHandles, ASC: TG.Script_VallhundGame_VallhundAbilitySystemComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GridTilePartPath
---@class TG.Script_VallhundGame_OL_GridTilePartPath
local declaration = {}
end

do
--- /Script/VallhundGame.OL_GridTilePathResult
---@class TG.Script_VallhundGame_OL_GridTilePathResult
---@field IsCompletePath boolean
---@field StartTile TG.Script_VallhundGame_VallhundTile
---@field TilePath TG.Script_VallhundGame_OL_GridTilePartPath
local declaration = {}
end

do
--- /Script/VallhundGame.OL_HairStyleCustomizationAsset
---@class TG.Script_VallhundGame_OL_HairStyleCustomizationAsset: TG.Script_VallhundGame_OL_SkeletalMeshCustomizationAsset
local declaration = {}
end

do
--- /Script/VallhundGame.OL_HitResult
---@class TG.Script_VallhundGame_OL_HitResult
local declaration = {}
end

do
--- /Script/VallhundGame.OL_IdentityLibraryReadiness
---@class TG.Script_VallhundGame_OL_IdentityLibraryReadiness
local declaration = {}
end

do
--- /Script/VallhundGame.OL_IdentityPlayerPresence
---@class TG.Script_VallhundGame_OL_IdentityPlayerPresence
---@field Identity TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field Location any
---@field Map any
---@field bActive boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_IdentitySavedLocation
---@class TG.Script_VallhundGame_OL_IdentitySavedLocation
---@field Value any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_IdentitySpawnOffer
---@class TG.Script_VallhundGame_OL_IdentitySpawnOffer
---@field BedReference TG.Script_OLPersistentReferences_OL_PersistentReference
---@field Description TG.Script_VallhundGame_OL_IdentitySpawnOfferDescription
---@field Identity TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field Provider any
---@field Selection TG.Script_VallhundGame_OL_IdentitySpawnOfferSelection
---@field GetBedSpawnPoint fun(self: TG.Script_VallhundGame_OL_IdentitySpawnOffer): TG.Script_OLPlayerStart_OL_SpawnPointComponent
---@field GetDescription fun(self: TG.Script_VallhundGame_OL_IdentitySpawnOffer): TG.Script_VallhundGame_OL_IdentitySpawnOfferDescription
---@field GetIdentity fun(self: TG.Script_VallhundGame_OL_IdentitySpawnOffer): TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field GetProvider fun(self: TG.Script_VallhundGame_OL_IdentitySpawnOffer): any
---@field GetSelection fun(self: TG.Script_VallhundGame_OL_IdentitySpawnOffer): TG.Script_VallhundGame_OL_IdentitySpawnOfferSelection
---@field IsBedOffer fun(self: TG.Script_VallhundGame_OL_IdentitySpawnOffer): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_IdentitySpawnOfferDescription
---@class TG.Script_VallhundGame_OL_IdentitySpawnOfferDescription
---@field ActivationRadius number
---@field Map any
---@field ReleaseRadius number
---@field SelectionWeight number
---@field SlotName any
---@field SpawnTransform any
---@field SwitchingBuffer number
---@field bEligible boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_IdentitySpawnOfferSelection
---@class TG.Script_VallhundGame_OL_IdentitySpawnOfferSelection
---@field NearestPlayerDistance any
---@field SelectionRevision integer
---@field bActivated boolean
---@field bSelected boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_IdentityWorldLocation
---@class TG.Script_VallhundGame_OL_IdentityWorldLocation
---@field Map any
---@field Transform any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Image
---@class TG.Script_VallhundGame_OL_Image
---@field OnStreamingCompleteEvent any
---@field OnStreamingStartedEvent any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ImpostorStreamingData
---@class TG.Script_VallhundGame_OL_ImpostorStreamingData: TG.Script_VallhundGame_OL_InstancedMeshStreamingData
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InitializeAchievements_Task
---@class TG.Script_VallhundGame_OL_InitializeAchievements_Task: TG.Script_OLTasks_OL_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InputMappingContextAndPriority
---@class TG.Script_VallhundGame_OL_InputMappingContextAndPriority
---@field InputMapping any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InputModifierAimInversion
---@class TG.Script_VallhundGame_OL_InputModifierAimInversion
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InputModifierSensitivity
---@class TG.Script_VallhundGame_OL_InputModifierSensitivity
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InstancedMeshStreamingData
---@class TG.Script_VallhundGame_OL_InstancedMeshStreamingData: TG.Script_OLSpatialStreaming_OL_StreamingActorData
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InstancedStructEventData
---@class TG.Script_VallhundGame_OL_InstancedStructEventData
---@field InstancedStruct any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InstancedStructEventDataLibrary
---@class TG.Script_VallhundGame_OL_InstancedStructEventDataLibrary
---@field CreateEventDataFromInstancedStruct fun(self: TG.Script_VallhundGame_OL_InstancedStructEventDataLibrary, InstancedStruct: any): any
---@field GetInstancedStructFromEventData fun(self: TG.Script_VallhundGame_OL_InstancedStructEventDataLibrary, EventData: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InteractableComponentTargetData
---@class TG.Script_VallhundGame_OL_InteractableComponentTargetData
---@field Location any
---@field StaticMesh any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InteractableFoliageStaticMeshComponent
---@class TG.Script_VallhundGame_OL_InteractableFoliageStaticMeshComponent: TG.Script_VallhundGame_OL_FoliageInstancedStaticMeshComponentBase
---@field GridQueryManager TG.Script_OLGridQuery_OL_GridQueryManager
---@field GetCustomDataValue fun(self: TG.Script_VallhundGame_OL_InteractableFoliageStaticMeshComponent, InstanceIndex: integer, CustomDataIndex: integer): number
---@field GetNumCustomDataFloats fun(self: TG.Script_VallhundGame_OL_InteractableFoliageStaticMeshComponent): integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InteractableTargetData
---@class TG.Script_VallhundGame_OL_InteractableTargetData
---@field InteractableActor any
---@field InteractableComponentTargetData TG.Script_VallhundGame_OL_InteractableComponentTargetData
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InteractionFunctionLibrary
---@class TG.Script_VallhundGame_OL_InteractionFunctionLibrary
---@field ConvertToActorArray fun(self: TG.Script_VallhundGame_OL_InteractionFunctionLibrary, WorldObjectContext: any, OutActors: any, InQueryItems: any)
---@field ConvertToInstancedComponentMapAndNormalize fun(self: TG.Script_VallhundGame_OL_InteractionFunctionLibrary, WorldObjectContext: any, OutMap: any, InGridQueryItems: any)
---@field NormalizeArray fun(self: TG.Script_VallhundGame_OL_InteractionFunctionLibrary, OutArray: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryComponent
---@class TG.Script_VallhundGame_OL_InventoryComponent
---@field DefaultItems any
---@field InventoryList TG.Script_VallhundGame_OL_InventoryList
---@field InventorySize any
---@field MaxStackSizeOverride integer
---@field OnIndicesModified any
---@field OnlyReplicateToOwner boolean
---@field SlotSizeOverride any
---@field bOverrideMaxStackSize boolean
---@field bOverrideSlotSize boolean
---@field AddEntryToIndex fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Index: integer, Entry: TG.Script_VallhundGame_OL_InventoryEntry): boolean
---@field AddItemDefinition fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemDefinition: any, StackCount: integer): boolean
---@field AddItemInstance fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemInstance: TG.Script_VallhundGame_OL_InventoryItemInstance, StackCountToAdd: integer): boolean
---@field AddItemsToInventory fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemsToAdd: any)
---@field AddToExistingStack fun(self: TG.Script_VallhundGame_OL_InventoryComponent, TopLeftIndex: integer, StackCount: integer): any
---@field CanAddItemDefinition fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemDefinition: any, StackCount: integer): boolean
---@field CanAddItemInstance fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Instance: TG.Script_VallhundGame_OL_InventoryItemInstance, StackCount: integer): boolean
---@field ClientTryAddInventoryShortcut fun(self: TG.Script_VallhundGame_OL_InventoryComponent)
---@field CreateItemInstance fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemDefinition: any, InstanceData: any): TG.Script_VallhundGame_OL_InventoryItemInstance
---@field FindItemsWithTag fun(self: TG.Script_VallhundGame_OL_InventoryComponent, InTagContainer: any): any
---@field FindStartIndex fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Item: any, ItemStackToAdd: integer): integer
---@field FindStartIndexForFreeSlot fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Item: any, ItemStackToAdd: integer): integer
---@field FindStartIndexForInstance fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Instance: TG.Script_VallhundGame_OL_InventoryItemInstance, StackCount: integer): integer
---@field FindStartIndexToMergeWith fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Item: any, ItemStackToAdd: integer): integer
---@field GetAllEntries fun(self: TG.Script_VallhundGame_OL_InventoryComponent): any
---@field GetAllItems fun(self: TG.Script_VallhundGame_OL_InventoryComponent): any
---@field GetAvailableCapacityForItemDefinition fun(self: TG.Script_VallhundGame_OL_InventoryComponent, InItemDefinitionType: any): integer
---@field GetAvailableCapacityInExistingStacks fun(self: TG.Script_VallhundGame_OL_InventoryComponent, InItemDefinitionType: any): integer
---@field GetCellCount fun(self: TG.Script_VallhundGame_OL_InventoryComponent): integer
---@field GetEntryByIndex fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Index: integer): TG.Script_VallhundGame_OL_InventoryEntry
---@field GetEntryMaxStackSize fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemEntry: TG.Script_VallhundGame_OL_InventoryEntry): integer
---@field GetEntrySlotSize fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemEntry: TG.Script_VallhundGame_OL_InventoryEntry): any
---@field GetIndex fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Index: integer): TG.Script_VallhundGame_OL_InventoryEntry
---@field GetItemCount fun(self: TG.Script_VallhundGame_OL_InventoryComponent): integer
---@field GetItemCountByDefinition fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemDefinition: any): integer
---@field GetItemCountById fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemId: any): integer
---@field GetItemCountByInstance fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Instance: TG.Script_VallhundGame_OL_InventoryItemInstance): integer
---@field GetItemCountByTags fun(self: TG.Script_VallhundGame_OL_InventoryComponent, InTags: any): integer
---@field GetItems fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemsToSlot: any)
---@field GetMaxStackSize fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemDefinition: any): integer
---@field GetNewStackCapacity fun(self: TG.Script_VallhundGame_OL_InventoryComponent, InItemDefinitionType: any): integer
---@field GetNumberOfOccupiedCells_SLOW fun(self: TG.Script_VallhundGame_OL_InventoryComponent): integer
---@field GetOccupiedCellsPercentage_SLOW fun(self: TG.Script_VallhundGame_OL_InventoryComponent): number
---@field GetSlotPositionIndexIfInBounds fun(self: TG.Script_VallhundGame_OL_InventoryComponent, SlotPosition: any): any
---@field GetSlotSize fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemDefinition: any): any
---@field GetTotalWeight fun(self: TG.Script_VallhundGame_OL_InventoryComponent): integer
---@field GetTotalWeightIfItemAdded fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Item: any, ItemStackToAdd: integer): integer
---@field HasFreeGridCell fun(self: TG.Script_VallhundGame_OL_InventoryComponent): boolean
---@field HasItem fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemDefinition: any, ItemCount: integer): boolean
---@field HasItemWithTag fun(self: TG.Script_VallhundGame_OL_InventoryComponent, InTagContainer: any): boolean
---@field HasItems fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemsToCheck: any): boolean
---@field HasPartialStackCapacity fun(self: TG.Script_VallhundGame_OL_InventoryComponent): boolean
---@field IsAreaEmpty fun(self: TG.Script_VallhundGame_OL_InventoryComponent, StartIndex: integer, Size: any): boolean
---@field IsEmpty fun(self: TG.Script_VallhundGame_OL_InventoryComponent): boolean
---@field IsFull fun(self: TG.Script_VallhundGame_OL_InventoryComponent): boolean
---@field IsOutOfBounds fun(self: TG.Script_VallhundGame_OL_InventoryComponent, StartIndex: integer, Size: any): boolean
---@field IsSlotPositionOutOfBounds fun(self: TG.Script_VallhundGame_OL_InventoryComponent, SlotPosition: any): boolean
---@field IsTypeEverAllowed fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemDefinition: any): boolean
---@field IsTypeEverAllowedAtInventoryIndex fun(self: TG.Script_VallhundGame_OL_InventoryComponent, StartIndex: integer, ItemDefinition: any): boolean
---@field RemoveAllItemsFromInventory fun(self: TG.Script_VallhundGame_OL_InventoryComponent)
---@field RemoveFromExistingStack fun(self: TG.Script_VallhundGame_OL_InventoryComponent, TopLeftIndex: integer, StackCountToRemove: integer): any
---@field RemoveItemByIndex fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Index: integer, StackCountToRemove: integer): boolean
---@field RemoveItemByInstance fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Instance: TG.Script_VallhundGame_OL_InventoryItemInstance, StackCountToRemove: integer): boolean
---@field RemoveItemDefinition fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemDefinition: any, ItemCountToRemove: integer)
---@field RemoveItemsFromInventory fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemsToRemove: any)
---@field Server_TransferAllItems fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Targets: any)
---@field Server_TransferExistingStacksOnly fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Target: TG.Script_VallhundGame_OL_InventoryComponent)
---@field Server_TransferItemByIndex fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Targets: any, SourceSlotIndex: integer)
---@field Server_TryTransferItemToInventory fun(self: TG.Script_VallhundGame_OL_InventoryComponent, FromInventory: TG.Script_VallhundGame_OL_InventoryComponent, ToInventory: TG.Script_VallhundGame_OL_InventoryComponent, ItemDefinition: any, Count: integer)
---@field SetInventorySize fun(self: TG.Script_VallhundGame_OL_InventoryComponent, Size: any)
---@field SortInventoryByItemSize fun(self: TG.Script_VallhundGame_OL_InventoryComponent, BiggestFirst: boolean)
---@field TryGetInBoundsItemSlotIndexes fun(self: TG.Script_VallhundGame_OL_InventoryComponent, ItemDefinition: any, Slots: any, TopLeftIndex: integer): boolean
---@field TryMoveItem fun(self: TG.Script_VallhundGame_OL_InventoryComponent, SourceIndex: integer, Target: TG.Script_VallhundGame_OL_InventoryComponent, TargetIndex: integer, Count: integer, bSwapIfOccupied: boolean): integer
---@field TrySetItemInstanceDataWithSplit fun(self: TG.Script_VallhundGame_OL_InventoryComponent, SourceIndex: integer, InstanceData: any): TG.Script_VallhundGame_OL_InventoryItemInstance
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryComponentSaveLoadHandler
---@class TG.Script_VallhundGame_OL_InventoryComponentSaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryEntry
---@class TG.Script_VallhundGame_OL_InventoryEntry
---@field Instance TG.Script_VallhundGame_OL_InventoryItemInstance
---@field SlotTags any
---@field StackCount integer
---@field TopLeftIndex integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryFragment_Stats
---@class TG.Script_VallhundGame_OL_InventoryFragment_Stats: TG.Script_VallhundGame_OL_InventoryItemFragment
---@field ItemStats any
---@field GetItemStatByTag fun(self: TG.Script_VallhundGame_OL_InventoryFragment_Stats, Tag: any): number
---@field HasItemStatCountWithTag fun(self: TG.Script_VallhundGame_OL_InventoryFragment_Stats, Tag: any, Count: number): boolean
---@field HasItemStatWithTag fun(self: TG.Script_VallhundGame_OL_InventoryFragment_Stats, Tag: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryFragment_StructureData
---@class TG.Script_VallhundGame_OL_InventoryFragment_StructureData: TG.Script_VallhundGame_OL_InventoryItemFragment
---@field StructureData TG.Script_VallhundGame_VallhundStructureData
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryFragment_WidgetAppearance
---@class TG.Script_VallhundGame_OL_InventoryFragment_WidgetAppearance: TG.Script_VallhundGame_OL_InventoryItemFragment
---@field AllowRotateToFitDiagonally boolean
---@field Icon any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryFragment_WorldSettings
---@class TG.Script_VallhundGame_OL_InventoryFragment_WorldSettings: TG.Script_VallhundGame_OL_InventoryItemFragment
---@field AdditionalPickupAbilities any
---@field AnimLayerClass any
---@field Mesh any
---@field OverrideMaterial any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryFunctionLibrary
---@class TG.Script_VallhundGame_OL_InventoryFunctionLibrary
---@field CalculateEntryTotalWeight fun(self: TG.Script_VallhundGame_OL_InventoryFunctionLibrary, InventoryEntry: TG.Script_VallhundGame_OL_InventoryEntry): integer
---@field CalculateItemCountTotalWeight fun(self: TG.Script_VallhundGame_OL_InventoryFunctionLibrary, ItemDef: any, Count: integer): integer
---@field GetItemDefinitionMaxStackSize fun(self: TG.Script_VallhundGame_OL_InventoryFunctionLibrary, ItemDefinition: any, StackSizeOverride: integer): integer
---@field GetItemDefinitionWeight fun(self: TG.Script_VallhundGame_OL_InventoryFunctionLibrary, ItemDef: any): integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryItemDefinition
---@class TG.Script_VallhundGame_OL_InventoryItemDefinition
---@field Description any
---@field DisplayName any
---@field Fragments any
---@field GameplayDescription any
---@field HowToAcquireDescription any
---@field ItemTags any
---@field bAvailableInDemo boolean
---@field bIsEnabled boolean
---@field FindFragmentByClass fun(self: TG.Script_VallhundGame_OL_InventoryItemDefinition, FragmentClass: any): TG.Script_VallhundGame_OL_InventoryItemFragment
---@field FindFragmentByClassMutable fun(self: TG.Script_VallhundGame_OL_InventoryItemDefinition, FragmentClass: any): TG.Script_VallhundGame_OL_InventoryItemFragment
---@field GetPrimaryAssetId fun(self: TG.Script_VallhundGame_OL_InventoryItemDefinition): any
---@field K2_GetPrimaryAssetId fun(self: TG.Script_VallhundGame_OL_InventoryItemDefinition): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryItemFragment
---@class TG.Script_VallhundGame_OL_InventoryItemFragment
---@field ReceiveInstanceCreated fun(self: TG.Script_VallhundGame_OL_InventoryItemFragment, Instance: TG.Script_VallhundGame_OL_InventoryItemInstance)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryItemInstance
---@class TG.Script_VallhundGame_OL_InventoryItemInstance
---@field InstanceData any
---@field ItemDefinition any
---@field ItemStats TG.Script_VallhundGame_OL_GameplayTagValueContainer
---@field OnInstanceDataChanged any
---@field OnStatsChanged any
---@field AddOnStatsChangedDelegate fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance, Delegate: any)
---@field AddStatTagStack fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance, Tag: any, StackCount: number)
---@field FindFragmentByClass fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance, FragmentClass: any): TG.Script_VallhundGame_OL_InventoryItemFragment
---@field FindFragmentByClassMutable fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance, FragmentClass: any): TG.Script_VallhundGame_OL_InventoryItemFragment
---@field GetClassDefaults fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance): TG.Script_VallhundGame_OL_InventoryItemDefinition
---@field GetInstanceData fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance, DataType: any): any
---@field GetItemDefinition fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance): any
---@field GetStatTagStackCount fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance, Tag: any): number
---@field GetStatsMap fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance): any
---@field HasAnyItemTag fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance, InTagContainer: any): boolean
---@field HasStatTag fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance, Tag: any): boolean
---@field IsDataCompatibleWithStacking fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance): boolean
---@field K2_AddOnTagStackChangedDelegate fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance, Delegate: any)
---@field OnRep_InstanceData fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance)
---@field OnRep_ItemStats fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance)
---@field RemoveStatTagStack fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance, Tag: any, StackCount: number)
---@field SetStats fun(self: TG.Script_VallhundGame_OL_InventoryItemInstance, InStats: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryItemTargetData
---@class TG.Script_VallhundGame_OL_InventoryItemTargetData
---@field TargetedInstance TG.Script_VallhundGame_OL_InventoryItemInstance
---@field TargetedInventory TG.Script_VallhundGame_OL_InventoryComponent
---@field TargetedStackCount integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_InventoryList
---@class TG.Script_VallhundGame_OL_InventoryList
---@field Entries any
---@field OwnerComponent TG.Script_VallhundGame_OL_InventoryComponent
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ItemCompositionEntry
---@class TG.Script_VallhundGame_OL_ItemCompositionEntry
---@field Count integer
---@field ItemDefinition any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ItemFragment_InventoryData
---@class TG.Script_VallhundGame_OL_ItemFragment_InventoryData: TG.Script_VallhundGame_OL_InventoryItemFragment
---@field ItemSize any
---@field ItemWeight integer
---@field MaxStackSize integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ItemInformation
---@class TG.Script_VallhundGame_OL_ItemInformation
---@field Count integer
---@field ItemDefinition any
---@field ItemInstance TG.Script_VallhundGame_OL_InventoryItemInstance
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ItemListPopulator
---@class TG.Script_VallhundGame_OL_ItemListPopulator
---@field IsItemInList fun(self: TG.Script_VallhundGame_OL_ItemListPopulator, ItemDefinition: any): boolean
---@field IsLootTableInList fun(self: TG.Script_VallhundGame_OL_ItemListPopulator, LootTable: TG.Script_VallhundGame_OL_LootTablePrimaryDataAsset): boolean
---@field OnPopulateItemList fun(self: TG.Script_VallhundGame_OL_ItemListPopulator, ItemList: any)
---@field PopulateItemList fun(self: TG.Script_VallhundGame_OL_ItemListPopulator, ItemList: any)
---@field ReceiveIsDataValid fun(self: TG.Script_VallhundGame_OL_ItemListPopulator, OutErrorMessage: string): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ItemTransferor
---@class TG.Script_VallhundGame_OL_ItemTransferor
---@field OnPendingMovesChanged any
---@field ClientMoveItemRefused fun(self: TG.Script_VallhundGame_OL_ItemTransferor, RequestID: integer)
---@field GetPendingCount fun(self: TG.Script_VallhundGame_OL_ItemTransferor, Source: TG.Script_VallhundGame_OL_InventoryComponent, SourceSlotIndex: integer): integer
---@field IsMovePending fun(self: TG.Script_VallhundGame_OL_ItemTransferor, Source: TG.Script_VallhundGame_OL_InventoryComponent, SourceSlotIndex: integer): boolean
---@field OnSourceModified fun(self: TG.Script_VallhundGame_OL_ItemTransferor, InventoryComponent: TG.Script_VallhundGame_OL_InventoryComponent, ModifiedIndices: any)
---@field RequestMove fun(self: TG.Script_VallhundGame_OL_ItemTransferor, Source: TG.Script_VallhundGame_OL_InventoryComponent, SourceSlotIndex: integer, Count: integer, Target: TG.Script_VallhundGame_OL_InventoryComponent, TargetSlotIndex: integer)
---@field ServerMoveItem fun(self: TG.Script_VallhundGame_OL_ItemTransferor, Source: TG.Script_VallhundGame_OL_InventoryComponent, SourceSlotIndex: integer, Count: integer, Target: TG.Script_VallhundGame_OL_InventoryComponent, TargetSlotIndex: integer, RequestID: integer)
---@field TransferItem fun(self: TG.Script_VallhundGame_OL_ItemTransferor, Source: TG.Script_VallhundGame_OL_InventoryComponent, Targets: any, SourceSlotIndex: integer)
---@field TransferItems fun(self: TG.Script_VallhundGame_OL_ItemTransferor, Source: TG.Script_VallhundGame_OL_InventoryComponent, Targets: any)
---@field TransferStacks fun(self: TG.Script_VallhundGame_OL_ItemTransferor, Source: TG.Script_VallhundGame_OL_InventoryComponent, Target: TG.Script_VallhundGame_OL_InventoryComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_KeyBindingCategoryOrder
---@class TG.Script_VallhundGame_OL_KeyBindingCategoryOrder
---@field DisplayCategory any
---@field MappingNames any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_KeyBindingOrderDataAsset
---@class TG.Script_VallhundGame_OL_KeyBindingOrderDataAsset: TG.Script_VallhundGame_OL_ConfigPrimaryDataAsset
---@field Categories any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LevelInstanceManager
---@class TG.Script_VallhundGame_OL_LevelInstanceManager
---@field DefaultSceneRoot any
---@field LevelInstance any
---@field LevelStreaming any
---@field StreamingComponent TG.Script_OLSpatialStreaming_OL_SpatialStreamingComponent
---@field OnStreamed fun(self: TG.Script_VallhundGame_OL_LevelInstanceManager)
---@field OnUnloaded fun(self: TG.Script_VallhundGame_OL_LevelInstanceManager)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LevelInstanceStreamingData
---@class TG.Script_VallhundGame_OL_LevelInstanceStreamingData: TG.Script_OLSpatialStreaming_OL_StreamingData
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ListEntryWidget
---@class TG.Script_VallhundGame_OL_ListEntryWidget
---@field K2_OnListItemObjectSet fun(self: TG.Script_VallhundGame_OL_ListEntryWidget, ListItemObject: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoadGameCheat
---@class TG.Script_VallhundGame_OL_LoadGameCheat: TG.Script_OLDeveloperConsole_OL_ConsoleCheat
---@field Run fun(self: TG.Script_VallhundGame_OL_LoadGameCheat, Context: TG.Script_OLDeveloperConsole_OL_ConsoleExecution, SlotName: string)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoadGame_Task
---@class TG.Script_VallhundGame_OL_LoadGame_Task: TG.Script_OLTasks_OL_Task
---@field AutoSaveFileName string
---@field AutoSaveInterval number
---@field MaxAutoSaves integer
---@field TimeOfDayInitializationTimeout number
---@field WorldInitializationTimeout number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoadingPawn
---@class TG.Script_VallhundGame_OL_LoadingPawn
---@field LocationGenSource TG.Script_OLLocations_OL_LocationGenSource
---@field PCGGenerationSource TG.Script_VallhundGame_OL_PCGGenSourceComponent
---@field SpatialStreamingSourceComponent TG.Script_OLSpatialStreaming_OL_SpatialStreamingSourceComponent
---@field VoxelCollisionInvokerComponent any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoadingScreenWidget
---@class TG.Script_VallhundGame_OL_LoadingScreenWidget
---@field LoadingReasonText any
---@field LoadingScreenManager any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LocalPlayerUIPocketWorldsSubsystem
---@class TG.Script_VallhundGame_OL_LocalPlayerUIPocketWorldsSubsystem
---@field SpawnedLevelsMap any
---@field GetPocketLevelInstance fun(self: TG.Script_VallhundGame_OL_LocalPlayerUIPocketWorldsSubsystem, PocketLevelGameplayTag: any): any
---@field GetStageManager fun(self: TG.Script_VallhundGame_OL_LocalPlayerUIPocketWorldsSubsystem, PocketLevelGameplayTag: any): TG.Script_VallhundGame_OL_PocketLevelStageManager
---@field SpawnPocketLevel fun(self: TG.Script_VallhundGame_OL_LocalPlayerUIPocketWorldsSubsystem, InPlayer: any, PocketLevel: TG.Script_VallhundGame_OL_PocketLevel, SpawnLocation: any): any
---@field StreamInLevel fun(self: TG.Script_VallhundGame_OL_LocalPlayerUIPocketWorldsSubsystem, LevelIdentifier: any)
---@field StreamOutLevel fun(self: TG.Script_VallhundGame_OL_LocalPlayerUIPocketWorldsSubsystem, LevelIdentifier: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LocalizationDataAsset
---@class TG.Script_VallhundGame_OL_LocalizationDataAsset
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LocalizationDeveloperSettings
---@class TG.Script_VallhundGame_OL_LocalizationDeveloperSettings
---@field LocalizationDataAssets any
---@field StringTableReferences any
---@field Get fun(self: TG.Script_VallhundGame_OL_LocalizationDeveloperSettings): TG.Script_VallhundGame_OL_LocalizationDeveloperSettings
---@field GetReferencedStringTable fun(self: TG.Script_VallhundGame_OL_LocalizationDeveloperSettings, TableName: any): any
---@field GetStringTableIdFromReferencedData fun(self: TG.Script_VallhundGame_OL_LocalizationDeveloperSettings, TableName: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LocalizationSubsystem
---@class TG.Script_VallhundGame_OL_LocalizationSubsystem
---@field LocalizationDataAssets any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LocationSubsystem_SaveLoadHandler
---@class TG.Script_VallhundGame_OL_LocationSubsystem_SaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Location_ActorBudgetProvider
---@class TG.Script_VallhundGame_OL_Location_ActorBudgetProvider: TG.Script_OLDynamicSpawning_OL_ActorBudgetProvider
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Location_BudgetSourcePayload
---@class TG.Script_VallhundGame_OL_Location_BudgetSourcePayload
---@field Location any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Location_SpawnPointResolver
---@class TG.Script_VallhundGame_OL_Location_SpawnPointResolver: TG.Script_OLDynamicSpawning_OL_SpawnPointResolver
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LocationsSaveSubsystem
---@class TG.Script_VallhundGame_OL_LocationsSaveSubsystem
---@field LocationSaveObjects any
---@field LocationsWorldSubsystem TG.Script_OLLocations_OL_LocationsWorldSubsystem
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LootTablePrimaryDataAsset
---@class TG.Script_VallhundGame_OL_LootTablePrimaryDataAsset: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field ItemListPopulators any
---@field GenerateItemList fun(self: TG.Script_VallhundGame_OL_LootTablePrimaryDataAsset): any
---@field GiveTableToInventories fun(self: TG.Script_VallhundGame_OL_LootTablePrimaryDataAsset, InventoryComponents: any): any
---@field GiveTableToInventory fun(self: TG.Script_VallhundGame_OL_LootTablePrimaryDataAsset, InventoryComponent: TG.Script_VallhundGame_OL_InventoryComponent)
---@field IsItemInAnyPopulator fun(self: TG.Script_VallhundGame_OL_LootTablePrimaryDataAsset, ItemDefinition: any): boolean
---@field IsLootTableInAnyPopulator fun(self: TG.Script_VallhundGame_OL_LootTablePrimaryDataAsset, LootTable: TG.Script_VallhundGame_OL_LootTablePrimaryDataAsset): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreAdditionalInfoSlotWidget
---@class TG.Script_VallhundGame_OL_LoreAdditionalInfoSlotWidget
---@field SeparatorImage any
---@field ApplyInfo fun(self: TG.Script_VallhundGame_OL_LoreAdditionalInfoSlotWidget, AdditionalInfo: TG.Script_VallhundGame_OL_LoreAdditionalSlotData, bUnlocked: boolean)
---@field ShowSeparator fun(self: TG.Script_VallhundGame_OL_LoreAdditionalInfoSlotWidget)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreAdditionalSlotData
---@class TG.Script_VallhundGame_OL_LoreAdditionalSlotData
---@field AdditionalSlotTag any
---@field Trigger TG.Script_OLCallbackSystem_OL_CallbackObjectTriggerBase
---@field GetSlotTag fun(self: TG.Script_VallhundGame_OL_LoreAdditionalSlotData): any
---@field GetTrigger fun(self: TG.Script_VallhundGame_OL_LoreAdditionalSlotData): TG.Script_OLCallbackSystem_OL_CallbackObjectTriggerBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreAdditionalSlotDataAngelscriptBase
---@class TG.Script_VallhundGame_OL_LoreAdditionalSlotDataAngelscriptBase: TG.Script_VallhundGame_OL_LoreAdditionalSlotData
---@field K2_GetVisualizationWidgetType fun(self: TG.Script_VallhundGame_OL_LoreAdditionalSlotDataAngelscriptBase): any
---@field K2_IsDataValid fun(self: TG.Script_VallhundGame_OL_LoreAdditionalSlotDataAngelscriptBase, OutError: string): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreAdditionalSlotKey
---@class TG.Script_VallhundGame_OL_LoreAdditionalSlotKey
---@field AdditionalInfoSlot TG.Script_VallhundGame_OL_LoreAdditionalSlotData
---@field AdditionalInfoSlotTag any
---@field LoreDataAsset TG.Script_VallhundGame_OL_LoreDataAsset
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreCompendiumCategoryInfo
---@class TG.Script_VallhundGame_OL_LoreCompendiumCategoryInfo
---@field CategoryAssetType any
---@field SubCategories any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreCompendiumPluginSettings
---@class TG.Script_VallhundGame_OL_LoreCompendiumPluginSettings
---@field LoreAssetTypes any
---@field GetDefaultSettings fun(self: TG.Script_VallhundGame_OL_LoreCompendiumPluginSettings): TG.Script_VallhundGame_OL_LoreCompendiumPluginSettings
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreCompendiumSubCategoryInfo
---@class TG.Script_VallhundGame_OL_LoreCompendiumSubCategoryInfo
---@field SubCategoryName any
---@field SubCategoryTag any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreCompendiumWidgetNavigator
---@class TG.Script_VallhundGame_OL_LoreCompendiumWidgetNavigator
---@field TryNavigate fun(self: TG.Script_VallhundGame_OL_LoreCompendiumWidgetNavigator, DataAsset: TG.Script_VallhundGame_OL_LoreDataAsset, TargetActor: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreComponent
---@class TG.Script_VallhundGame_OL_LoreComponent
---@field FirstTimeUnlockedLoreAssets any
---@field LoadedLorePrimaryAssets any
---@field LorePrimaryAssetTypes any
---@field OnFirstTimeUnlockedEntriesChanged any
---@field OnLoreEntryChildSlotUnlocked any
---@field OnLoreEntryUnlocked any
---@field OnUnlockedAdditionalSlotsChanged any
---@field OnUnlockedLoreEntriesChanged any
---@field SaveObject TG.Script_VallhundGame_OL_LoreComponentSaveObject
---@field UnlockedAdditionalSlots any
---@field UnlockedLoreAssets any
---@field bInitialized boolean
---@field bRegisterCallbacksPostLoad boolean
---@field AreLoreAssetsLoaded fun(self: TG.Script_VallhundGame_OL_LoreComponent): boolean
---@field GetAdditionalInfoAssetWidget fun(self: TG.Script_VallhundGame_OL_LoreComponent, AdditionalSlot: TG.Script_VallhundGame_OL_LoreAdditionalSlotData): TG.Script_VallhundGame_OL_LoreAdditionalInfoSlotWidget
---@field GetAllLoreEntries fun(self: TG.Script_VallhundGame_OL_LoreComponent, Type: any): any
---@field GetAllUnlockedAdditionalSlots fun(self: TG.Script_VallhundGame_OL_LoreComponent): any
---@field GetAllUnlockedLoreDataAssets fun(self: TG.Script_VallhundGame_OL_LoreComponent): any
---@field GetAllUnlockedLoreEntries fun(self: TG.Script_VallhundGame_OL_LoreComponent): any
---@field GetFirstTimeUnlockedCount fun(self: TG.Script_VallhundGame_OL_LoreComponent): integer
---@field GetLockedLoreEntries fun(self: TG.Script_VallhundGame_OL_LoreComponent, Type: any): any
---@field GetLoreComponent fun(self: TG.Script_VallhundGame_OL_LoreComponent, Context: any): TG.Script_VallhundGame_OL_LoreComponent
---@field GetLoreDataAssetWidget fun(self: TG.Script_VallhundGame_OL_LoreComponent, LoreAsset: TG.Script_VallhundGame_OL_LoreDataAsset): TG.Script_VallhundGame_OL_LoreDataAssetWidget
---@field GetUnlockedLoreEntries fun(self: TG.Script_VallhundGame_OL_LoreComponent, Type: any): any
---@field HasCategoryAnyFirstTimeDiscoveries fun(self: TG.Script_VallhundGame_OL_LoreComponent, CategoryType: any): boolean
---@field HasCategoryAnyLoreAssets fun(self: TG.Script_VallhundGame_OL_LoreComponent, CategoryType: any): boolean
---@field HasCategoryAnyUnlockedLoreAssets fun(self: TG.Script_VallhundGame_OL_LoreComponent, CategoryType: any): boolean
---@field HasSubCategoryAnyFirstTimeDiscoveries fun(self: TG.Script_VallhundGame_OL_LoreComponent, CategoryType: any, SubCategoryTag: any): boolean
---@field HasSubCategoryAnyLoreAssets fun(self: TG.Script_VallhundGame_OL_LoreComponent, CategoryType: any, SubCategoryTag: any): boolean
---@field HasSubCategoryAnyUnlockedLoreAssets fun(self: TG.Script_VallhundGame_OL_LoreComponent, CategoryType: any, SubCategoryTag: any): boolean
---@field IsAdditionalSlotUnlocked fun(self: TG.Script_VallhundGame_OL_LoreComponent, AdditionalSlot: TG.Script_VallhundGame_OL_LoreAdditionalSlotData): boolean
---@field IsAdditionalSlotUnlockedByTag fun(self: TG.Script_VallhundGame_OL_LoreComponent, AdditionalSlot: any): boolean
---@field IsLoreEntryUnlocked fun(self: TG.Script_VallhundGame_OL_LoreComponent, LoreAsset: TG.Script_VallhundGame_OL_LoreDataAsset): boolean
---@field MC_OnAdditionalSlotUnlocked fun(self: TG.Script_VallhundGame_OL_LoreComponent, LoreAsset: TG.Script_VallhundGame_OL_LoreDataAsset)
---@field MC_OnLoreAssetUnlocked fun(self: TG.Script_VallhundGame_OL_LoreComponent, LoreAsset: TG.Script_VallhundGame_OL_LoreDataAsset)
---@field OnRep_UnlockedAdditionalSlots fun(self: TG.Script_VallhundGame_OL_LoreComponent)
---@field OnRep_UnlockedLoreAssets fun(self: TG.Script_VallhundGame_OL_LoreComponent, PreviousUnlockedLoreAssetIds: any)
---@field PrimaryAssetTypeLoaded fun(self: TG.Script_VallhundGame_OL_LoreComponent, AssetType: any)
---@field RemoveFirstTimeUnlockedState fun(self: TG.Script_VallhundGame_OL_LoreComponent, LoreEntryId: any)
---@field WasLoreEntryFirstTimeUnlocked fun(self: TG.Script_VallhundGame_OL_LoreComponent, LoreEntryId: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreComponentSaveHandler
---@class TG.Script_VallhundGame_OL_LoreComponentSaveHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreComponentSaveObject
---@class TG.Script_VallhundGame_OL_LoreComponentSaveObject
---@field UnlockedAdditionalSlots any
---@field UnlockedLoreAssets any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreDataAsset
---@class TG.Script_VallhundGame_OL_LoreDataAsset
---@field AdditionalSlots any
---@field DescriptionImage any
---@field Name any
---@field SubCategory any
---@field SwedishName any
---@field Trigger TG.Script_OLCallbackSystem_OL_CallbackObjectTriggerBase
---@field UnlockedAssetImage any
---@field bHiddenFromFieldGuide boolean
---@field bUnlockedByDefault boolean
---@field GetAdditionalInfoSlots fun(self: TG.Script_VallhundGame_OL_LoreDataAsset): any
---@field GetDescriptionImage fun(self: TG.Script_VallhundGame_OL_LoreDataAsset): any
---@field GetLoreAssetName fun(self: TG.Script_VallhundGame_OL_LoreDataAsset): any
---@field GetPrimaryAssetId fun(self: TG.Script_VallhundGame_OL_LoreDataAsset): any
---@field GetSubCategory fun(self: TG.Script_VallhundGame_OL_LoreDataAsset): any
---@field GetSwedishLoreAssetName fun(self: TG.Script_VallhundGame_OL_LoreDataAsset): any
---@field GetTrigger fun(self: TG.Script_VallhundGame_OL_LoreDataAsset): TG.Script_OLCallbackSystem_OL_CallbackObjectTriggerBase
---@field GetUnlockedAssetImage fun(self: TG.Script_VallhundGame_OL_LoreDataAsset): any
---@field IsHiddenFromFieldGuide fun(self: TG.Script_VallhundGame_OL_LoreDataAsset): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreDataAssetAngelscriptBase
---@class TG.Script_VallhundGame_OL_LoreDataAssetAngelscriptBase: TG.Script_VallhundGame_OL_LoreDataAsset
---@field K2_CompareTo fun(self: TG.Script_VallhundGame_OL_LoreDataAssetAngelscriptBase, Other: TG.Script_VallhundGame_OL_LoreDataAsset, OptionalCompareType: any): boolean
---@field K2_GetPrimaryAssetType fun(self: TG.Script_VallhundGame_OL_LoreDataAssetAngelscriptBase): any
---@field K2_GetVisualizationWidgetType fun(self: TG.Script_VallhundGame_OL_LoreDataAssetAngelscriptBase): any
---@field K2_IsDataValid fun(self: TG.Script_VallhundGame_OL_LoreDataAssetAngelscriptBase, OutError: string): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreDataAssetWidget
---@class TG.Script_VallhundGame_OL_LoreDataAssetWidget
---@field DescriptionContent any
---@field DescriptionImage any
---@field NameContent any
---@field ApplyDataAsset fun(self: TG.Script_VallhundGame_OL_LoreDataAssetWidget, DataAsset: TG.Script_VallhundGame_OL_LoreDataAsset)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LoreDebugTrigger
---@class TG.Script_VallhundGame_OL_LoreDebugTrigger: TG.Script_OLCallbackSystem_OL_CallbackObjectTriggerBase
---@field DebugMessageStringToExpect string
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LostGnomesSearchRequest
---@class TG.Script_VallhundGame_OL_LostGnomesSearchRequest
---@field GnomeIdentity any
---@field HintRadius number
---@field LocationData TG.Script_OLLocations_OL_LocationPrimaryDataAsset
---@field QuestTag any
---@field SearchRadius number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LostGnomesWorldSubsystem
---@class TG.Script_VallhundGame_OL_LostGnomesWorldSubsystem
---@field ActiveSearchRequests any
---@field Get fun(self: TG.Script_VallhundGame_OL_LostGnomesWorldSubsystem, WorldContextObject: any): TG.Script_VallhundGame_OL_LostGnomesWorldSubsystem
---@field OnQuestCompleted fun(self: TG.Script_VallhundGame_OL_LostGnomesWorldSubsystem, QuestTag: any, EffectingPlayer: any)
---@field OnQuestReplicationActorBecameAvailable fun(self: TG.Script_VallhundGame_OL_LostGnomesWorldSubsystem, ReplicationActor: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor)
---@field RequestLostGnomesSearchArea fun(self: TG.Script_VallhundGame_OL_LostGnomesWorldSubsystem, Request: TG.Script_VallhundGame_OL_LostGnomesSearchRequest)
---@field ResolveOnLoad fun(self: TG.Script_VallhundGame_OL_LostGnomesWorldSubsystem)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_LostGnomesWorldSubsystem_SaveLoadHandler
---@class TG.Script_VallhundGame_OL_LostGnomesWorldSubsystem_SaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ManagedSpawnPointComponent
---@class TG.Script_VallhundGame_OL_ManagedSpawnPointComponent
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MapManager_SaveLoadHandler
---@class TG.Script_VallhundGame_OL_MapManager_SaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MappingContextAndPriority
---@class TG.Script_VallhundGame_OL_MappingContextAndPriority
---@field InputMapping any
---@field Priority integer
---@field bRegisterWithSettings boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_AddToUILegend
---@class TG.Script_VallhundGame_OL_MarkerFeature_AddToUILegend: TG.Script_OLWorldMap_OL_MarkerFeature_VisibilityBase
---@field LegendCategory any
---@field SetIsToggledInLegend fun(self: TG.Script_VallhundGame_OL_MarkerFeature_AddToUILegend, bInIsToggledInLegend: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_Area
---@class TG.Script_VallhundGame_OL_MarkerFeature_Area: TG.Script_OLWorldMap_OL_MarkerFeature
---@field AreaTexture any
---@field RadiusWidget any
---@field TextureScaleFactor number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_Area_Payload
---@class TG.Script_VallhundGame_OL_MarkerFeature_Area_Payload
---@field Radius number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_HideInFogOfWar
---@class TG.Script_VallhundGame_OL_MarkerFeature_HideInFogOfWar: TG.Script_OLWorldMap_OL_MarkerFeature_VisibilityBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_Icon
---@class TG.Script_VallhundGame_OL_MarkerFeature_Icon: TG.Script_OLWorldMap_OL_MarkerFeature
---@field IconImage any
---@field IconSize any
---@field LocalHoveredIcon any
---@field LocalIcon any
---@field RemoteHoveredIcon any
---@field RemoteIcon any
---@field GetHoverIcon fun(self: TG.Script_VallhundGame_OL_MarkerFeature_Icon, bFetchForLocalPlayer: boolean): any
---@field GetIcon fun(self: TG.Script_VallhundGame_OL_MarkerFeature_Icon, bFetchForLocalPlayer: boolean): any
---@field SetIsHighlighted fun(self: TG.Script_VallhundGame_OL_MarkerFeature_Icon, Marker: TG.Script_OLWorldMap_OL_MapMarker, bInIsHighlighted: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_Icon_Payload
---@class TG.Script_VallhundGame_OL_MarkerFeature_Icon_Payload
---@field OwningPlayerController any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_QuestTrackerVisibility
---@class TG.Script_VallhundGame_OL_MarkerFeature_QuestTrackerVisibility: TG.Script_OLWorldMap_OL_MarkerFeature_VisibilityBase
---@field HasDefaults boolean
---@field QuestToTrack TG.Script_VallhundGame_OL_MarkerFeature_QuestTrackerVisibility_Payload
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_QuestTrackerVisibility_Payload
---@class TG.Script_VallhundGame_OL_MarkerFeature_QuestTrackerVisibility_Payload
---@field QuestType any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_TrackIdentity
---@class TG.Script_VallhundGame_OL_MarkerFeature_TrackIdentity: TG.Script_OLWorldMap_OL_MarkerFeature
---@field MinimumMoveDistance number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_TrackIdentity_Payload
---@class TG.Script_VallhundGame_OL_MarkerFeature_TrackIdentity_Payload
---@field Identity TG.Script_VallhundGame_OL_VaesenIdentityDescription
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_TrackMovement
---@class TG.Script_VallhundGame_OL_MarkerFeature_TrackMovement: TG.Script_OLWorldMap_OL_MarkerFeature
---@field OnlyTrackLocalActorRotation boolean
---@field RotationYawOffset number
---@field TrackRotation boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MarkerFeature_TrackMovement_Payload
---@class TG.Script_VallhundGame_OL_MarkerFeature_TrackMovement_Payload
---@field ActorToTrack any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MathFunctionLibrary
---@class TG.Script_VallhundGame_OL_MathFunctionLibrary
---@field BuildCameraBasis fun(self: TG.Script_VallhundGame_OL_MathFunctionLibrary, CameraRotation: any, OutForward: any, OutRight: any, OutUp: any)
---@field GetScaledAxis fun(self: TG.Script_VallhundGame_OL_MathFunctionLibrary, InRotator: any, InAxis: integer): any
---@field MaxFloat fun(self: TG.Script_VallhundGame_OL_MathFunctionLibrary): number
---@field MaxInt fun(self: TG.Script_VallhundGame_OL_MathFunctionLibrary): integer
---@field Min3 fun(self: TG.Script_VallhundGame_OL_MathFunctionLibrary, A: number, B: number, C: number): number
---@field MinFloat fun(self: TG.Script_VallhundGame_OL_MathFunctionLibrary): number
---@field MinInt fun(self: TG.Script_VallhundGame_OL_MathFunctionLibrary): integer
---@field RoundUpToPowerOfTwo fun(self: TG.Script_VallhundGame_OL_MathFunctionLibrary, Arg: integer): integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MenuAnchor
---@class TG.Script_VallhundGame_OL_MenuAnchor
---@field BindToUserMenuContentEventCallback fun(self: TG.Script_VallhundGame_OL_MenuAnchor)
---@field GetUserMenuContentWidget fun(self: TG.Script_VallhundGame_OL_MenuAnchor): any
---@field OnGetUserMenuContentEvent_Response fun(self: TG.Script_VallhundGame_OL_MenuAnchor): any
---@field UnbindFromUserMenuContentEventCallback fun(self: TG.Script_VallhundGame_OL_MenuAnchor)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MeshSocketTrackerComponent
---@class TG.Script_VallhundGame_OL_MeshSocketTrackerComponent
---@field MeshSocketStates TG.Script_VallhundGame_MeshSocketStateArray
---@field OnInitialStatesReplicated any
---@field OnMeshSocketStateChanged any
---@field TrackedSockets any
---@field AddMeshSocketState fun(self: TG.Script_VallhundGame_OL_MeshSocketTrackerComponent, SocketName: any, NewState: TG.Script_VallhundGame_MeshSocketState)
---@field ApplyAllMeshSocketStates fun(self: TG.Script_VallhundGame_OL_MeshSocketTrackerComponent)
---@field FindSocketComponentByName fun(self: TG.Script_VallhundGame_OL_MeshSocketTrackerComponent, SocketName: any): TG.Script_VallhundGame_OL_StaticMeshSocketComponent
---@field GetMeshSocketStates fun(self: TG.Script_VallhundGame_OL_MeshSocketTrackerComponent): any
---@field GetTrackedSocketsCopy fun(self: TG.Script_VallhundGame_OL_MeshSocketTrackerComponent): any
---@field RegisterSocket fun(self: TG.Script_VallhundGame_OL_MeshSocketTrackerComponent, Socket: TG.Script_VallhundGame_OL_StaticMeshSocketComponent)
---@field RegisterSocketsUnder fun(self: TG.Script_VallhundGame_OL_MeshSocketTrackerComponent, Root: any)
---@field ResetMeshSocketState fun(self: TG.Script_VallhundGame_OL_MeshSocketTrackerComponent, SocketName: any, DefaultMesh: any)
---@field UnregisterSocket fun(self: TG.Script_VallhundGame_OL_MeshSocketTrackerComponent, Socket: TG.Script_VallhundGame_OL_StaticMeshSocketComponent)
---@field UpdateMeshSocketState fun(self: TG.Script_VallhundGame_OL_MeshSocketTrackerComponent, SocketName: any, NewState: TG.Script_VallhundGame_MeshSocketState)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MeshSocketTrackerSaveLoadHandler
---@class TG.Script_VallhundGame_OL_MeshSocketTrackerSaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MicroBiomeCollection
---@class TG.Script_VallhundGame_OL_MicroBiomeCollection: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field MicroBiomes any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MicrobiomeActorPopulationSettings
---@class TG.Script_VallhundGame_OL_MicrobiomeActorPopulationSettings: TG.Script_OLDynamicSpawning_OL_ActorPopulationSettings
---@field Populators any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MicrobiomeMetadataValueFilter
---@class TG.Script_VallhundGame_OL_MicrobiomeMetadataValueFilter
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MicrobiomePopulatorEntry
---@class TG.Script_VallhundGame_OL_MicrobiomePopulatorEntry: TG.Script_OLDynamicSpawning_OL_PopulatorArchetypeEntry
---@field ActorsPerKilometerSquared number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Microbiomes_WorldMapLayer
---@class TG.Script_VallhundGame_OL_Microbiomes_WorldMapLayer: TG.Script_VallhundGame_OL_GeneratedWorldMapLayer
---@field LeakDistance number
---@field NoiseAmount number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MinDistanceFromStart_SpawnCondition
---@class TG.Script_VallhundGame_OL_MinDistanceFromStart_SpawnCondition: TG.Script_OLDynamicSpawning_OL_SpawnCondition
---@field MinimumDistanceFromStart number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ModMagnitudeCalculationLibrary
---@class TG.Script_VallhundGame_OL_ModMagnitudeCalculationLibrary
---@field CaptureGameplayAttribute fun(self: TG.Script_VallhundGame_OL_ModMagnitudeCalculationLibrary, GameplayAttribute: any, InSource: integer, bIsSnapshot: boolean): any
---@field GetCaptureDefinitionGameplayAttribute fun(self: TG.Script_VallhundGame_OL_ModMagnitudeCalculationLibrary, CaptureDefinition: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MorphTarget
---@class TG.Script_VallhundGame_OL_MorphTarget
---@field MorphTargetName any
---@field MorphTargetValue number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MutatorSubsystem
---@class TG.Script_VallhundGame_OL_MutatorSubsystem
---@field Mutators TG.Script_VallhundGame_OL_Mutators
---@field GetMutators fun(self: TG.Script_VallhundGame_OL_MutatorSubsystem): TG.Script_VallhundGame_OL_Mutators
local declaration = {}
end

do
--- /Script/VallhundGame.OL_MutatorSyncActor
---@class TG.Script_VallhundGame_OL_MutatorSyncActor
---@field Mutators TG.Script_VallhundGame_OL_Mutators
---@field OnRep_Mutators fun(self: TG.Script_VallhundGame_OL_MutatorSyncActor, PreviousMutators: TG.Script_VallhundGame_OL_Mutators)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_Mutators
---@class TG.Script_VallhundGame_OL_Mutators
---@field Seed integer
---@field SkipTutorial boolean
---@field SpawnCharactersModifier integer
---@field UsePOICameras boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_NavModifierComponent
---@class TG.Script_VallhundGame_OL_NavModifierComponent
---@field SourceComponent any
---@field SetSourceComponent fun(self: TG.Script_VallhundGame_OL_NavModifierComponent, Source: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_NavigationFunctionLibrary
---@class TG.Script_VallhundGame_OL_NavigationFunctionLibrary
---@field GetRandomReachablePointInRadius fun(self: TG.Script_VallhundGame_OL_NavigationFunctionLibrary, InController: any, Origin: any, RandomLocation: any, Radius: number, FilterClass: any, QueryExtent: any): boolean
---@field IsNavigationReady fun(self: TG.Script_VallhundGame_OL_NavigationFunctionLibrary, InController: any): boolean
---@field ProjectPointToNavigation fun(self: TG.Script_VallhundGame_OL_NavigationFunctionLibrary, InController: any, Point: any, ProjectedLocation: any, FilterClass: any, QueryExtent: any): boolean
---@field TestPathToLocationSynchronously fun(self: TG.Script_VallhundGame_OL_NavigationFunctionLibrary, WorldContextObject: any, PathStart: any, PathEnd: any, PathfindingContext: any, FilterClass: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_NavigationQueryFilter_NoLinks
---@class TG.Script_VallhundGame_OL_NavigationQueryFilter_NoLinks
local declaration = {}
end

do
--- /Script/VallhundGame.OL_OnlyBestModifierAttributeSet
---@class TG.Script_VallhundGame_OL_OnlyBestModifierAttributeSet: TG.Script_VallhundGame_VallhundAttributeSet
local declaration = {}
end

do
--- /Script/VallhundGame.OL_OverlapResult
---@class TG.Script_VallhundGame_OL_OverlapResult
---@field Overlaps any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGAdjustRiverPoints
---@class TG.Script_VallhundGame_OL_PCGAdjustRiverPoints
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGApplyBiomeMaterialOverrides
---@class TG.Script_VallhundGame_OL_PCGApplyBiomeMaterialOverrides
---@field BiomeAttributeName any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGBiomeMaterialOverride
---@class TG.Script_VallhundGame_OL_PCGBiomeMaterialOverride
---@field OriginalMaterial any
---@field OverrideMaterial any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGBiomeMaterialOverrideOptions
---@class TG.Script_VallhundGame_OL_PCGBiomeMaterialOverrideOptions
---@field GetBiomeTags fun(self: TG.Script_VallhundGame_OL_PCGBiomeMaterialOverrideOptions): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGGenSourceComponent
---@class TG.Script_VallhundGame_OL_PCGGenSourceComponent
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGGenerationBoostSubsystem
---@class TG.Script_VallhundGame_OL_PCGGenerationBoostSubsystem
---@field BeginBoost fun(self: TG.Script_VallhundGame_OL_PCGGenerationBoostSubsystem, Reason: any)
---@field EndBoost fun(self: TG.Script_VallhundGame_OL_PCGGenerationBoostSubsystem, Reason: any)
---@field HoldRuntimeGeneration fun(self: TG.Script_VallhundGame_OL_PCGGenerationBoostSubsystem, bHold: boolean)
---@field IsBoosting fun(self: TG.Script_VallhundGame_OL_PCGGenerationBoostSubsystem): boolean
---@field IsRuntimeGenerationHeld fun(self: TG.Script_VallhundGame_OL_PCGGenerationBoostSubsystem): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGGetWaterLevelSettings
---@class TG.Script_VallhundGame_OL_PCGGetWaterLevelSettings
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGHelperFunctions
---@class TG.Script_VallhundGame_OL_PCGHelperFunctions
---@field SetPCGPointMetadataEntry fun(self: TG.Script_VallhundGame_OL_PCGHelperFunctions, InPoint: any, InMetadataEntry: integer)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGLevelRemovalSubsystem
---@class TG.Script_VallhundGame_OL_PCGLevelRemovalSubsystem
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGManagedLevelInstances
---@class TG.Script_VallhundGame_OL_PCGManagedLevelInstances
---@field Levels any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGRemoveDuplicates2D
---@class TG.Script_VallhundGame_OL_PCGRemoveDuplicates2D
---@field JoinTangentBlend number
---@field ProximityThreshold number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGSaveComponent
---@class TG.Script_VallhundGame_OL_PCGSaveComponent
---@field PartitionSaveVersions any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGSelectRandomPoints
---@class TG.Script_VallhundGame_OL_PCGSelectRandomPoints
---@field InvertSelection boolean
---@field MinimumAllowedDistance number
---@field TargetPointAmount integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGSpawnPointCollector
---@class TG.Script_VallhundGame_OL_PCGSpawnPointCollector
---@field EncounterSpawnComponent any
---@field EncounterSpawner boolean
---@field RotinnMetadataAsset any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGSpawnResources
---@class TG.Script_VallhundGame_OL_PCGSpawnResources
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGSpawnStreamSplashes
---@class TG.Script_VallhundGame_OL_PCGSpawnStreamSplashes
---@field SplashEffect any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGStreamPathfinding
---@class TG.Script_VallhundGame_OL_PCGStreamPathfinding
---@field CoarsePass TG.Script_VallhundGame_OL_StreamPathfindingPass
---@field CoarsePointExtent number
---@field DensePass TG.Script_VallhundGame_OL_StreamPathfindingPass
---@field EffectStrength number
---@field InfluenceDistanceByAngle any
---@field LandingHardness number
---@field LipHardness number
---@field MaxConcurrentStreams integer
---@field MaxGrade number
---@field MaxHeadwaterGrade number
---@field MaxOffset number
---@field MinSectionLength number
---@field NoiseScale number
---@field Octaves integer
---@field Persistence number
---@field SnapToStepHeight number
---@field SplashMinDropHeight number
---@field SplashOffset any
---@field SplashScale number
---@field StepHeightMax number
---@field StepHeightMin number
---@field StepPointsHeightFactor number
---@field StepPointsPositionFactor number
---@field StraightenStepSections number
---@field StreamSurfaceGraph any
---@field StrengthByAngle any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGStreamingSubsystem
---@class TG.Script_VallhundGame_OL_PCGStreamingSubsystem
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGTreeSpawner
---@class TG.Script_VallhundGame_OL_PCGTreeSpawner
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PCGVolumeRecord
---@class TG.Script_VallhundGame_OL_PCGVolumeRecord
---@field Volume any
---@field VolumeTag any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_POIActorPopulationSettings
---@class TG.Script_VallhundGame_OL_POIActorPopulationSettings: TG.Script_OLDynamicSpawning_OL_ActorPopulationSettings
---@field Populators any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_POIPopulatorEntry
---@class TG.Script_VallhundGame_OL_POIPopulatorEntry: TG.Script_OLDynamicSpawning_OL_PopulatorArchetypeEntry
---@field CountRange any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ParameterCustomizationAsset
---@class TG.Script_VallhundGame_OL_ParameterCustomizationAsset: TG.Script_VallhundGame_OL_BaseCustomizationAsset
---@field ScalarParameters any
---@field TextureParameters any
---@field VectorParameters any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PartitionSaveData
---@class TG.Script_VallhundGame_OL_PartitionSaveData
---@field GridCoord any
---@field SaveVersionInfo TG.Script_OLSaveLoad_OL_SaveVersionInfo
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PathFollowingComponent
---@class TG.Script_VallhundGame_OL_PathFollowingComponent
---@field MaxNavigationUpdateWaitSeconds number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PawnScriptMixinLibrary
---@class TG.Script_VallhundGame_OL_PawnScriptMixinLibrary
---@field GetCharacterHeadOffset fun(self: TG.Script_VallhundGame_OL_PawnScriptMixinLibrary, Pawn: any): any
---@field GetFeetTransform fun(self: TG.Script_VallhundGame_OL_PawnScriptMixinLibrary, Pawn: any): any
---@field IsLocalPlayerController fun(self: TG.Script_VallhundGame_OL_PawnScriptMixinLibrary, Pawn: any): boolean
---@field PawnClientRestart fun(self: TG.Script_VallhundGame_OL_PawnScriptMixinLibrary, Pawn: any)
---@field TryTeleportTo fun(self: TG.Script_VallhundGame_OL_PawnScriptMixinLibrary, Pawn: any, InDestination: any, InRotation: any, IsATest: boolean, NoCheck: boolean): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PerformanceSettings
---@class TG.Script_VallhundGame_OL_PerformanceSettings
---@field DesktopFrameRateLimits any
---@field PerPlatformSettings any
---@field UserFacingPerformanceStats any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PerformanceStatGroup
---@class TG.Script_VallhundGame_OL_PerformanceStatGroup
---@field AllowedStats any
---@field VisibilityQuery any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PhysTraceFunctionLibrary
---@class TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary
---@field CreateTraceForCollisionProfile fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, WorldContextObject: any, CollisionProfile: any): TG.Script_VallhundGame_OL_PhysTracer
---@field CreateTracerForCollisionChannel fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, WorldContextObject: any, CollisionChannel: integer): TG.Script_VallhundGame_OL_PhysTracer
---@field CreateTracerForPrimitive fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, PrimitiveComponent: any): TG.Script_VallhundGame_OL_PhysTracer
---@field CreateTracerForTraceType fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, WorldContextObject: any, TraceType: integer): TG.Script_VallhundGame_OL_PhysTracer
---@field IgnoreActor fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, Tracer: TG.Script_VallhundGame_OL_PhysTracer, ActorToIgnore: any)
---@field IgnoreComponent fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, Tracer: TG.Script_VallhundGame_OL_PhysTracer, ComponentToIgnore: any)
---@field Overlap fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, Tracer: TG.Script_VallhundGame_OL_PhysTracer, Location: any): TG.Script_VallhundGame_OL_OverlapResult
---@field SetRotation fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, Tracer: TG.Script_VallhundGame_OL_PhysTracer, Rotation: any)
---@field SetRotationFromFacingDirection fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, Tracer: TG.Script_VallhundGame_OL_PhysTracer, FacingDirection: any, UpDirection: any)
---@field SetToBox fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, Tracer: TG.Script_VallhundGame_OL_PhysTracer, Extents: any)
---@field SetToCapsule fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, Tracer: TG.Script_VallhundGame_OL_PhysTracer, HalfHeight: number, Radius: number)
---@field SetToLine fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, Tracer: TG.Script_VallhundGame_OL_PhysTracer)
---@field SetToSphere fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, Tracer: TG.Script_VallhundGame_OL_PhysTracer, Radius: number)
---@field Trace fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, Tracer: TG.Script_VallhundGame_OL_PhysTracer, From: any, To: any): TG.Script_VallhundGame_OL_HitResult
---@field TraceDelta fun(self: TG.Script_VallhundGame_OL_PhysTraceFunctionLibrary, Tracer: TG.Script_VallhundGame_OL_PhysTracer, From: any, Delta: any): TG.Script_VallhundGame_OL_HitResult
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PhysTracer
---@class TG.Script_VallhundGame_OL_PhysTracer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlaceableStructureActor
---@class TG.Script_VallhundGame_OL_PlaceableStructureActor
---@field AbilitySystemComponent TG.Script_VallhundGame_VallhundAbilitySystemComponent
---@field AssetTags any
---@field MeshSocketStates TG.Script_VallhundGame_MeshSocketStateArray
---@field MeshSocketTracker TG.Script_VallhundGame_OL_MeshSocketTrackerComponent
---@field StructureId TG.Script_VallhundGame_StructureId
---@field AssignStructureId fun(self: TG.Script_VallhundGame_OL_PlaceableStructureActor)
---@field GetStructureId fun(self: TG.Script_VallhundGame_OL_PlaceableStructureActor): TG.Script_VallhundGame_StructureId
---@field K2_GetOwnedGameplayTags fun(self: TG.Script_VallhundGame_OL_PlaceableStructureActor, TagContainer: any)
---@field OnRep_StructureId fun(self: TG.Script_VallhundGame_OL_PlaceableStructureActor)
---@field ReceiveStructureIdAssigned fun(self: TG.Script_VallhundGame_OL_PlaceableStructureActor)
---@field TestHasMatchingGameplayTag fun(self: TG.Script_VallhundGame_OL_PlaceableStructureActor, TagToCheck: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlaceableStructure_SaveLoadHandler
---@class TG.Script_VallhundGame_OL_PlaceableStructure_SaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlatformSpecificRenderingSettings
---@class TG.Script_VallhundGame_OL_PlatformSpecificRenderingSettings
---@field DefaultDeviceProfileSuffix string
---@field FramePacingMode integer
---@field MobileFrameRateLimits any
---@field UserFacingDeviceProfileOptions any
---@field bSupportsAutomaticVideoQualityBenchmark boolean
---@field bSupportsGranularVideoQualitySettings boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlatformTimeFunctionLibrary
---@class TG.Script_VallhundGame_OL_PlatformTimeFunctionLibrary
---@field GetTimeSeconds fun(self: TG.Script_VallhundGame_OL_PlatformTimeFunctionLibrary): number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlayFullScreenVideo_Task
---@class TG.Script_VallhundGame_OL_PlayFullScreenVideo_Task: TG.Script_OLTasks_OL_Task
---@field VideoData any
---@field VideoPlayerWidgetClass any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlayIntroVideo_Task
---@class TG.Script_VallhundGame_OL_PlayIntroVideo_Task: TG.Script_VallhundGame_OL_PlayFullScreenVideo_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlayerCameraManager
---@class TG.Script_VallhundGame_OL_PlayerCameraManager
---@field AS_GetCameraCacheView fun(self: TG.Script_VallhundGame_OL_PlayerCameraManager): any
---@field AS_SetCameraCachePOV fun(self: TG.Script_VallhundGame_OL_PlayerCameraManager, InPOV: any)
---@field AS_SetViewTarget fun(self: TG.Script_VallhundGame_OL_PlayerCameraManager, NewTarget: any, TransitionParams: any)
---@field AS_UpdateCamera fun(self: TG.Script_VallhundGame_OL_PlayerCameraManager, DeltaTime: number)
---@field GetPCOwner fun(self: TG.Script_VallhundGame_OL_PlayerCameraManager): any
---@field OnInitializeFor fun(self: TG.Script_VallhundGame_OL_PlayerCameraManager, PC: any)
---@field SetDefaultColorScale fun(self: TG.Script_VallhundGame_OL_PlayerCameraManager)
---@field SetPCOwner fun(self: TG.Script_VallhundGame_OL_PlayerCameraManager, NewPCOwner: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlayerCheatComponent
---@class TG.Script_VallhundGame_OL_PlayerCheatComponent
---@field EnabledGodFeatures any
---@field OnGodFeaturesChanged any
---@field AreAllGodFeaturesEnabled fun(self: TG.Script_VallhundGame_OL_PlayerCheatComponent): boolean
---@field ForPlayer fun(self: TG.Script_VallhundGame_OL_PlayerCheatComponent, Player: any): TG.Script_VallhundGame_OL_PlayerCheatComponent
---@field IsGodFeatureEnabled fun(self: TG.Script_VallhundGame_OL_PlayerCheatComponent, Feature: integer): boolean
---@field OnPawnChanged fun(self: TG.Script_VallhundGame_OL_PlayerCheatComponent, OldPawn: any, NewPawn: any)
---@field OnRep_EnabledGodFeatures fun(self: TG.Script_VallhundGame_OL_PlayerCheatComponent)
---@field SetAllGodFeaturesEnabled fun(self: TG.Script_VallhundGame_OL_PlayerCheatComponent, bEnabled: boolean)
---@field SetGodFeatureEnabled fun(self: TG.Script_VallhundGame_OL_PlayerCheatComponent, Feature: integer, bEnabled: boolean)
---@field ToggleAllGodFeatures fun(self: TG.Script_VallhundGame_OL_PlayerCheatComponent)
---@field ToggleGodFeature fun(self: TG.Script_VallhundGame_OL_PlayerCheatComponent, Feature: integer)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlayerDialogueComponent
---@class TG.Script_VallhundGame_OL_PlayerDialogueComponent
---@field DialogueScene TG.Script_VallhundGame_OL_DialogueScene
---@field DialogueWidget TG.Script_VallhundGame_OL_DialogueWidget
---@field DialogueWidgetClass any
---@field IsParticipant boolean
---@field OwningController TG.Script_VallhundGame_VallhundPlayerController
---@field AdvanceDialogue fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, Choice: integer, ExpectedRevision: integer)
---@field Client_RefreshDialogue fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, ExpectedScene: TG.Script_VallhundGame_OL_DialogueScene)
---@field EnterDialogueScene fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, InDialogueScene: TG.Script_VallhundGame_OL_DialogueScene, InIsParticipant: boolean)
---@field InterruptDialogue fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent)
---@field IsDialogueParticipant fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent): boolean
---@field OnCharacterDeadChanged fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, InCharacter: TG.Script_VallhundGame_OL_CharacterBase, InIsDead: boolean)
---@field OnDialogueFinished fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, DialogueInstance: TG.Script_OLDialogue_OL_DialogueInstance)
---@field OnDialogueLineStarted fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, DialogueInstance: TG.Script_OLDialogue_OL_DialogueInstance, LineContext: TG.Script_OLDialogue_OL_DialogueLineContext)
---@field OnDialogueNodeAdvanced fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, DialogueInstance: TG.Script_OLDialogue_OL_DialogueInstance)
---@field OnDialogueSceneEndPlay fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, Actor: any, EndPlayReason: integer)
---@field OnDialogueWidgetClassLoaded fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent)
---@field OnRep_DialogueScene fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, PreviousScene: TG.Script_VallhundGame_OL_DialogueScene)
---@field Server_AdvanceDialogue fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, ExpectedScene: TG.Script_VallhundGame_OL_DialogueScene, Choice: integer, ExpectedRevision: integer)
---@field Server_InterruptDialogue fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, ExpectedScene: TG.Script_VallhundGame_OL_DialogueScene)
---@field SetDialogueWidgetEnabled fun(self: TG.Script_VallhundGame_OL_PlayerDialogueComponent, NewEnabled: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlayerFastTravelComponent
---@class TG.Script_VallhundGame_OL_PlayerFastTravelComponent
---@field CameraFadeDuration number
---@field FastTravelTasksCollection TG.Script_OLTasks_OL_TasksCollection
---@field OnFastTravelFinishedDelegate any
---@field PlayerController any
---@field PlayerPawn any
---@field CompleteFastTravel fun(self: TG.Script_VallhundGame_OL_PlayerFastTravelComponent)
---@field FinishFastTravelMovement fun(self: TG.Script_VallhundGame_OL_PlayerFastTravelComponent)
---@field OnFastTravelTasksFinished fun(self: TG.Script_VallhundGame_OL_PlayerFastTravelComponent, InTaskHandle: TG.Script_OLTasks_OL_TaskHandle)
---@field OnInitialCameraFadeFinished fun(self: TG.Script_VallhundGame_OL_PlayerFastTravelComponent)
---@field PerformFastTravelMovement fun(self: TG.Script_VallhundGame_OL_PlayerFastTravelComponent, NewLocation: any, Options: TG.Script_VallhundGame_OL_TravelOptions)
---@field TriggerFastTravel fun(self: TG.Script_VallhundGame_OL_PlayerFastTravelComponent, InFastTravelLocation: any, Options: TG.Script_VallhundGame_OL_TravelOptions)
---@field TriggerFastTravelTasks fun(self: TG.Script_VallhundGame_OL_PlayerFastTravelComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlayerIdentityComponent
---@class TG.Script_VallhundGame_OL_PlayerIdentityComponent
---@field OnRuntimeIdentityChanged any
---@field RuntimeIdentity TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field RuntimeIdentityClass any
---@field GetRuntimeIdentity fun(self: TG.Script_VallhundGame_OL_PlayerIdentityComponent): TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field OnIdentityLibraryChanged fun(self: TG.Script_VallhundGame_OL_PlayerIdentityComponent)
---@field OnRep_RuntimeIdentity fun(self: TG.Script_VallhundGame_OL_PlayerIdentityComponent)
---@field ReceivePlayerIdentityResolved fun(self: TG.Script_VallhundGame_OL_PlayerIdentityComponent, PlayerState: any, Identity: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData)
---@field RefreshAssociation fun(self: TG.Script_VallhundGame_OL_PlayerIdentityComponent)
---@field RequestAssociationRefresh fun(self: TG.Script_VallhundGame_OL_PlayerIdentityComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlayerSpawnComponent
---@class TG.Script_VallhundGame_OL_PlayerSpawnComponent
---@field ObservedIdentity any
---@field PlayerIdentity TG.Script_VallhundGame_OL_PlayerIdentityComponent
---@field OnIdentityChanged fun(self: TG.Script_VallhundGame_OL_PlayerSpawnComponent, Identity: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData)
---@field OnPawnChanged fun(self: TG.Script_VallhundGame_OL_PlayerSpawnComponent, PreviousPawn: any, NewPawn: any)
---@field RespawnPlayerCharacter fun(self: TG.Script_VallhundGame_OL_PlayerSpawnComponent, SpawnTransform: any): boolean
---@field Server_SpawnPlayerCharacter fun(self: TG.Script_VallhundGame_OL_PlayerSpawnComponent)
---@field SpawnPlayerCharacter fun(self: TG.Script_VallhundGame_OL_PlayerSpawnComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PlayersInCell_BudgetScaler
---@class TG.Script_VallhundGame_OL_PlayersInCell_BudgetScaler: TG.Script_OLDynamicSpawning_OL_BudgetScaler
---@field ScalePerPlayer number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PocketCapture
---@class TG.Script_VallhundGame_OL_PocketCapture
---@field PostProcessSettings any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PocketLevel
---@class TG.Script_VallhundGame_OL_PocketLevel
---@field IdentifingGameplayTag any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PocketLevelStageManager
---@class TG.Script_VallhundGame_OL_PocketLevelStageManager
---@field ActorSpawnPointComponent any
---@field AlphaMaskTargets any
---@field CameraComponent any
---@field IdentifyingGameplayTag any
---@field PocketCaptureClass any
---@field PocketCaptureInst any
---@field RootSceneComponent any
---@field GetPocketCapture fun(self: TG.Script_VallhundGame_OL_PocketLevelStageManager): any
---@field SetRenderTargetSize fun(self: TG.Script_VallhundGame_OL_PocketLevelStageManager, InRenderTargetSize: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PocketWorldsBlueprintFunctionLibrary
---@class TG.Script_VallhundGame_OL_PocketWorldsBlueprintFunctionLibrary
---@field StreamIn fun(self: TG.Script_VallhundGame_OL_PocketWorldsBlueprintFunctionLibrary, PocketLevelInstance: any)
---@field StreamOut fun(self: TG.Script_VallhundGame_OL_PocketWorldsBlueprintFunctionLibrary, PocketLevelInstance: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PopulatedInventorySlot
---@class TG.Script_VallhundGame_OL_PopulatedInventorySlot
---@field Entry TG.Script_VallhundGame_OL_InventoryEntry
---@field SlotIndices any
---@field StartSlot any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PopulationDensity_LocationFragment
---@class TG.Script_VallhundGame_OL_PopulationDensity_LocationFragment: TG.Script_OLLocations_OL_LocationFragment
---@field Difficulty any
---@field PopulationSettings TG.Script_VallhundGame_OL_POIActorPopulationSettings
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PostCameraLocalPlayerSubsystem
---@class TG.Script_VallhundGame_OL_PostCameraLocalPlayerSubsystem
---@field PostCameraTick fun(self: TG.Script_VallhundGame_OL_PostCameraLocalPlayerSubsystem, DeltaTime: number)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PostProcessAnimInstance
---@class TG.Script_VallhundGame_OL_PostProcessAnimInstance
---@field JawWidth any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ProcessingDefinition
---@class TG.Script_VallhundGame_OL_ProcessingDefinition: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field AddItemText any
---@field DisplayName any
---@field DisplayNameAdjective any
---@field IconDefault any
---@field IconInactive any
---@field IconPaper any
---@field OccupiedText any
---@field OperateText any
---@field PlayerLacksProcessableItemText any
---@field StationIsFullText any
---@field StationLacksProcessableItemText any
---@field SubCategory any
---@field GetAddItemText fun(self: TG.Script_VallhundGame_OL_ProcessingDefinition): any
---@field GetDisplayName fun(self: TG.Script_VallhundGame_OL_ProcessingDefinition): any
---@field GetDisplayNameAdjective fun(self: TG.Script_VallhundGame_OL_ProcessingDefinition): any
---@field GetOccupiedText fun(self: TG.Script_VallhundGame_OL_ProcessingDefinition): any
---@field GetOperateText fun(self: TG.Script_VallhundGame_OL_ProcessingDefinition): any
---@field GetPlayerLacksProcessableItemText fun(self: TG.Script_VallhundGame_OL_ProcessingDefinition): any
---@field GetStationIsFullText fun(self: TG.Script_VallhundGame_OL_ProcessingDefinition): any
---@field GetStationLacksProcessableItemText fun(self: TG.Script_VallhundGame_OL_ProcessingDefinition): any
---@field GetSubCategory fun(self: TG.Script_VallhundGame_OL_ProcessingDefinition): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_PrototypeEnvironmentActor
---@class TG.Script_VallhundGame_OL_PrototypeEnvironmentActor
---@field ActiveEnvironment boolean
---@field DirectionalLightComponent any
---@field ExponentialHeightFogComponent any
---@field SkyAtmosphereComponent any
---@field SkyLightComponent any
---@field SetThisAsOnlyActiveEnvironment fun(self: TG.Script_VallhundGame_OL_PrototypeEnvironmentActor)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_QualityDeviceProfileVariant
---@class TG.Script_VallhundGame_OL_QualityDeviceProfileVariant
---@field DeviceProfileSuffix string
---@field DisplayName any
---@field MinRefreshRate integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_QuestAssetScriptMixinLibrary
---@class TG.Script_VallhundGame_OL_QuestAssetScriptMixinLibrary
---@field GetStartActions fun(self: TG.Script_VallhundGame_OL_QuestAssetScriptMixinLibrary, Quest: TG.Script_SaltyQuestEditorRuntime_OL_QuestAsset): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_QuestProviderComponent
---@class TG.Script_VallhundGame_OL_QuestProviderComponent
---@field QuestBundles any
---@field RumourBundle TG.Script_VallhundGame_OL_CharacterQuestBundle
---@field AddQuestBundle fun(self: TG.Script_VallhundGame_OL_QuestProviderComponent, QuestBundle: TG.Script_VallhundGame_OL_CharacterQuestBundle)
---@field GetCurrentQuestDialogue fun(self: TG.Script_VallhundGame_OL_QuestProviderComponent, WorldContextObject: any): TG.Script_OLDialogue_OL_Dialogue
---@field RemoveQuestBundle fun(self: TG.Script_VallhundGame_OL_QuestProviderComponent, QuestBundle: TG.Script_VallhundGame_OL_CharacterQuestBundle)
---@field WouldTalkProgressQuest fun(self: TG.Script_VallhundGame_OL_QuestProviderComponent, WorldContextObject: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_QuestVerbGather_RepresentationState
---@class TG.Script_VallhundGame_OL_QuestVerbGather_RepresentationState
---@field NumGathered integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_QuestVerbRescueGnomes_AuxState
---@class TG.Script_VallhundGame_OL_QuestVerbRescueGnomes_AuxState
---@field NumRescued integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_QuestVerbScriptMixinLibrary
---@class TG.Script_VallhundGame_OL_QuestVerbScriptMixinLibrary
---@field GetQuestObjective fun(self: TG.Script_VallhundGame_OL_QuestVerbScriptMixinLibrary, Verb: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerb): TG.Script_SaltyQuestEditorRuntime_OL_QuestObjective
local declaration = {}
end

do
--- /Script/VallhundGame.OL_QuestVerb_Identity
---@class TG.Script_VallhundGame_OL_QuestVerb_Identity: TG.Script_SaltyQuestEditorRuntime_OL_QuestVerbAngelscriptBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RandomRotatorComponent
---@class TG.Script_VallhundGame_OL_RandomRotatorComponent
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RangedFireTargetData
---@class TG.Script_VallhundGame_OL_RangedFireTargetData
---@field ChargeAmount number
---@field ProjectileLaunchSpeed number
---@field TargetedAim any
---@field ZeroDropTime number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RangedFireTargetMixinLibrary
---@class TG.Script_VallhundGame_OL_RangedFireTargetMixinLibrary
---@field ToString fun(self: TG.Script_VallhundGame_OL_RangedFireTargetMixinLibrary, InRangedFireTarget: TG.Script_VallhundGame_GameplayAbilityTargetData_RangedFireTarget): string
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RangedWeapon
---@class TG.Script_VallhundGame_OL_RangedWeapon: TG.Script_VallhundGame_VallhundMeleeWeapon
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RayTracingProperties
---@class TG.Script_VallhundGame_OL_RayTracingProperties
---@field ContactShadowLength number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RenderingSettingsSummary
---@class TG.Script_VallhundGame_OL_RenderingSettingsSummary
---@field AAUpscaling any
---@field GlobalRayTracingQuality any
---@field HardwareRayTracing any
---@field QualityPreset any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ReplacedInstance
---@class TG.Script_VallhundGame_OL_ReplacedInstance
---@field Location any
---@field Mesh any
---@field Rotation any
---@field Scale any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ReplacedInstanceList
---@class TG.Script_VallhundGame_OL_ReplacedInstanceList
---@field ReplacedInstanceList any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ReplicatedRecipeEntry
---@class TG.Script_VallhundGame_OL_ReplicatedRecipeEntry
---@field Recipe any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ReplicatedRecipeList
---@class TG.Script_VallhundGame_OL_ReplicatedRecipeList
---@field Items any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ReplicatedRecipeListMixin
---@class TG.Script_VallhundGame_OL_ReplicatedRecipeListMixin
---@field Add fun(self: TG.Script_VallhundGame_OL_ReplicatedRecipeListMixin, List: TG.Script_VallhundGame_OL_ReplicatedRecipeList, Recipe: any): boolean
---@field Contains fun(self: TG.Script_VallhundGame_OL_ReplicatedRecipeListMixin, List: TG.Script_VallhundGame_OL_ReplicatedRecipeList, Recipe: any): boolean
---@field GetRecipes fun(self: TG.Script_VallhundGame_OL_ReplicatedRecipeListMixin, List: TG.Script_VallhundGame_OL_ReplicatedRecipeList): any
---@field GetRevision fun(self: TG.Script_VallhundGame_OL_ReplicatedRecipeListMixin, List: TG.Script_VallhundGame_OL_ReplicatedRecipeList): integer
---@field IsReady fun(self: TG.Script_VallhundGame_OL_ReplicatedRecipeListMixin, List: TG.Script_VallhundGame_OL_ReplicatedRecipeList): boolean
---@field OnLoaded fun(self: TG.Script_VallhundGame_OL_ReplicatedRecipeListMixin, List: TG.Script_VallhundGame_OL_ReplicatedRecipeList)
---@field Publish fun(self: TG.Script_VallhundGame_OL_ReplicatedRecipeListMixin, List: TG.Script_VallhundGame_OL_ReplicatedRecipeList)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RequestPathTask
---@class TG.Script_VallhundGame_OL_RequestPathTask
---@field AIController any
---@field CharacterBase any
---@field NavController TG.Script_VallhundGame_OL_WorldGridController
---@field NavGenerationDataAsset TG.Script_VallhundGame_NavGenerationDataAsset
---@field OnRequestFailed any
---@field OnRequestFinished any
---@field RequestPath fun(self: TG.Script_VallhundGame_OL_RequestPathTask, InCharacterBase: any, InGoalLocation: any, InNavGenerationDataAsset: TG.Script_VallhundGame_NavGenerationDataAsset, InNavController: TG.Script_VallhundGame_OL_WorldGridController): TG.Script_VallhundGame_OL_RequestPathTask
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RevelDebugViewContext
---@class TG.Script_VallhundGame_OL_RevelDebugViewContext
---@field DrawInContext fun(self: TG.Script_VallhundGame_OL_RevelDebugViewContext, DeltaTime: number)
---@field DrawView fun(self: TG.Script_VallhundGame_OL_RevelDebugViewContext, DeltaTime: number)
---@field ReleaseContext fun(self: TG.Script_VallhundGame_OL_RevelDebugViewContext)
---@field SetInspectedWorld fun(self: TG.Script_VallhundGame_OL_RevelDebugViewContext, World: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RevelDeveloperSettings
---@class TG.Script_VallhundGame_OL_RevelDeveloperSettings
---@field BehaviorTagToName any
---@field RevelActor any
---@field Get fun(self: TG.Script_VallhundGame_OL_RevelDeveloperSettings): TG.Script_VallhundGame_OL_RevelDeveloperSettings
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RevelMemberComponent
---@class TG.Script_VallhundGame_OL_RevelMemberComponent
---@field RegisterToRevelOnBeginPlay boolean
---@field RevelId TG.Script_VallhundGame_RevelId
---@field RevelMemberObjectTypeClass any
---@field GetRevelId fun(self: TG.Script_VallhundGame_OL_RevelMemberComponent): TG.Script_VallhundGame_RevelId
---@field GetRevelMemberDataObject fun(self: TG.Script_VallhundGame_OL_RevelMemberComponent): TG.Script_VallhundGame_OL_RevelMemberDataObject
---@field GetRevelMemberListComponent fun(self: TG.Script_VallhundGame_OL_RevelMemberComponent): TG.Script_VallhundGame_OL_RevelMemberListComponent
---@field IsRegisteredToRevel fun(self: TG.Script_VallhundGame_OL_RevelMemberComponent): boolean
---@field ReceiveRevelMemberRegistered fun(self: TG.Script_VallhundGame_OL_RevelMemberComponent)
---@field ReceiveRevelMemberUnregistered fun(self: TG.Script_VallhundGame_OL_RevelMemberComponent)
---@field RegisterToRevel fun(self: TG.Script_VallhundGame_OL_RevelMemberComponent)
---@field UnregisterFromRevel fun(self: TG.Script_VallhundGame_OL_RevelMemberComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RevelMemberDataObject
---@class TG.Script_VallhundGame_OL_RevelMemberDataObject: TG.Script_OLCommonMultiplayer_OL_ReplicatedObject
---@field RevelId TG.Script_VallhundGame_RevelId
---@field GetRevelId fun(self: TG.Script_VallhundGame_OL_RevelMemberDataObject): TG.Script_VallhundGame_RevelId
---@field GetRevelMemberComponent fun(self: TG.Script_VallhundGame_OL_RevelMemberDataObject): TG.Script_VallhundGame_OL_RevelMemberComponent
---@field OnPlayerStateChanged_Response fun(self: TG.Script_VallhundGame_OL_RevelMemberDataObject, InPawn: any, InNewPlayerState: any)
---@field ReceiveDeinitialize fun(self: TG.Script_VallhundGame_OL_RevelMemberDataObject, WorldContext: any)
---@field ReceiveInitialize fun(self: TG.Script_VallhundGame_OL_RevelMemberDataObject, WorldContext: any, OwnerActor: any)
---@field ReceiveOnPlayerStateChanged fun(self: TG.Script_VallhundGame_OL_RevelMemberDataObject, IsPlayerController: boolean, InPlayerState: any)
---@field ReceiveRegisterCallbacks fun(self: TG.Script_VallhundGame_OL_RevelMemberDataObject, InCallbackSubsystem: TG.Script_OLCallbackSystem_OL_CallbackSubsystem)
---@field ReceiveUnregisterCallbacks fun(self: TG.Script_VallhundGame_OL_RevelMemberDataObject, InCallbackSubsystem: TG.Script_OLCallbackSystem_OL_CallbackSubsystem)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RevelMemberListComponent
---@class TG.Script_VallhundGame_OL_RevelMemberListComponent: TG.Script_OLCommonMultiplayer_OL_ObjectReplicationManager
---@field RevelIdToObjectMap any
---@field RevelMemberDataObjects any
---@field RevelMemberObjectMap any
---@field GetCount fun(self: TG.Script_VallhundGame_OL_RevelMemberListComponent): integer
---@field GetRevelMemberDataObjectByComponent fun(self: TG.Script_VallhundGame_OL_RevelMemberListComponent, InComponent: TG.Script_VallhundGame_OL_RevelMemberComponent): TG.Script_VallhundGame_OL_RevelMemberDataObject
---@field GetRevelMemberDataObjectByRevelId fun(self: TG.Script_VallhundGame_OL_RevelMemberListComponent, InRevelId: TG.Script_VallhundGame_RevelId): TG.Script_VallhundGame_OL_RevelMemberDataObject
---@field GetRevelMemberDataObjects fun(self: TG.Script_VallhundGame_OL_RevelMemberListComponent): any
---@field OnRep_RevelMemberDataObjects fun(self: TG.Script_VallhundGame_OL_RevelMemberListComponent, PreviousArray: any)
---@field OnRevelMemberUnregistered fun(self: TG.Script_VallhundGame_OL_RevelMemberListComponent, InRevelMemberDataObject: TG.Script_VallhundGame_OL_RevelMemberDataObject)
---@field ReceiveRevelMemberRegistered fun(self: TG.Script_VallhundGame_OL_RevelMemberListComponent, InRevelMemberComponent: TG.Script_VallhundGame_OL_RevelMemberDataObject)
---@field ReceiveRevelMemberUnregistered fun(self: TG.Script_VallhundGame_OL_RevelMemberListComponent, InRevelMemberDataObject: TG.Script_VallhundGame_OL_RevelMemberDataObject)
---@field RegisterRevelMember fun(self: TG.Script_VallhundGame_OL_RevelMemberListComponent, InRevelMemberComponent: TG.Script_VallhundGame_OL_RevelMemberComponent, InRevelMemberDataClass: any): TG.Script_VallhundGame_RevelId
---@field UnregisterRevelMember fun(self: TG.Script_VallhundGame_OL_RevelMemberListComponent, InRevelMemberComponent: TG.Script_VallhundGame_OL_RevelMemberComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RevelState
---@class TG.Script_VallhundGame_OL_RevelState
---@field ObjectReplicationManager TG.Script_OLCommonMultiplayer_OL_ObjectReplicationManager
---@field GetObjectReplicationManager fun(self: TG.Script_VallhundGame_OL_RevelState): TG.Script_OLCommonMultiplayer_OL_ObjectReplicationManager
---@field TryAdoptLoadedReplicatedObject fun(self: TG.Script_VallhundGame_OL_RevelState, Object: TG.Script_OLCommonMultiplayer_OL_ReplicatedObject): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RevelSubsystem
---@class TG.Script_VallhundGame_OL_RevelSubsystem: TG.Script_OLCommonMultiplayer_OL_SubsystemBackedByRepActor
---@field RevelActor any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_RevelSubsystemActor
---@class TG.Script_VallhundGame_OL_RevelSubsystemActor: TG.Script_OLCommonMultiplayer_OL_SubsystemActor
---@field RevelMemberListComponent TG.Script_VallhundGame_OL_RevelMemberListComponent
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SaveFunctionLibrary
---@class TG.Script_VallhundGame_OL_SaveFunctionLibrary
---@field IsLocalPlayerInitialized fun(self: TG.Script_VallhundGame_OL_SaveFunctionLibrary, InPlayerController: any): boolean
---@field MarkLocalPlayerInitialized fun(self: TG.Script_VallhundGame_OL_SaveFunctionLibrary, InPlayerController: any)
---@field RequestPlayerInitializationState fun(self: TG.Script_VallhundGame_OL_SaveFunctionLibrary, InPlayerController: any): integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SaveGameCheat
---@class TG.Script_VallhundGame_OL_SaveGameCheat: TG.Script_OLDeveloperConsole_OL_ConsoleCheat
---@field Run fun(self: TG.Script_VallhundGame_OL_SaveGameCheat, Context: TG.Script_OLDeveloperConsole_OL_ConsoleExecution, SlotName: string)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SearchAreaActor
---@class TG.Script_VallhundGame_OL_SearchAreaActor
---@field MarkerRegistrar TG.Script_OLWorldMap_OL_MarkerRegistrarComponent
---@field SphereComponent any
---@field Subsystem any
---@field OnOverlapBegin fun(self: TG.Script_VallhundGame_OL_SearchAreaActor, OverlappedComponent: any, OtherActor: any, OtherComp: any, OtherBodyIndex: integer, bFromSweep: boolean, SweepResult: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SearchAreaHandle
---@class TG.Script_VallhundGame_OL_SearchAreaHandle
---@field ID integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SearchAreaRequest
---@class TG.Script_VallhundGame_OL_SearchAreaRequest
---@field HintPinRequest TG.Script_OLWorldMap_OL_RequestNewMarkerData
---@field HintRadius number
---@field PreciseLocation any
---@field RevealedPinRequest TG.Script_OLWorldMap_OL_RequestNewMarkerData
---@field TriggerRadius number
---@field bResolveOnOverlap boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SearchAreaSubsystem
---@class TG.Script_VallhundGame_OL_SearchAreaSubsystem
---@field ActiveAreas any
---@field OnSearchAreaCanceled any
---@field OnSearchAreaResolved any
---@field CancelSearchArea fun(self: TG.Script_VallhundGame_OL_SearchAreaSubsystem, Handle: TG.Script_VallhundGame_OL_SearchAreaHandle): boolean
---@field Get fun(self: TG.Script_VallhundGame_OL_SearchAreaSubsystem, WorldContextObject: any): TG.Script_VallhundGame_OL_SearchAreaSubsystem
---@field GetActiveSearchAreaCount fun(self: TG.Script_VallhundGame_OL_SearchAreaSubsystem): integer
---@field IsSearchAreaActive fun(self: TG.Script_VallhundGame_OL_SearchAreaSubsystem, Handle: TG.Script_VallhundGame_OL_SearchAreaHandle): boolean
---@field RequestSearchArea fun(self: TG.Script_VallhundGame_OL_SearchAreaSubsystem, Request: TG.Script_VallhundGame_OL_SearchAreaRequest): TG.Script_VallhundGame_OL_SearchAreaHandle
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SettingKeyboardInput
---@class TG.Script_VallhundGame_OL_SettingKeyboardInput
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SettingValueDiscrete_Language
---@class TG.Script_VallhundGame_OL_SettingValueDiscrete_Language
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SettingValueDiscrete_OverallQuality
---@class TG.Script_VallhundGame_OL_SettingValueDiscrete_OverallQuality
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SettingValueDiscrete_Resolution
---@class TG.Script_VallhundGame_OL_SettingValueDiscrete_Resolution
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SettingValueDiscrete_UIVisibilityMode
---@class TG.Script_VallhundGame_OL_SettingValueDiscrete_UIVisibilityMode
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SettingsApplier
---@class TG.Script_VallhundGame_OL_SettingsApplier: TG.Script_VallhundGame_OL_InstancedMeshStreamingData
---@field OnGraphGenerated fun(self: TG.Script_VallhundGame_OL_SettingsApplier, Component: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SimpleActor_ActorSpawnHandler
---@class TG.Script_VallhundGame_OL_SimpleActor_ActorSpawnHandler: TG.Script_OLDynamicSpawning_OL_ActorSpawnHandler
---@field ActorClassToSpawn any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SingleResourceSpawner
---@class TG.Script_VallhundGame_OL_SingleResourceSpawner
---@field InteractableMeshComponent TG.Script_VallhundGame_OL_InteractableFoliageStaticMeshComponent
---@field ResourceMesh any
---@field SceneRoot any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SkeletalMeshCustomizationAsset
---@class TG.Script_VallhundGame_OL_SkeletalMeshCustomizationAsset: TG.Script_VallhundGame_OL_BaseCustomizationAsset
---@field AnimationBlueprint any
---@field AttachSocketName any
---@field OverrideMaterials any
---@field SkeletalMesh any
---@field UseCustomAnimationBlueprint boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SkyAtmosphereProperties
---@class TG.Script_VallhundGame_OL_SkyAtmosphereProperties
---@field AerialPerspectiveStartDepth number
---@field AerialPespectiveViewDistanceScale number
---@field AtmosphereHeight number
---@field AtmosphereLightOverrideAngle number
---@field BottomRadius number
---@field GroundAlbedo any
---@field HeightFogContribution number
---@field MieAbsorption any
---@field MieAbsorptionScale number
---@field MieAnisotropy number
---@field MieExponentialDistribution number
---@field MieScattering any
---@field MieScatteringScale number
---@field MultiScatteringFactor number
---@field OtherAbsorption any
---@field OtherAbsorptionScale number
---@field OtherTentDistribution any
---@field RayleighExponentialDistribution number
---@field RayleighScattering any
---@field RayleighScatteringScale number
---@field SkyAndAerialPerspectiveLuminanceFactor any
---@field SkyLuminanceFactor any
---@field TraceSampleCountScale number
---@field TransformMode integer
---@field TransmittanceMinLightElevationAngle number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SkyLightProperties
---@class TG.Script_VallhundGame_OL_SkyLightProperties: TG.Script_VallhundGame_OL_BaseLightProperties
---@field CloudAmbientOcclusionApertureScale number
---@field CloudAmbientOcclusionExtent number
---@field CloudAmbientOcclusionMapResolutionScale number
---@field CloudAmbientOcclusionStrength number
---@field Contrast number
---@field CubeMap any
---@field CubemapResolution integer
---@field LowerHemisphereColor any
---@field MinOcclusion number
---@field OcclusionCombineMode integer
---@field OcclusionExponent number
---@field OcclusionMaxDistance number
---@field OcclusionTint any
---@field SkyDistanceThreshold number
---@field SourceCubemapAngle number
---@field SourceType integer
---@field bCaptureEmissiveOnly boolean
---@field bCloudAmbientOcclusion boolean
---@field bLowerHemisphereIsBlack boolean
---@field bRealTimeCapture boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SkySphereComponent
---@class TG.Script_VallhundGame_OL_SkySphereComponent
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SkySphereMaterialProperties
---@class TG.Script_VallhundGame_OL_SkySphereMaterialProperties
---@field ColorHorizon any
---@field ColorMoon any
---@field ColorMoonGlow any
---@field ColorSky any
---@field ContrastShapeClouds number
---@field CoverageClouds number
---@field HeightHorizon number
---@field HueClouds number
---@field HueWisp number
---@field SaturationClouds number
---@field SaturationWisp number
---@field ScaleClouds any
---@field ScaleMoon number
---@field ScaleMoonGlow number
---@field SharpnessHorizon number
---@field SpeedRotationWisp number
---@field SpeedXAxleClouds number
---@field SpeedYAxleClouds number
---@field ThicknessClouds number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SkySphereProperties
---@class TG.Script_VallhundGame_OL_SkySphereProperties
---@field SkySphereMaterial any
---@field SkySphereMesh any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SmartObjectActivityDefinition
---@class TG.Script_VallhundGame_OL_SmartObjectActivityDefinition
---@field ActivityTag any
---@field SmartObjectSlotValidationFilter any
---@field SmartObjectUserCapsuleParams any
---@field StateTree any
---@field GetActivityTag fun(self: TG.Script_VallhundGame_OL_SmartObjectActivityDefinition): any
---@field GetSmartObjectSlotValidationFilter fun(self: TG.Script_VallhundGame_OL_SmartObjectActivityDefinition): any
---@field GetSmartObjectUserCapsuleParams fun(self: TG.Script_VallhundGame_OL_SmartObjectActivityDefinition): any
---@field GetStateTree fun(self: TG.Script_VallhundGame_OL_SmartObjectActivityDefinition): any
---@field OnCreateActivityContext fun(self: TG.Script_VallhundGame_OL_SmartObjectActivityDefinition, InOwner: any): TG.Script_VallhundGame_OL_ActivityContext
---@field VerifySetup fun(self: TG.Script_VallhundGame_OL_SmartObjectActivityDefinition, InClassActorPtr: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SmartObjectComponent
---@class TG.Script_VallhundGame_OL_SmartObjectComponent
---@field ActivityContexts any
---@field UserCapsuleParams any
---@field ValidationFilter any
---@field ActivityContextClaimed fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent, InActivityContext: TG.Script_VallhundGame_OL_ActivityContext)
---@field ActivityContextUnclaimed fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent, InActivityContext: TG.Script_VallhundGame_OL_ActivityContext)
---@field GetActivityContext fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent, SlotHandle: any, SmartObjectTaskDefinition: TG.Script_VallhundGame_OL_SmartObjectActivityDefinition): TG.Script_VallhundGame_OL_ActivityContext
---@field GetActivityContextsByTag fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent, InActivityTag: any): any
---@field GetActivityDefinitions fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent): any
---@field GetActivityDefinitionsBySlotHandle fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent, SlotHandle: any): any
---@field GetActivityDefinitionsByTag fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent, InActivityTag: any): any
---@field GetActivityDefinitionsByTagAndSlotHandle fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent, OutArray: any, SlotHandle: any, InTagContainer: any): boolean
---@field GetAllActivityContexts fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent): any
---@field GetIsOwnerActive fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent): boolean
---@field GetSmartObjectSlotHandles fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent, OutHandles: any): boolean
---@field GetTotalSlots fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent): integer
---@field MarkSlotAsClaimed fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent, Slot: any, UserActor: any): any
---@field MarkSlotAsFree fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent, ClaimHandle: any): boolean
---@field OnRep_ActivityContexts fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent)
---@field RegisterSmartObjectDefinitionToSubsystem fun(self: TG.Script_VallhundGame_OL_SmartObjectComponent, InDefinition: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SmartObjectDefinition
---@class TG.Script_VallhundGame_OL_SmartObjectDefinition
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SmartObjectSubsystem
---@class TG.Script_VallhundGame_OL_SmartObjectSubsystem
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SpawnBlockingVolume
---@class TG.Script_VallhundGame_OL_SpawnBlockingVolume
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SpawnBlockingVolumeWorldSubsystem
---@class TG.Script_VallhundGame_OL_SpawnBlockingVolumeWorldSubsystem
---@field SpawnBlockingVolumes any
---@field IsLocationBlockedForSpawning fun(self: TG.Script_VallhundGame_OL_SpawnBlockingVolumeWorldSubsystem, Location: any): boolean
---@field RegisterSpawnBlockingVolume fun(self: TG.Script_VallhundGame_OL_SpawnBlockingVolumeWorldSubsystem, Volume: TG.Script_VallhundGame_OL_SpawnBlockingVolume)
---@field UnregisterSpawnBlockingVolume fun(self: TG.Script_VallhundGame_OL_SpawnBlockingVolumeWorldSubsystem, Volume: TG.Script_VallhundGame_OL_SpawnBlockingVolume)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SpawnCondition_IsNotInBlockingVolume
---@class TG.Script_VallhundGame_OL_SpawnCondition_IsNotInBlockingVolume: TG.Script_OLDynamicSpawning_OL_SpawnCondition
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SpawnCondition_MinDistanceFromPlayers
---@class TG.Script_VallhundGame_OL_SpawnCondition_MinDistanceFromPlayers: TG.Script_OLDynamicSpawning_OL_SpawnCondition
---@field MinDistanceFromPlayers number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SpawnCondition_SpawnBounds
---@class TG.Script_VallhundGame_OL_SpawnCondition_SpawnBounds: TG.Script_OLDynamicSpawning_OL_SpawnCondition
---@field SpawnBoundsRadius number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SpawnPlayerCharacter_Task
---@class TG.Script_VallhundGame_OL_SpawnPlayerCharacter_Task: TG.Script_OLTasks_OL_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SpawnPointComponent_SaveLoadHandler
---@class TG.Script_VallhundGame_OL_SpawnPointComponent_SaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SplineActorProxy
---@class TG.Script_VallhundGame_OL_SplineActorProxy
---@field PathVersion integer
---@field ReplicatedPathPoints any
---@field SplineComponent any
---@field OnRep_PathPoints fun(self: TG.Script_VallhundGame_OL_SplineActorProxy)
---@field Server_BuildPath fun(self: TG.Script_VallhundGame_OL_SplineActorProxy, ForCharacter: any, Goal: any)
---@field Server_SetPathPoints fun(self: TG.Script_VallhundGame_OL_SplineActorProxy, InPointsWorld: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_SprygGnomeCharacterMovementComponent
---@class TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent: TG.Script_VallhundGame_OL_BaseCharacterMovementComponent
---@field CurrentParachuteWind any
---@field CurrentSwimStreamVelocity any
---@field InputMappingContextCamera any
---@field InputMappingContextClimbing any
---@field InputMappingContextExternal any
---@field InputMappingContextFlight any
---@field InputMappingContextParachute any
---@field InputMappingContextSlide any
---@field InputMappingContextWalking any
---@field IsZiplineAccelerating boolean
---@field IsZiplineBraking boolean
---@field IsZiplineClimbing boolean
---@field MaxZiplineSpeed number
---@field OnSwimImmersionUpdated any
---@field OnZiplineRopeChange any
---@field OnZiplineSnap any
---@field PhysClimbingDelegate any
---@field PhysExternalDelegate any
---@field PhysFlightDelegate any
---@field PhysSlideDelegate any
---@field SwimStreamVelocityExp number
---@field SwimStreamVelocityRate number
---@field TargetSwimStreamVelocity any
---@field VallhundAbilitySystemComponent TG.Script_VallhundGame_VallhundAbilitySystemComponent
---@field WantsToClimb boolean
---@field WantsToClimbDash boolean
---@field WantsToFly boolean
---@field WantsToSlowWalk boolean
---@field WantsToSprint boolean
---@field WaterNormal any
---@field ZiplineClimbAcceleration number
---@field ZiplineClimbSpeed number
---@field ZiplineDefaultAcceleration number
---@field ZiplineEnd any
---@field ZiplineEndTolerance number
---@field ZiplineIncreasedAccelerationDown number
---@field ZiplineIncreasedAccelerationUp number
---@field ZiplineInputDirection any
---@field ZiplineMinimumAcceleration number
---@field ZiplineMinimumBrakeRate number
---@field ZiplineSpeed number
---@field ZiplineSpeedRelativeBrakeRate number
---@field ZiplineStart any
---@field ZiplineVerticalOffset number
---@field ZiplineYawRotationRate number
---@field ZiplineYawRotationRateClimbing number
---@field AddMappingContextNoOptions fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, IMC: any, Priority: integer)
---@field AlignVelocityWithZipline fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field DoAdjustFloorHeight fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field DoApplyRootMotionToVelocity fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, DeltaTime: number)
---@field DoFindFloor fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, CapsuleLocation: any, OutFloorResult: any, bCanUseCachedLocation: boolean)
---@field DoHandleImpact fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, Hit: any, TimeSlice: number, MoveDelta: any)
---@field DoMoveAlongFloor fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, InVelocity: any, DeltaSeconds: number)
---@field DoMoveComponent fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, SceneComponent: any, Delta: any, NewRotation: any, Sweep: boolean)
---@field DoRestorePreAdditiveRootMotionVelocity fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field DoSafeMoveUpdatedComponent fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, Delta: any, NewRotation: any, Sweep: boolean, OutHit: any)
---@field DoSlideAlongSurface fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, Delta: any, Time: number, Normal: any, Hit: any, HandleImpact: boolean)
---@field DoStartFalling fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, Iterations: integer, remainingTime: number, timeTick: number, Delta: any, subLoc: any)
---@field EndExternalMovement fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field EndSlide fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field GetCurrentLocationOnZipline fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): any
---@field GetDirectionAlongZipline fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): any
---@field GetDirectionToOtherEndOfZipline fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): any
---@field GetIsCloserToStartOfZiplineRope fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): boolean
---@field GetIsZiplineAccelerating fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): boolean
---@field GetIsZiplineBraking fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): boolean
---@field GetIsZiplineClimbing fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): boolean
---@field GetMaxClimbingSpeed fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): number
---@field GetMaxFlightAcceleration fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): number
---@field GetMaxFlightSpeed fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): number
---@field GetMaxWalkingSpeed fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, MoveSpeedMultiplier: number): number
---@field GetShouldSprint fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): boolean
---@field GetSwimImmersionDepth fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): number
---@field GetZiplineSpeedAbsolute fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): number
---@field GetZiplineSpeedNormalized fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): number
---@field IsExternalMovement fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): boolean
---@field IsInFlight fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): boolean
---@field IsParachuting fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): boolean
---@field IsSliding fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): boolean
---@field IsZiplining fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): boolean
---@field OnMovementUpdated fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, DeltaSeconds: number, OldLocation: any, OldVelocity: any)
---@field ReceiveSetupInput fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, EnhancedInputComponent: any)
---@field RedirectVelocityToZipline fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field RemoveMappingContext fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, IMC: any)
---@field ServerSetCrouch fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, WantTo: boolean)
---@field ServerSetSprint fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, WantTo: boolean)
---@field ServerSetWalk fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, WantTo: boolean)
---@field SetMaxClimbingSpeedAndAcceleration fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, NewSpeed: number, NewAcceleration: number)
---@field SetMaxFlightAcceleration fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, NewAcceleration: number)
---@field SetMaxFlightSpeed fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, NewSpeed: number)
---@field SetMaxSlideSpeedAndAcceleration fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, NewMaxSpeed: number, NewMaxAcceleration: number)
---@field SetMaxSprintSpeedAndAcceleration fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, NewSpeed: number, NewAcceleration: number)
---@field SetMaxWalkSpeedAndAcceleration fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, NewSpeed: number, NewAcceleration: number)
---@field SetSwimFluidFriction fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, NewFriction: number)
---@field SetSwimImmersionDepth fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, NewDepth: number)
---@field SetWantToClimb fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, WantTo: boolean)
---@field SetWantToFlyFalse fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, ResetRotation: boolean)
---@field SetWantToFlyTrue fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field SetWantToSprint fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, WantTo: boolean)
---@field SetWantToWalk fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, WantTo: boolean)
---@field SnapToZiplineLocation fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field SnapToZiplineRotation fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field StartCrouch fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field StartExternalMovement fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field StartParachuting fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field StartSlide fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field StartZiplining fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent, Start: any, End: any)
---@field StopCrouch fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field StopParachuting fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field StopZiplining fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
---@field TryGetNextZipline fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent): boolean
---@field UpdateZiplineInputDirection fun(self: TG.Script_VallhundGame_OL_SprygGnomeCharacterMovementComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StabilityComponentBase
---@class TG.Script_VallhundGame_OL_StabilityComponentBase
---@field SupportGeometryComponents any
---@field CanTransmitSupport fun(self: TG.Script_VallhundGame_OL_StabilityComponentBase): boolean
---@field CreateStabilityIdentity fun(self: TG.Script_VallhundGame_OL_StabilityComponentBase): any
---@field FillSupportGeometry fun(self: TG.Script_VallhundGame_OL_StabilityComponentBase, Input: TG.Script_VallhundGame_OL_StructureSupportInput)
---@field GetLevelSupportBounds fun(self: TG.Script_VallhundGame_OL_StabilityComponentBase, Level: any): any
---@field InvalidateSupportGeometry fun(self: TG.Script_VallhundGame_OL_StabilityComponentBase)
---@field IsSelectedSupportGeometry fun(self: TG.Script_VallhundGame_OL_StabilityComponentBase, Component: any): boolean
---@field OnStabilityGeometryChanged fun(self: TG.Script_VallhundGame_OL_StabilityComponentBase)
---@field RefreshGeometryObservers fun(self: TG.Script_VallhundGame_OL_StabilityComponentBase)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StartAISpawning_Task
---@class TG.Script_VallhundGame_OL_StartAISpawning_Task: TG.Script_OLTasks_OL_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StartCustomization_Task
---@class TG.Script_VallhundGame_OL_StartCustomization_Task: TG.Script_OLTasks_OL_Task
---@field OnPossessedPawnChanged fun(self: TG.Script_VallhundGame_OL_StartCustomization_Task, OldPawn: any, NewPawn: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StartPointActor
---@class TG.Script_VallhundGame_OL_StartPointActor
---@field SceneRootComponent any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StartupJob
---@class TG.Script_VallhundGame_OL_StartupJob
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StatPrimaryDataAsset
---@class TG.Script_VallhundGame_OL_StatPrimaryDataAsset: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field Description any
---@field DisplayName any
---@field StatTag any
---@field Thumbnail any
---@field GetStatDataAssetFromTag fun(self: TG.Script_VallhundGame_OL_StatPrimaryDataAsset, StatTag: any): TG.Script_VallhundGame_OL_StatPrimaryDataAsset
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StateTreeComponent
---@class TG.Script_VallhundGame_OL_StateTreeComponent
---@field bAllowStateTreeExecution boolean
---@field CanRunBrain fun(self: TG.Script_VallhundGame_OL_StateTreeComponent): boolean
---@field PauseLogic fun(self: TG.Script_VallhundGame_OL_StateTreeComponent, Reason: string)
---@field RunStateTree fun(self: TG.Script_VallhundGame_OL_StateTreeComponent)
---@field StopStateTree fun(self: TG.Script_VallhundGame_OL_StateTreeComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StateTreeFunctionLibrary
---@class TG.Script_VallhundGame_OL_StateTreeFunctionLibrary
---@field GetStateName fun(self: TG.Script_VallhundGame_OL_StateTreeFunctionLibrary, TransitionResult: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StateTreeSchema
---@class TG.Script_VallhundGame_OL_StateTreeSchema
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StateTreeTaskBlueprintBase
---@class TG.Script_VallhundGame_OL_StateTreeTaskBlueprintBase
---@field TickInterval any
---@field IsStateTreeSetupValid fun(self: TG.Script_VallhundGame_OL_StateTreeTaskBlueprintBase, ErrorMsg: string): boolean
---@field SendEventWithTag_Safe fun(self: TG.Script_VallhundGame_OL_StateTreeTaskBlueprintBase, EventTag: any)
---@field SendEvent_Safe fun(self: TG.Script_VallhundGame_OL_StateTreeTaskBlueprintBase, Event: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StateTree_FindSlotEntranceLocation
---@class TG.Script_VallhundGame_OL_StateTree_FindSlotEntranceLocation
---@field SelectMethod integer
---@field bCheckEntranceLocationOverlap boolean
---@field bCheckSlotLocationOverlap boolean
---@field bCheckTransitionTrajectory boolean
---@field bUseSlotLocationAsFallbackCandidate boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StateTree_FindSlotEntranceLocation_InstanceData
---@class TG.Script_VallhundGame_OL_StateTree_FindSlotEntranceLocation_InstanceData
---@field EntranceTags any
---@field EntranceTransform any
---@field LocationType integer
---@field ProjectNavigationLocation boolean
---@field ReferenceSlot any
---@field TraceGroundLocation boolean
---@field UserActor any
---@field ValidationFilter any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StaticMeshActor
---@class TG.Script_VallhundGame_OL_StaticMeshActor
---@field GridInstanceComponent TG.Script_OLGridQuery_OL_GridInstanceComponent
---@field RegisterToGrid boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StaticMeshActorSettings
---@class TG.Script_VallhundGame_OL_StaticMeshActorSettings
---@field AllowInteractionFocus boolean
---@field ColorTintDark any
---@field ColorTintLight any
---@field DrawDistance number
---@field FrostLocalValue number
---@field FrostTileX number
---@field FrostTileY number
---@field HighlightIntensity number
---@field InstanceEndCullDistance number
---@field InstanceStartCullDistance number
---@field IsShadowCasting boolean
---@field SortTriangles integer
---@field UseWorldPositionSettingsOnCPD boolean
---@field WorldPositionOffsetDisableDistance number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StaticMeshComponent
---@class TG.Script_VallhundGame_OL_StaticMeshComponent
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StaticMeshFunctionLibrary
---@class TG.Script_VallhundGame_OL_StaticMeshFunctionLibrary
---@field ApplyStaticMeshActorSettings fun(self: TG.Script_VallhundGame_OL_StaticMeshFunctionLibrary, StaticMesh: any, StaticMeshComponent: any, ApplyCollisionProfile: boolean)
---@field CopyBodyInstanceToComponent fun(self: TG.Script_VallhundGame_OL_StaticMeshFunctionLibrary, TargetMeshComponent: any, SourceBodyInstance: any)
---@field GetAllowInteractionFocus fun(self: TG.Script_VallhundGame_OL_StaticMeshFunctionLibrary, StaticMesh: any): boolean
---@field GetAssetPhysicalMaterial fun(self: TG.Script_VallhundGame_OL_StaticMeshFunctionLibrary, Mesh: any): any
---@field GetBodyInstance fun(self: TG.Script_VallhundGame_OL_StaticMeshFunctionLibrary, StaticMesh: any, OutBodyInstance: any): boolean
---@field GetCollisionProfileName fun(self: TG.Script_VallhundGame_OL_StaticMeshFunctionLibrary, StaticMesh: any): any
---@field GetGenerateMeshDistanceField fun(self: TG.Script_VallhundGame_OL_StaticMeshFunctionLibrary, StaticMesh: any): boolean
---@field IsUsingCustomCollisionProfile fun(self: TG.Script_VallhundGame_OL_StaticMeshFunctionLibrary, StaticMesh: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StaticMeshMixinLibrary
---@class TG.Script_VallhundGame_OL_StaticMeshMixinLibrary
---@field CreateBodySetup fun(self: TG.Script_VallhundGame_OL_StaticMeshMixinLibrary, Self: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StaticMeshSocketComponent
---@class TG.Script_VallhundGame_OL_StaticMeshSocketComponent
---@field OnCollisionChanged any
---@field RequestedMesh any
---@field SocketTags any
---@field TypeTags any
---@field ApplySocketState fun(self: TG.Script_VallhundGame_OL_StaticMeshSocketComponent, NewState: TG.Script_VallhundGame_MeshSocketState)
---@field InitializeSocket fun(self: TG.Script_VallhundGame_OL_StaticMeshSocketComponent, NewState: TG.Script_VallhundGame_MeshSocketState, InSocketTags: any)
---@field IsSocketSet fun(self: TG.Script_VallhundGame_OL_StaticMeshSocketComponent): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StreamPathfindingPass
---@class TG.Script_VallhundGame_OL_StreamPathfindingPass
---@field DistanceBetweenPoints number
---@field LastPointSearchDistanceMultiplier number
---@field MaxEmergencyJumpAngle number
---@field SearchDistance number
---@field WaterAttribute any
---@field WaterAttributeThreshold number
---@field WaterCutoffDepth number
---@field WaterDetectionMode integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StructureAsset
---@class TG.Script_VallhundGame_OL_StructureAsset
---@field FoundationFootprint any
---@field GroundReferenceZ number
---@field LocalBounds any
---@field Records any
---@field TemplateVersion integer
---@field ValidateRecords fun(self: TG.Script_VallhundGame_OL_StructureAsset, Errors: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StructureGridActor
---@class TG.Script_VallhundGame_OL_StructureGridActor
---@field AuthoredActorTransform any
---@field ChunkSaveOwner TG.Script_VallhundGame_OL_StructureGridActor
---@field ChunkSerial integer
---@field PlacementId any
---@field QuarantinedInlineRecords any
---@field RealizedTemplateVersion integer
---@field StructureRecords TG.Script_VallhundGame_StructureRecordArray
---@field SupportVisuals TG.Script_VallhundGame_StructureSupportVisualArray
---@field Template any
---@field TemplateInstanceId any
---@field UnloadedChunkRecords any
---@field bAuthoredRecordsRebased boolean
---@field bChunkReady boolean
---@field bIsPrimaryGridActor boolean
---@field bIsRuntimeChunk boolean
---@field AddStructureRecord fun(self: TG.Script_VallhundGame_OL_StructureGridActor, AssetId: any, Transform: any, ArtMeshOverrideType: any, CompoundId: any, bGrounded: boolean, bGroundedOnActor: boolean, ParentStructureId: TG.Script_VallhundGame_StructureId, SocketTag: any): TG.Script_VallhundGame_StructureId
---@field AuthorRecord fun(self: TG.Script_VallhundGame_OL_StructureGridActor, AssetId: any, Transform: any, ArtMeshOverrideType: any, CompoundId: any, ParentStructureId: TG.Script_VallhundGame_StructureId, SocketTag: any): TG.Script_VallhundGame_StructureId
---@field ClearEditorPreviewComponents fun(self: TG.Script_VallhundGame_OL_StructureGridActor)
---@field CopyStructureSupportVisual fun(self: TG.Script_VallhundGame_OL_StructureGridActor, StructureId: TG.Script_VallhundGame_StructureId)
---@field CreateStructureMeshLayerComponent fun(self: TG.Script_VallhundGame_OL_StructureGridActor, Mesh: any): any
---@field FindStructureRecord fun(self: TG.Script_VallhundGame_OL_StructureGridActor, StructureId: TG.Script_VallhundGame_StructureId, OutRecord: TG.Script_VallhundGame_StructureRecord): boolean
---@field FinishLegacyRecordsSave fun(self: TG.Script_VallhundGame_OL_StructureGridActor)
---@field GetActiveStructureSupportVisual fun(self: TG.Script_VallhundGame_OL_StructureGridActor, StructureId: TG.Script_VallhundGame_StructureId, Support: number, LocalStartTime: number): boolean
---@field GetAuthoredRecordWorldTransform fun(self: TG.Script_VallhundGame_OL_StructureGridActor, Transform: any): any
---@field GetEditorRecords fun(self: TG.Script_VallhundGame_OL_StructureGridActor): any
---@field GetEstimatedRecordBytes fun(self: TG.Script_VallhundGame_OL_StructureGridActor): integer
---@field GetStructureRecordCount fun(self: TG.Script_VallhundGame_OL_StructureGridActor): integer
---@field GetStructureRecords fun(self: TG.Script_VallhundGame_OL_StructureGridActor): any
---@field HasReceivedInitialRecords fun(self: TG.Script_VallhundGame_OL_StructureGridActor): boolean
---@field HasTemplate fun(self: TG.Script_VallhundGame_OL_StructureGridActor): boolean
---@field InitializeStructureInstanceMaterials fun(self: TG.Script_VallhundGame_OL_StructureGridActor, Component: any): boolean
---@field InitializeTemplate fun(self: TG.Script_VallhundGame_OL_StructureGridActor)
---@field IsCurrentRecordOwner fun(self: TG.Script_VallhundGame_OL_StructureGridActor, ID: TG.Script_VallhundGame_StructureId): boolean
---@field MarkAllRecordsDirty fun(self: TG.Script_VallhundGame_OL_StructureGridActor)
---@field PrepareLegacyRecordsForSave fun(self: TG.Script_VallhundGame_OL_StructureGridActor)
---@field PublishStructureSupportVisual fun(self: TG.Script_VallhundGame_OL_StructureGridActor, StructureId: TG.Script_VallhundGame_StructureId, Support: number)
---@field ReassignAuthoredRecordIds fun(self: TG.Script_VallhundGame_OL_StructureGridActor)
---@field RebaseAuthoredRecords fun(self: TG.Script_VallhundGame_OL_StructureGridActor)
---@field ReceiveClassifyAuthoredGrounding fun(self: TG.Script_VallhundGame_OL_StructureGridActor, Record: TG.Script_VallhundGame_StructureRecord): boolean
---@field ReceiveRebuildStructureInstances fun(self: TG.Script_VallhundGame_OL_StructureGridActor)
---@field ReceiveResolveTemplateVisual fun(self: TG.Script_VallhundGame_OL_StructureGridActor, Record: TG.Script_VallhundGame_StructureRecord, Records: any, Mesh: any, Transform: any): boolean
---@field ReceiveStructureRecordAdded fun(self: TG.Script_VallhundGame_OL_StructureGridActor, Record: TG.Script_VallhundGame_StructureRecord)
---@field ReceiveStructureRecordRemoved fun(self: TG.Script_VallhundGame_OL_StructureGridActor, Record: TG.Script_VallhundGame_StructureRecord)
---@field ReceiveStructureSupportVisualChanged fun(self: TG.Script_VallhundGame_OL_StructureGridActor, StructureId: TG.Script_VallhundGame_StructureId)
---@field RefreshChunkRelevance fun(self: TG.Script_VallhundGame_OL_StructureGridActor)
---@field RemoveStructureRecord fun(self: TG.Script_VallhundGame_OL_StructureGridActor, StructureId: TG.Script_VallhundGame_StructureId): boolean
---@field RepairInvalidRecordIds fun(self: TG.Script_VallhundGame_OL_StructureGridActor)
---@field SetComponentAffectsNavigation fun(self: TG.Script_VallhundGame_OL_StructureGridActor, Component: any, bCanAffect: boolean)
---@field SetRecordGrounding fun(self: TG.Script_VallhundGame_OL_StructureGridActor, StructureId: TG.Script_VallhundGame_StructureId, bGrounded: boolean, bGroundedOnActor: boolean)
---@field WriteStructureInstanceVisuals fun(self: TG.Script_VallhundGame_OL_StructureGridActor, Component: any, InstanceIndex: integer, Highlight: number, Support: number, LocalStartTime: number, bActive: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StructureGridSettings
---@class TG.Script_VallhundGame_OL_StructureGridSettings
---@field GridActorClass any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StructureInstanceSnapshot
---@class TG.Script_VallhundGame_OL_StructureInstanceSnapshot
---@field LastFlushedAt integer
---@field Mode integer
---@field Records any
---@field TemplateAsset any
---@field TemplateVersion integer
---@field WorldTransform any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StructureInstanceSubsystem
---@class TG.Script_VallhundGame_OL_StructureInstanceSubsystem
---@field AllocationHighWatermark TG.Script_VallhundGame_StructureId
---@field Instances any
---@field LiveInstances any
---@field PlayerRecords any
---@field SchemaVersion integer
---@field DumpInstanceRegistry fun(self: TG.Script_VallhundGame_OL_StructureInstanceSubsystem)
---@field FlushModifiedInstances fun(self: TG.Script_VallhundGame_OL_StructureInstanceSubsystem)
---@field HasUnresolvedTemplates fun(self: TG.Script_VallhundGame_OL_StructureInstanceSubsystem): boolean
---@field IsApplyingRecords fun(self: TG.Script_VallhundGame_OL_StructureInstanceSubsystem): boolean
---@field RealizeStructure fun(self: TG.Script_VallhundGame_OL_StructureInstanceSubsystem, Asset: TG.Script_VallhundGame_OL_StructureAsset, Transform: any, InstanceId: any, Mode: integer, LevelOwner: TG.Script_VallhundGame_OL_StructureGridActor, CreatedIds: any): boolean
---@field RestoreInstancesFromSave fun(self: TG.Script_VallhundGame_OL_StructureInstanceSubsystem)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StructureSupportGraph
---@class TG.Script_VallhundGame_OL_StructureSupportGraph
---@field Advance fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph, BudgetMilliseconds: number)
---@field FindRecordsInBounds fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph, Bounds: any): any
---@field GetContactCount fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph): integer
---@field GetNeighborLocations fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph, ID: integer): any
---@field GetRecordCount fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph): integer
---@field GetSupportChain fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph, ID: integer): any
---@field HasPendingSupportWork fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph): boolean
---@field HasPendingWork fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph): boolean
---@field IsReceiverPending fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph, ID: integer): boolean
---@field RemoveRecord fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph, ID: integer)
---@field ResetGraph fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph)
---@field TakeResults fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph, MaxResults: integer): any
---@field UpdateRecord fun(self: TG.Script_VallhundGame_OL_StructureSupportGraph, Input: TG.Script_VallhundGame_OL_StructureSupportInput)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StructureSupportInput
---@class TG.Script_VallhundGame_OL_StructureSupportInput
---@field ActorGeometry any
---@field BodyBounds any
---@field BodyTransform any
---@field HorizontalLoss number
---@field ID integer
---@field Location any
---@field MaxSupport number
---@field MinSupport number
---@field ParentID integer
---@field Sockets any
---@field SupportMesh any
---@field SupportQueryBounds any
---@field VerticalLoss number
---@field bCanCollapse boolean
---@field bGrounded boolean
---@field bHasBody boolean
---@field bProvidesFullSupport boolean
---@field bReady boolean
---@field bRequireObservedSupport boolean
---@field bTransmitsSupport boolean
---@field bUseAttachmentPoints boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_StructureSupportResult
---@class TG.Script_VallhundGame_OL_StructureSupportResult
---@field ID integer
---@field Location any
---@field MaxSupport number
---@field MinSupport number
---@field Support number
---@field bFailing boolean
---@field bGrounded boolean
---@field bHasObservedSupport boolean
---@field bReady boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TabButtonInterface
---@class TG.Script_VallhundGame_OL_TabButtonInterface
---@field SetTabLabelInfo fun(self: TG.Script_VallhundGame_OL_TabButtonInterface, TabDescriptor: TG.Script_VallhundGame_OL_TabDescriptor)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TabDescriptor
---@class TG.Script_VallhundGame_OL_TabDescriptor
---@field CreatedTabContentWidget any
---@field IconBrush any
---@field TabButtonType any
---@field TabContentType any
---@field TabId any
---@field TabText any
---@field bHidden boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TabListWidgetBase
---@class TG.Script_VallhundGame_OL_TabListWidgetBase
---@field OnTabContentCreated any
---@field PendingTabLabelInfoMap any
---@field PreregisteredTabInfoArray any
---@field GetPreregisteredTabInfo fun(self: TG.Script_VallhundGame_OL_TabListWidgetBase, TabNameID: any, OutTabInfo: TG.Script_VallhundGame_OL_TabDescriptor): boolean
---@field GetVisibleTabCount fun(self: TG.Script_VallhundGame_OL_TabListWidgetBase): integer
---@field IsFirstTabActive fun(self: TG.Script_VallhundGame_OL_TabListWidgetBase): boolean
---@field IsLastTabActive fun(self: TG.Script_VallhundGame_OL_TabListWidgetBase): boolean
---@field IsTabVisible fun(self: TG.Script_VallhundGame_OL_TabListWidgetBase, TabId: any): boolean
---@field K2_SetupTab fun(self: TG.Script_VallhundGame_OL_TabListWidgetBase, TabId: any, TabButton: any)
---@field RegisterDynamicTab fun(self: TG.Script_VallhundGame_OL_TabListWidgetBase, TabDescriptor: TG.Script_VallhundGame_OL_TabDescriptor): boolean
---@field SetTabHiddenState fun(self: TG.Script_VallhundGame_OL_TabListWidgetBase, TabNameID: any, bHidden: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TeleportToCheat
---@class TG.Script_VallhundGame_OL_TeleportToCheat: TG.Script_OLDeveloperConsole_OL_ConsoleCheat
---@field Run fun(self: TG.Script_VallhundGame_OL_TeleportToCheat, Context: TG.Script_OLDeveloperConsole_OL_ConsoleExecution, PlayerName: string)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TheatricalStagingProperties
---@class TG.Script_VallhundGame_OL_TheatricalStagingProperties
---@field AddToMaskDistanceAmount number
---@field BacgroundRemovalAMount number
---@field BackStagingColor any
---@field BackgroundColor any
---@field BackgroundDistanceMultiplier number
---@field BackgroundSubtractDistanceMultiplier number
---@field Darken number
---@field DarkenBackground number
---@field Distance number
---@field DistanceMaskAlpha number
---@field DistancePower number
---@field FinalMask number
---@field MaxDistanceDarkClamp number
---@field MultiplyMaskDistanceAmount number
---@field PowBackgroundDark number
---@field TheatricalStagingMaterial any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TilePath
---@class TG.Script_VallhundGame_OL_TilePath
---@field TargetTile TG.Script_VallhundGame_VallhundTile
---@field TileOrder any
---@field TilesToVectorMap any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TilePathResult
---@class TG.Script_VallhundGame_OL_TilePathResult
---@field IsCompletePath boolean
---@field StartTile TG.Script_VallhundGame_VallhundTile
---@field TargetTile TG.Script_VallhundGame_VallhundTile
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TimeOfDaySubsystemActor_SaveLoadHandler
---@class TG.Script_VallhundGame_OL_TimeOfDaySubsystemActor_SaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TimedAttributeEffectContract
---@class TG.Script_VallhundGame_OL_TimedAttributeEffectContract
---@field Validate fun(self: TG.Script_VallhundGame_OL_TimedAttributeEffectContract, Effect: any): integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_ToggleVisLoggerRecordingCheat
---@class TG.Script_VallhundGame_OL_ToggleVisLoggerRecordingCheat: TG.Script_OLDeveloperConsole_OL_ConsoleCheat
---@field ReadRecording fun(self: TG.Script_VallhundGame_OL_ToggleVisLoggerRecordingCheat, Context: TG.Script_OLDeveloperConsole_OL_ConsoleStateContext)
---@field Run fun(self: TG.Script_VallhundGame_OL_ToggleVisLoggerRecordingCheat, Context: TG.Script_OLDeveloperConsole_OL_ConsoleExecution, ShouldRecord: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TraitBase
---@class TG.Script_VallhundGame_OL_TraitBase
---@field OnPreSave fun(self: TG.Script_VallhundGame_OL_TraitBase)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TransformScriptMixinLibrary
---@class TG.Script_VallhundGame_OL_TransformScriptMixinLibrary
---@field GetTransformHash fun(self: TG.Script_VallhundGame_OL_TransformScriptMixinLibrary, InTransform: any): integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TravelOptions
---@class TG.Script_VallhundGame_OL_TravelOptions
---@field bFade boolean
---@field bPlaceOnGround boolean
---@field bWaitForPCG boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TriggerCallbackGrantedTags
---@class TG.Script_VallhundGame_OL_TriggerCallbackGrantedTags
local declaration = {}
end

do
--- /Script/VallhundGame.OL_TweenSubsystemBase
---@class TG.Script_VallhundGame_OL_TweenSubsystemBase
local declaration = {}
end

do
--- /Script/VallhundGame.OL_UIComponentBase
---@class TG.Script_VallhundGame_OL_UIComponentBase
---@field BP_OnConstruct fun(self: TG.Script_VallhundGame_OL_UIComponentBase)
---@field BP_OnDestruct fun(self: TG.Script_VallhundGame_OL_UIComponentBase)
---@field BP_OnInitialized fun(self: TG.Script_VallhundGame_OL_UIComponentBase)
---@field BP_OnPreConstruct fun(self: TG.Script_VallhundGame_OL_UIComponentBase, bIsDesignTime: boolean)
---@field GetOwningWidget fun(self: TG.Script_VallhundGame_OL_UIComponentBase): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_UIVisibilityComponent
---@class TG.Script_VallhundGame_OL_UIVisibilityComponent
---@field OnUIGameplayTagVisibilityEvent any
---@field OnVisibleUIGameplayTagsChangedEvent any
---@field PlayerVisibleUIGameplayTags any
---@field AddVisibleUIGameplayTag fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, UIGameplayTag: any)
---@field AddVisibleUIGameplayTags fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, UIGameplayTags: any)
---@field BroadcastVisibleUIGameplayTagEvent fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, UIGameplayTag: any, Visible: boolean)
---@field HasVisibleUIGameplayTag fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, UIGameplayTag: any): boolean
---@field OnQuestActivated fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, QuestTag: any, EffectingPlayer: any)
---@field OnQuestReplicationActorBecameAvailable fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, ReplicationActor: TG.Script_SaltyQuestEditorRuntime_OL_QuestReplicationActor)
---@field OnRep_PlayerVisibleUIGameplayTags fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, PreviousVisibleUIGameplayTags: any)
---@field OnUnlockedLoreEntriesChanged fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent)
---@field RemoveVisibleUIGameplayTag fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, UIGameplayTag: any)
---@field RemoveVisibleUIGameplayTags fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, UIGameplayTags: any)
---@field ServerAddVisibleUIGameplayTag fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, UIGameplayTag: any)
---@field ServerAddVisibleUIGameplayTags fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, UIGameplayTags: any)
---@field ServerRemoveVisibleUIGameplayTag fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, UIGameplayTag: any)
---@field ServerRemoveVisibleUIGameplayTags fun(self: TG.Script_VallhundGame_OL_UIVisibilityComponent, UIGameplayTags: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_UIVisibilityComponentSaveHandler
---@class TG.Script_VallhundGame_OL_UIVisibilityComponentSaveHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_UObjectMixinLibrary
---@class TG.Script_VallhundGame_OL_UObjectMixinLibrary
---@field ChangeOuter fun(self: TG.Script_VallhundGame_OL_UObjectMixinLibrary, InObject: any, NewOuter: any)
---@field MarkAsGarbage fun(self: TG.Script_VallhundGame_OL_UObjectMixinLibrary, InObject: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_UseActivityDefinitionStateTree
---@class TG.Script_VallhundGame_OL_UseActivityDefinitionStateTree
---@field AbortContext any
---@field ActivityContext any
---@field ClaimedHandle any
---@field OnFailed any
---@field OnFinished any
---@field OnSucceeded any
---@field TaskDefinitionContext TG.Script_VallhundGame_ActivityDefinitionContext
---@field RequestAbort fun(self: TG.Script_VallhundGame_OL_UseActivityDefinitionStateTree)
---@field UseActivityDefinitionStateTree fun(self: TG.Script_VallhundGame_OL_UseActivityDefinitionStateTree, Controller: any, ClaimHandle: any, InActivityDefinitionClass: any, ClaimPriority: integer): TG.Script_VallhundGame_OL_UseActivityDefinitionStateTree
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VaesenAvatarRepresentation
---@class TG.Script_VallhundGame_OL_VaesenAvatarRepresentation
---@field Avatar any
---@field IdentityRuntime any
---@field OnAvatarReady any
---@field OnReleased any
---@field Provider any
---@field SpawnRequest TG.Script_VallhundGame_CharacterSpawnRequest
---@field GetAvatar fun(self: TG.Script_VallhundGame_OL_VaesenAvatarRepresentation): any
---@field GetExpectedPlacement fun(self: TG.Script_VallhundGame_OL_VaesenAvatarRepresentation): integer
---@field GetIdentityRuntime fun(self: TG.Script_VallhundGame_OL_VaesenAvatarRepresentation): TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field GetProvider fun(self: TG.Script_VallhundGame_OL_VaesenAvatarRepresentation): any
---@field GetRequestedSpawnTransform fun(self: TG.Script_VallhundGame_OL_VaesenAvatarRepresentation): any
---@field IsPending fun(self: TG.Script_VallhundGame_OL_VaesenAvatarRepresentation): boolean
---@field IsReady fun(self: TG.Script_VallhundGame_OL_VaesenAvatarRepresentation): boolean
---@field IsReleased fun(self: TG.Script_VallhundGame_OL_VaesenAvatarRepresentation): boolean
---@field Release fun(self: TG.Script_VallhundGame_OL_VaesenAvatarRepresentation, bDestroyAvatar: boolean)
---@field TryGetRecoveryAnchor fun(self: TG.Script_VallhundGame_OL_VaesenAvatarRepresentation, OutTransform: any): boolean
---@field TryRecoverAvatar fun(self: TG.Script_VallhundGame_OL_VaesenAvatarRepresentation, ExpectedAvatar: any, ExpectedAnchor: any, NavigationLocation: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VaesenIdentityCollection
---@class TG.Script_VallhundGame_OL_VaesenIdentityCollection
---@field AuthoredVaesenIdentityList any
---@field GnomeIdentityList any
---@field IdentityDataPath any
---@field RandomizedVaesenIdentityList any
---@field GatherIdentities fun(self: TG.Script_VallhundGame_OL_VaesenIdentityCollection)
---@field GetAllIdentityNames fun(self: TG.Script_VallhundGame_OL_VaesenIdentityCollection): any
---@field GetIdentityObject fun(self: TG.Script_VallhundGame_OL_VaesenIdentityCollection, InDescription: TG.Script_VallhundGame_OL_VaesenIdentityDescription): TG.Script_VallhundGame_OL_BaseVaesenIdentityData
---@field GetRandomGnomeIdentity fun(self: TG.Script_VallhundGame_OL_VaesenIdentityCollection): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VaesenIdentityComponent
---@class TG.Script_VallhundGame_OL_VaesenIdentityComponent: TG.Script_VallhundGame_OL_CharacterActorComponent
---@field AvatarRepresentation TG.Script_VallhundGame_OL_VaesenAvatarRepresentation
---@field CharacterIdentity TG.Script_VallhundGame_OL_VaesenIdentityDescription
---@field IdentityRuntime TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field OnIdentityRuntimeChanged any
---@field bRequiresIdentityForSpawn boolean
---@field GetAttachedIdentityRuntimeData fun(self: TG.Script_VallhundGame_OL_VaesenIdentityComponent): TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field GetIdentityDescription fun(self: TG.Script_VallhundGame_OL_VaesenIdentityComponent): TG.Script_VallhundGame_OL_VaesenIdentityDescription
---@field GetIdentityRuntimeData fun(self: TG.Script_VallhundGame_OL_VaesenIdentityComponent): TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field OnIdentityLibraryChanged fun(self: TG.Script_VallhundGame_OL_VaesenIdentityComponent)
---@field OnIdentityLibraryReady fun(self: TG.Script_VallhundGame_OL_VaesenIdentityComponent)
---@field OnRep_IdentityRuntime fun(self: TG.Script_VallhundGame_OL_VaesenIdentityComponent, PreviousIdentityRuntime: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData)
---@field ReceiveIdentityUpdated fun(self: TG.Script_VallhundGame_OL_VaesenIdentityComponent)
---@field SetIdentity fun(self: TG.Script_VallhundGame_OL_VaesenIdentityComponent, InCharacterIdentity: TG.Script_VallhundGame_OL_VaesenIdentityDescription)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VaesenIdentityDescription
---@class TG.Script_VallhundGame_OL_VaesenIdentityDescription
---@field IdentityName any
---@field IdentityType integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VaesenIdentityLibraryState
---@class TG.Script_VallhundGame_OL_VaesenIdentityLibraryState
---@field IdentityCollection TG.Script_VallhundGame_OL_VaesenIdentityCollection
---@field ObjectReplicationManager TG.Script_OLCommonMultiplayer_OL_ObjectReplicationManager
---@field ReplicatedReadiness TG.Script_VallhundGame_OL_IdentityLibraryReadiness
---@field RuntimeIdentities any
---@field CompleteRestore fun(self: TG.Script_VallhundGame_OL_VaesenIdentityLibraryState)
---@field GetAllValidRuntimeIdentities fun(self: TG.Script_VallhundGame_OL_VaesenIdentityLibraryState, OutRuntimeIdentities: any)
---@field OnRep_IdentityLibraryReady fun(self: TG.Script_VallhundGame_OL_VaesenIdentityLibraryState)
---@field OnRep_RuntimeIdentities fun(self: TG.Script_VallhundGame_OL_VaesenIdentityLibraryState)
---@field PrepareRestoredIdentities fun(self: TG.Script_VallhundGame_OL_VaesenIdentityLibraryState)
---@field ReportRestoreRepair fun(self: TG.Script_VallhundGame_OL_VaesenIdentityLibraryState, Message: string)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VaesenIdentityRuntimeData
---@class TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData: TG.Script_OLPlayerStart_OL_SpawnPointOwner
---@field ActiveAvatarRepresentation TG.Script_VallhundGame_OL_VaesenAvatarRepresentation
---@field CurrentAvatar any
---@field CurrentBedReference TG.Script_OLPersistentReferences_OL_PersistentReference
---@field IdentityDescription TG.Script_VallhundGame_OL_VaesenIdentityDescription
---@field OnAvatarChanged any
---@field OnAvatarDeadChanged any
---@field OnAvatarRepresentationChanged any
---@field OnCurrentBedChanged any
---@field OnDisplayNameChanged any
---@field OnWorldPlacementStateChanged any
---@field PersonalEvents any
---@field SavedWorldLocation TG.Script_VallhundGame_OL_IdentitySavedLocation
---@field VaesenCustomization TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor
---@field VaesenDisplayName any
---@field VaesenGender integer
---@field WorldPlacementState TG.Script_VallhundGame_OL_VaesenWorldPlacementState
---@field FindSavedTransformInCurrentMap fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): any
---@field GetAvatarRepresentation fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): TG.Script_VallhundGame_OL_VaesenAvatarRepresentation
---@field GetBaseVaesenIdentityData fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): TG.Script_VallhundGame_OL_BaseVaesenIdentityData
---@field GetCurrentAvatar fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): any
---@field GetCurrentBedSpawnPoint fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): TG.Script_OLPlayerStart_OL_SpawnPointComponent
---@field GetCurrentWorldLocation fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): any
---@field GetDisplayName fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): any
---@field GetIdentityDescription fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): TG.Script_VallhundGame_OL_VaesenIdentityDescription
---@field GetPersonalEvents fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): any
---@field GetSavedWorldLocation fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): any
---@field GetWorldPlacementState fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): integer
---@field HasPersonalEvent fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData, Event: any): boolean
---@field InitializeWorldPlacement fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData, Placement: integer)
---@field IsPlayerIdentity fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): boolean
---@field NotifyDisplayNameChanged fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData)
---@field OnCurrentAvatarDeadChanged fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData, Character: TG.Script_VallhundGame_OL_CharacterBase, bIsDead: boolean)
---@field OnRep_CurrentBed fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData)
---@field OnRep_Customization fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData)
---@field OnRep_DisplayName fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData)
---@field OnRep_IdentityDescription fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData)
---@field OnRep_WorldPlacementState fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData, PreviousPlacementState: TG.Script_VallhundGame_OL_VaesenWorldPlacementState)
---@field TryBeginAvatarRepresentation fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData, Provider: any, ExpectedPlacement: integer, SpawnTransform: any): TG.Script_VallhundGame_OL_VaesenAvatarRepresentation
---@field TryBeginExistingAvatarRepresentation fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData, Provider: any, ExpectedPlacement: integer, Avatar: any): TG.Script_VallhundGame_OL_VaesenAvatarRepresentation
---@field TryRecordPersonalEvent fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData, Event: any): boolean
---@field TrySetCampsiteSystemPlacementState fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): boolean
---@field TrySetCustomization fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData, Customization: TG.Script_VallhundGame_OL_CharacterCustomizationDescriptor): boolean
---@field TrySetDisplayName fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData, DisplayName: any): boolean
---@field TrySetNoAvatarPlacementState fun(self: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VaesenIdentityRuntimeSaveLoadHandler
---@class TG.Script_VallhundGame_OL_VaesenIdentityRuntimeSaveLoadHandler: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VaesenIdentitySubsystem
---@class TG.Script_VallhundGame_OL_VaesenIdentitySubsystem
---@field DeferredAvatarSpawns any
---@field IdentityCollection TG.Script_VallhundGame_OL_VaesenIdentityCollection
---@field ObservedLibraryState any
---@field OnIdentityInitialized any
---@field OnIdentityLibraryChanged any
---@field OnIdentityLibraryFinalizing any
---@field OnIdentityLibraryReady any
---@field OnIdentityLibraryRestoredFromSave any
---@field OnStartingIdentitiesConstructed any
---@field PlayerPresenceInputs any
---@field SelectedOffers any
---@field SpawnOffers any
---@field CallWhenReady fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, Callback: any)
---@field CancelReadinessCallbacks fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, Listener: any)
---@field ConfirmSelectedPresence fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, Offer: TG.Script_VallhundGame_OL_IdentitySpawnOffer, Revision: integer): boolean
---@field FinalizeIdentityLibrary fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem): boolean
---@field FindPlayerIdentity fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, PlayerState: any): TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field FindVaesenIdentity fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, InDescription: TG.Script_VallhundGame_OL_VaesenIdentityDescription): TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field ForwardIdentityInitialized fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, Runtime: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData)
---@field ForwardLibraryChanged fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem)
---@field ForwardLibraryFinalizing fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem)
---@field ForwardLibraryReady fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem)
---@field ForwardLibraryRestored fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem)
---@field ForwardStartingIdentitiesConstructed fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, NewIdentities: any)
---@field GetAllIdentitiesByType fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, InType: integer): any
---@field GetIdentityCountByType fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, InType: integer): integer
---@field GetIdentityObject fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, InDescription: TG.Script_VallhundGame_OL_VaesenIdentityDescription): TG.Script_VallhundGame_OL_BaseVaesenIdentityData
---@field GetLibraryPhase fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem): integer
---@field GetLibraryState fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem): TG.Script_VallhundGame_OL_VaesenIdentityLibraryState
---@field GetPlayerPresenceInputs fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem): any
---@field GetSpawnOffers fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem): any
---@field GetVaesenIdentity fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, InDescription: TG.Script_VallhundGame_OL_VaesenIdentityDescription): TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field IsReady fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem): boolean
---@field ReevaluateSpawnOffers fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem)
---@field RegisterSpawnOffer fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, Identity: TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData, Provider: any, Description: TG.Script_VallhundGame_OL_IdentitySpawnOfferDescription, BedSpawnPoint: TG.Script_OLPlayerStart_OL_SpawnPointComponent): TG.Script_VallhundGame_OL_IdentitySpawnOffer
---@field ResumePhysicalPresenceInputs fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem)
---@field SetSimulatedPlayerPresence fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, Inputs: any): boolean
---@field StartDeferredAvatarSpawns fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem)
---@field TryGetOrCreatePlayer fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, PlayerState: any, RuntimeClass: any): TG.Script_VallhundGame_OL_VaesenIdentityRuntimeData
---@field UpdateSpawnOffer fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, Offer: TG.Script_VallhundGame_OL_IdentitySpawnOffer, Provider: any, Description: TG.Script_VallhundGame_OL_IdentitySpawnOfferDescription): boolean
---@field UsesSimulatedPresence fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem): boolean
---@field WithdrawSpawnOffer fun(self: TG.Script_VallhundGame_OL_VaesenIdentitySubsystem, Offer: TG.Script_VallhundGame_OL_IdentitySpawnOffer)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VaesenWorldPlacementState
---@class TG.Script_VallhundGame_OL_VaesenWorldPlacementState
---@field Placement integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VectorScriptMixinLibrary
---@class TG.Script_VallhundGame_OL_VectorScriptMixinLibrary
---@field Component fun(self: TG.Script_VallhundGame_OL_VectorScriptMixinLibrary, InVector: any, Index: integer): number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VideoData
---@class TG.Script_VallhundGame_OL_VideoData
---@field Subtitles any
---@field VideoFile any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VideoPlayerWidget
---@class TG.Script_VallhundGame_OL_VideoPlayerWidget: TG.Script_VallhundGame_VallhundActivatableWidget
---@field BP_PlayVideoFromData fun(self: TG.Script_VallhundGame_OL_VideoPlayerWidget, VideoData: any)
---@field OnVideoPlaybackCanceled fun(self: TG.Script_VallhundGame_OL_VideoPlayerWidget)
---@field OnVideoPlaybackFinished fun(self: TG.Script_VallhundGame_OL_VideoPlayerWidget)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VoxelCameraFreezeSubsystem
---@class TG.Script_VallhundGame_OL_VoxelCameraFreezeSubsystem
---@field FreezeVoxelCamera fun(self: TG.Script_VallhundGame_OL_VoxelCameraFreezeSubsystem, bFreeze: boolean)
---@field IsVoxelCameraFrozen fun(self: TG.Script_VallhundGame_OL_VoxelCameraFreezeSubsystem): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VoxelFunctionLibrary
---@class TG.Script_VallhundGame_OL_VoxelFunctionLibrary
---@field GetSeed fun(self: TG.Script_VallhundGame_OL_VoxelFunctionLibrary): any
---@field GetWaterLevel fun(self: TG.Script_VallhundGame_OL_VoxelFunctionLibrary): number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VoxelHeight_WorldMapLayer
---@class TG.Script_VallhundGame_OL_VoxelHeight_WorldMapLayer: TG.Script_VallhundGame_OL_GeneratedWorldMapLayer
---@field StackLayer any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VoxelQueryData
---@class TG.Script_VallhundGame_OL_VoxelQueryData
---@field MetadataToQuery any
---@field StackLayer any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VoxelQueryFunctionLibrary
---@class TG.Script_VallhundGame_OL_VoxelQueryFunctionLibrary
---@field CancelComponentQuerySafe fun(self: TG.Script_VallhundGame_OL_VoxelQueryFunctionLibrary, QueryOwner: any)
---@field GetBiomeLocations fun(self: TG.Script_VallhundGame_OL_VoxelQueryFunctionLibrary, Pawn: any, BiomeName: string): any
---@field GetFloatFromQueryResult fun(self: TG.Script_VallhundGame_OL_VoxelQueryFunctionLibrary, QueryResult: any, VoxelMetadata: any): number
---@field GetMetadataFromQueryResult fun(self: TG.Script_VallhundGame_OL_VoxelQueryFunctionLibrary, QueryResult: any): any
---@field HasPendingComponentQuery fun(self: TG.Script_VallhundGame_OL_VoxelQueryFunctionLibrary, QueryOwner: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VoxelSampleRequest
---@class TG.Script_VallhundGame_OL_VoxelSampleRequest
---@field Settings TG.Script_VallhundGame_OL_VoxelSampleSettings
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VoxelSampleSettings
---@class TG.Script_VallhundGame_OL_VoxelSampleSettings
---@field VoxelQueryData any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VoxelStampAndPCGVolume
---@class TG.Script_VallhundGame_OL_VoxelStampAndPCGVolume
---@field BoxComponent any
---@field SizeX number
---@field SizeY number
---@field SizeZ number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VoxelTask
---@class TG.Script_VallhundGame_OL_VoxelTask: TG.Script_OLTasks_OL_Task
---@field CachedVoxelWorlds any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_VoxelWorldSettings
---@class TG.Script_VallhundGame_OL_VoxelWorldSettings
---@field VoxelTaskCollectionId any
---@field WaterLevel number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WaitForAllPCGTasks_Task
---@class TG.Script_VallhundGame_OL_WaitForAllPCGTasks_Task: TG.Script_OLTasks_OL_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WaitForLevelStreaming_Task
---@class TG.Script_VallhundGame_OL_WaitForLevelStreaming_Task: TG.Script_OLTasks_OL_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WaitForLocations_Task
---@class TG.Script_VallhundGame_OL_WaitForLocations_Task: TG.Script_OLTasks_OL_Task
---@field PinLegacyLocations boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WaitForPlayerInitialization_Task
---@class TG.Script_VallhundGame_OL_WaitForPlayerInitialization_Task: TG.Script_OLTasks_OL_Task
---@field TimeoutDuration number
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WaitVoxelLandscape_Task
---@class TG.Script_VallhundGame_OL_WaitVoxelLandscape_Task: TG.Script_VallhundGame_OL_VoxelTask
---@field ForceWait boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WidgetComponentFunctionLibrary
---@class TG.Script_VallhundGame_OL_WidgetComponentFunctionLibrary
---@field SetWidgetClass fun(self: TG.Script_VallhundGame_OL_WidgetComponentFunctionLibrary, WidgetComponent: any, InWidgetClass: any)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WidgetVisibilityComponent
---@class TG.Script_VallhundGame_OL_WidgetVisibilityComponent: TG.Script_VallhundGame_OL_UIComponentBase
---@field Visibility integer
---@field GetVisibility fun(self: TG.Script_VallhundGame_OL_WidgetVisibilityComponent): integer
---@field IsVisible fun(self: TG.Script_VallhundGame_OL_WidgetVisibilityComponent): boolean
---@field SetVisibility fun(self: TG.Script_VallhundGame_OL_WidgetVisibilityComponent, NewVisibility: integer)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldBoundsComponent
---@class TG.Script_VallhundGame_OL_WorldBoundsComponent
---@field TickInterval number
---@field GetDistanceToWorldBounds fun(self: TG.Script_VallhundGame_OL_WorldBoundsComponent): number
---@field GetIsOutsideWorldBounds fun(self: TG.Script_VallhundGame_OL_WorldBoundsComponent): boolean
---@field OnCurrentlyOutsideWorldBoundsChanged fun(self: TG.Script_VallhundGame_OL_WorldBoundsComponent): any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldCreationSubsystem
---@class TG.Script_VallhundGame_OL_WorldCreationSubsystem
---@field GetHasFinishedWorldCreation fun(self: TG.Script_VallhundGame_OL_WorldCreationSubsystem): boolean
---@field OnWorldCreated fun(self: TG.Script_VallhundGame_OL_WorldCreationSubsystem, CompletedTaskHandle: TG.Script_OLTasks_OL_TaskHandle)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldFunctionLibrary
---@class TG.Script_VallhundGame_OL_WorldFunctionLibrary
---@field FindTeleportSpot fun(self: TG.Script_VallhundGame_OL_WorldFunctionLibrary, TestActor: any, PlaceLocation: any, PlaceRotation: any, WorldContextObject: any): boolean
---@field GetGravityZ fun(self: TG.Script_VallhundGame_OL_WorldFunctionLibrary, WorldContextObject: any): number
---@field IsInMainLevel fun(self: TG.Script_VallhundGame_OL_WorldFunctionLibrary, WorldContextObject: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldGenerationStageBeforeFoliage_Task
---@class TG.Script_VallhundGame_OL_WorldGenerationStageBeforeFoliage_Task: TG.Script_VallhundGame_OL_WorldGenerationStage_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldGenerationStageBegin_Task
---@class TG.Script_VallhundGame_OL_WorldGenerationStageBegin_Task: TG.Script_VallhundGame_OL_WorldGenerationStage_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldGenerationStageEnd_Task
---@class TG.Script_VallhundGame_OL_WorldGenerationStageEnd_Task: TG.Script_VallhundGame_OL_WorldGenerationStage_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldGenerationStage_Task
---@class TG.Script_VallhundGame_OL_WorldGenerationStage_Task: TG.Script_OLTasks_OL_Task
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldGridController
---@class TG.Script_VallhundGame_OL_WorldGridController
---@field Grids any
---@field NavGenerationData TG.Script_VallhundGame_NavGenerationData
---@field QueuedTilesPriority any
---@field RegisteredCharacters any
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldInfo
---@class TG.Script_VallhundGame_OL_WorldInfo
---@field CreationTime any
---@field Name string
---@field Seed integer
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldLifecycleSubsystem
---@class TG.Script_VallhundGame_OL_WorldLifecycleSubsystem
---@field CreateNewWorldInfo fun(self: TG.Script_VallhundGame_OL_WorldLifecycleSubsystem, WorldName: string, Seed: integer)
---@field DeleteWorld fun(self: TG.Script_VallhundGame_OL_WorldLifecycleSubsystem, WorldName: string)
---@field DoesMetadataExistOnDisk fun(self: TG.Script_VallhundGame_OL_WorldLifecycleSubsystem, WorldName: string): boolean
---@field GetAllWorldSaves fun(self: TG.Script_VallhundGame_OL_WorldLifecycleSubsystem, OutWorldSaveData: any, bSortByDate: boolean)
---@field GetMetaDataFiles fun(self: TG.Script_VallhundGame_OL_WorldLifecycleSubsystem): any
---@field GetMostRecentSavedWorld fun(self: TG.Script_VallhundGame_OL_WorldLifecycleSubsystem, OutSaveData: TG.Script_VallhundGame_OL_WorldSaveData): boolean
---@field GetWorldInfo fun(self: TG.Script_VallhundGame_OL_WorldLifecycleSubsystem): TG.Script_VallhundGame_OL_WorldInfo
---@field HasValidWorldInfo fun(self: TG.Script_VallhundGame_OL_WorldLifecycleSubsystem): boolean
---@field InvalidateWorldInfo fun(self: TG.Script_VallhundGame_OL_WorldLifecycleSubsystem)
---@field SetWorldInfo fun(self: TG.Script_VallhundGame_OL_WorldLifecycleSubsystem, NewSessionData: TG.Script_VallhundGame_OL_WorldInfo)
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldMapBlueprintFunctionLibrary
---@class TG.Script_VallhundGame_OL_WorldMapBlueprintFunctionLibrary
---@field GetMicroBiomeCollectionFromMetaData fun(self: TG.Script_VallhundGame_OL_WorldMapBlueprintFunctionLibrary, MicroBiomeCollection: any, MetaData: any): TG.Script_VallhundGame_PCGMicroBiomeDataCollection
---@field GetMicroBiomeCollections fun(self: TG.Script_VallhundGame_OL_WorldMapBlueprintFunctionLibrary, MicroBiomeCollection: any)
---@field GetMicroBiomeDataCollectionFromColor fun(self: TG.Script_VallhundGame_OL_WorldMapBlueprintFunctionLibrary, MicroBiomeCollection: any, Color: any): TG.Script_VallhundGame_PCGMicroBiomeDataCollection
---@field GetMicroBiomeFromUV fun(self: TG.Script_VallhundGame_OL_WorldMapBlueprintFunctionLibrary, WorldContextObject: any, UVPosition: any): TG.Script_VallhundGame_PCGMicroBiomeDataCollection
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WorldSaveData
---@class TG.Script_VallhundGame_OL_WorldSaveData
---@field SaveFiles any
---@field WorldInfo TG.Script_VallhundGame_OL_WorldInfo
local declaration = {}
end

do
--- /Script/VallhundGame.OL_WrapBox
---@class TG.Script_VallhundGame_OL_WrapBox
local declaration = {}
end

do
--- /Script/VallhundGame.ObjectPointerTest
---@class TG.Script_VallhundGame_ObjectPointerTest
---@field JustAnInt integer
local declaration = {}
end

do
--- /Script/VallhundGame.Ol_PCGAssemblyArraySpawner
---@class TG.Script_VallhundGame_Ol_PCGAssemblyArraySpawner
local declaration = {}
end

do
--- /Script/VallhundGame.OnlineFunctionLibrary
---@class TG.Script_VallhundGame_OnlineFunctionLibrary
---@field DumpSearchResult fun(self: TG.Script_VallhundGame_OnlineFunctionLibrary, SearchResult: any)
---@field ShowInviteUI fun(self: TG.Script_VallhundGame_OnlineFunctionLibrary, WorldContextObject: any, LocalUserNum: integer): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.OpenNode
---@class TG.Script_VallhundGame_OpenNode
local declaration = {}
end

do
--- /Script/VallhundGame.PCGAssemblyCollectionPrimaryDataAsset
---@class TG.Script_VallhundGame_PCGAssemblyCollectionPrimaryDataAsset: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field PCGAssemblies any
local declaration = {}
end

do
--- /Script/VallhundGame.PCGAssemblyData
---@class TG.Script_VallhundGame_PCGAssemblyData
---@field PCGDataAsset any
---@field Weight number
local declaration = {}
end

do
--- /Script/VallhundGame.PCGChildEntry
---@class TG.Script_VallhundGame_PCGChildEntry
---@field AffectedByOtherBounds boolean
---@field AssetType TG.Script_VallhundGame_AssetType
---@field CustomBoundsSize number
---@field Filtering TG.Script_VallhundGame_ChildFiltering
---@field HasBounds boolean
---@field OnWaterSurface boolean
---@field Placement TG.Script_VallhundGame_ChildPlacement
---@field Rotation TG.Script_VallhundGame_Rotation
---@field UseMeshBounds boolean
---@field WildcardEntries any
local declaration = {}
end

do
--- /Script/VallhundGame.PCGInstanceDataPackerFixedNumCustomData
---@class TG.Script_VallhundGame_PCGInstanceDataPackerFixedNumCustomData
---@field NumCustomData integer
local declaration = {}
end

do
--- /Script/VallhundGame.PCGMicroBiomeAssetCollectionData
---@class TG.Script_VallhundGame_PCGMicroBiomeAssetCollectionData
---@field AffectedByOtherBounds boolean
---@field AssetType TG.Script_VallhundGame_AssetType
---@field ChildEntries any
---@field CollectionName string
---@field CustomBoundsMax any
---@field CustomBoundsMin any
---@field Enabled boolean
---@field Filtering TG.Script_VallhundGame_Filtering
---@field HasBounds boolean
---@field OnWaterSurface boolean
---@field Placement TG.Script_VallhundGame_Placement
---@field Rotation TG.Script_VallhundGame_Rotation
---@field UseMeshBounds boolean
---@field WildcardEntries any
local declaration = {}
end

do
--- /Script/VallhundGame.PCGMicroBiomeAssetData
---@class TG.Script_VallhundGame_PCGMicroBiomeAssetData
---@field Mesh any
---@field Weight number
local declaration = {}
end

do
--- /Script/VallhundGame.PCGMicroBiomeDataCollection
---@class TG.Script_VallhundGame_PCGMicroBiomeDataCollection: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field ActorPopulationSettings TG.Script_VallhundGame_OL_MicrobiomeActorPopulationSettings
---@field BiomeColor any
---@field BiomeMaterialOverrides any
---@field BiomeTags any
---@field Description any
---@field Difficulty any
---@field DisplayName any
---@field IsWaterBiome boolean
---@field MicroBiomeAssets any
---@field MicroBiomeMetaData any
local declaration = {}
end

do
--- /Script/VallhundGame.PCGMicroBiomeMeshCollection
---@class TG.Script_VallhundGame_PCGMicroBiomeMeshCollection: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field Assets any
local declaration = {}
end

do
--- /Script/VallhundGame.PCGNoise3DSettings
---@class TG.Script_VallhundGame_PCGNoise3DSettings
---@field Lacunarity number
---@field NoiseScale number
---@field Octaves integer
---@field OutputAttribute any
---@field Persistence number
local declaration = {}
end

do
--- /Script/VallhundGame.PCGResourceSpawnerData
---@class TG.Script_VallhundGame_PCGResourceSpawnerData
---@field Resource TG.Script_VallhundGame_ResourceSpawnerPrimaryDataAsset
---@field Weight number
local declaration = {}
end

do
--- /Script/VallhundGame.PCGWildcardEntry
---@class TG.Script_VallhundGame_PCGWildcardEntry
---@field AssetType TG.Script_VallhundGame_WildcardAssetType
---@field Filtering TG.Script_VallhundGame_Filtering
---@field Placement TG.Script_VallhundGame_WildcardPlacement
---@field Rotation TG.Script_VallhundGame_Rotation
local declaration = {}
end

do
--- /Script/VallhundGame.PathSegmentData
---@class TG.Script_VallhundGame_PathSegmentData
---@field AgentData TG.Script_VallhundGame_AgentMovementData
---@field GridTilePartSegmentIndex integer
---@field SegmentIndex integer
---@field Target_EndLocation any
---@field Target_GridTilePartLocation any
---@field Target_NextSegmentLocation any
local declaration = {}
end

do
--- /Script/VallhundGame.PendingCharacterSpawnHandle
---@class TG.Script_VallhundGame_PendingCharacterSpawnHandle
---@field AssetsToLoad any
---@field CharacterDataAsset TG.Script_VallhundGame_CharacterPrimaryDataAsset
---@field HandleId TG.Script_VallhundGame_OL_CharacterSpawnHandle
---@field LoadedCharacterAssets any
---@field ResolvedCharacterClass any
---@field SpawnRequest TG.Script_VallhundGame_CharacterSpawnRequest
local declaration = {}
end

do
--- /Script/VallhundGame.Placement
---@class TG.Script_VallhundGame_Placement
---@field CloseToCenterMax number
---@field CloseToCenterMin number
---@field HeightOffsetMax number
---@field HeightOffsetMin number
---@field MinDistanceFromSelf number
local declaration = {}
end

do
--- /Script/VallhundGame.ReferencedStringTableData
---@class TG.Script_VallhundGame_ReferencedStringTableData
---@field StringTable any
---@field bPreload boolean
local declaration = {}
end

do
--- /Script/VallhundGame.RegisteredCharacters
---@class TG.Script_VallhundGame_RegisteredCharacters
---@field characters any
local declaration = {}
end

do
--- /Script/VallhundGame.ResourceCollectionPrimaryDataAsset
---@class TG.Script_VallhundGame_ResourceCollectionPrimaryDataAsset: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field Resources any
local declaration = {}
end

do
--- /Script/VallhundGame.ResourcePrimaryDataAsset
---@class TG.Script_VallhundGame_ResourcePrimaryDataAsset
---@field GetPrimaryAssetId fun(self: TG.Script_VallhundGame_ResourcePrimaryDataAsset): any
local declaration = {}
end

do
--- /Script/VallhundGame.ResourceSpawnerPrimaryDataAsset
---@class TG.Script_VallhundGame_ResourceSpawnerPrimaryDataAsset: TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field HarvestableMeshes any
local declaration = {}
end

do
--- /Script/VallhundGame.RevelId
---@class TG.Script_VallhundGame_RevelId
---@field ID integer
local declaration = {}
end

do
--- /Script/VallhundGame.Rotation
---@class TG.Script_VallhundGame_Rotation
---@field RandomRotationMax any
---@field RandomRotationMin any
---@field bAlignToTerrain boolean
local declaration = {}
end

do
--- /Script/VallhundGame.ScopedConsoleLog
---@class TG.Script_VallhundGame_ScopedConsoleLog
local declaration = {}
end

do
--- /Script/VallhundGame.ScriptTickLocalPlayerSubsystem
---@class TG.Script_VallhundGame_ScriptTickLocalPlayerSubsystem
---@field bTickWhenPaused boolean
---@field BP_Tick fun(self: TG.Script_VallhundGame_ScriptTickLocalPlayerSubsystem, DeltaTime: number)
local declaration = {}
end

do
--- /Script/VallhundGame.SequenceKeyframe
---@class TG.Script_VallhundGame_SequenceKeyframe
---@field ControlRotation any
---@field Timestamp number
---@field Transform any
local declaration = {}
end

do
--- /Script/VallhundGame.SmartObjectValidationContextData
---@class TG.Script_VallhundGame_SmartObjectValidationContextData
---@field NavigationData any
---@field ValidationFilter any
local declaration = {}
end

do
--- /Script/VallhundGame.StateTreeOLKotteMoveToInstanceData
---@class TG.Script_VallhundGame_StateTreeOLKotteMoveToInstanceData
---@field AIController any
---@field AcceptableRadius number
---@field Destination any
---@field PathFollowingComponent any
---@field bAllowPartialPath boolean
local declaration = {}
end

do
--- /Script/VallhundGame.StateTreeOLMoveToTaskInstanceData
---@class TG.Script_VallhundGame_StateTreeOLMoveToTaskInstanceData
---@field AIController any
---@field AcceptableRadius number
---@field Destination any
---@field DestinationMoveTolerance number
---@field FilterClass any
---@field IsPartial boolean
---@field MoveToOutputData TG.Script_VallhundGame_MoveToOutputData
---@field MoveToTask TG.Script_VallhundGame_OL_AITask_MoveTo
---@field ReportPartialAsFailed boolean
---@field TargetActor any
---@field TaskOwner any
---@field bAllowPartialPath boolean
---@field bAllowStrafe boolean
---@field bProjectGoalLocation boolean
---@field bReachTestIncludesAgentRadius boolean
---@field bReachTestIncludesGoalRadius boolean
---@field bRequireNavigableEndLocation boolean
---@field bTrackMovingGoal boolean
local declaration = {}
end

do
--- /Script/VallhundGame.StateTreeOLRequestPathInstanceData
---@class TG.Script_VallhundGame_StateTreeOLRequestPathInstanceData
---@field AIController any
---@field Destination any
---@field RequestPathTask TG.Script_VallhundGame_OL_RequestPathTask
---@field TaskOwner any
local declaration = {}
end

do
--- /Script/VallhundGame.StateTree_OL_KotteFindPath
---@class TG.Script_VallhundGame_StateTree_OL_KotteFindPath
local declaration = {}
end

do
--- /Script/VallhundGame.StateTree_OL_KotteMoveTo
---@class TG.Script_VallhundGame_StateTree_OL_KotteMoveTo
local declaration = {}
end

do
--- /Script/VallhundGame.StateTree_OL_MoveTo
---@class TG.Script_VallhundGame_StateTree_OL_MoveTo
local declaration = {}
end

do
--- /Script/VallhundGame.StructureId
---@class TG.Script_VallhundGame_StructureId
---@field ID integer
local declaration = {}
end

do
--- /Script/VallhundGame.StructureRecord
---@class TG.Script_VallhundGame_StructureRecord
---@field ArtMeshOverrideType any
---@field AssetId any
---@field CompoundId any
---@field Flags integer
---@field InstanceId any
---@field ParentStructureId TG.Script_VallhundGame_StructureId
---@field SocketTag any
---@field StructureId TG.Script_VallhundGame_StructureId
---@field Transform any
---@field bGrounded boolean
---@field bGroundedOnActor boolean
---@field bGroundingClassified boolean
local declaration = {}
end

do
--- /Script/VallhundGame.StructureRecordArray
---@class TG.Script_VallhundGame_StructureRecordArray
---@field Items any
local declaration = {}
end

do
--- /Script/VallhundGame.StructureSupportVisual
---@class TG.Script_VallhundGame_StructureSupportVisual
---@field ServerChangeTime number
---@field StructureId TG.Script_VallhundGame_StructureId
---@field Support number
local declaration = {}
end

do
--- /Script/VallhundGame.StructureSupportVisualArray
---@class TG.Script_VallhundGame_StructureSupportVisualArray
---@field Items any
local declaration = {}
end

do
--- /Script/VallhundGame.TextInWorldData
---@class TG.Script_VallhundGame_TextInWorldData
---@field ColoredTexts any
---@field PlayerController any
local declaration = {}
end

do
--- /Script/VallhundGame.TileFunctionLibrary
---@class TG.Script_VallhundGame_TileFunctionLibrary
---@field GetGridTileByTile fun(self: TG.Script_VallhundGame_TileFunctionLibrary, Tile: TG.Script_VallhundGame_VallhundTile, GridSize: integer, TileSize: integer): TG.Script_VallhundGame_VallhundTile
---@field GetGridTileByWorld fun(self: TG.Script_VallhundGame_TileFunctionLibrary, WorldPosition: any, GridSize: integer, TileSize: integer): TG.Script_VallhundGame_VallhundTile
---@field GetGridTileExtent fun(self: TG.Script_VallhundGame_TileFunctionLibrary, GridSize: integer, TileSize: integer): any
---@field GetRoundedVector fun(self: TG.Script_VallhundGame_TileFunctionLibrary, WorldPosition: any): any
---@field GetTileByWorld fun(self: TG.Script_VallhundGame_TileFunctionLibrary, WorldPosition: any, TileSize: integer): TG.Script_VallhundGame_VallhundTile
---@field GetTileExtent fun(self: TG.Script_VallhundGame_TileFunctionLibrary, TileSize: integer): any
---@field GetWorldByGridTile fun(self: TG.Script_VallhundGame_TileFunctionLibrary, InTile: TG.Script_VallhundGame_VallhundTile, GridSize: integer, TileSize: integer, FromCenterPivot: boolean): any
---@field GetWorldByTile fun(self: TG.Script_VallhundGame_TileFunctionLibrary, InTile: TG.Script_VallhundGame_VallhundTile, TileSize: integer, FromCenterPivot: boolean): any
---@field GetWorldByTileAnchor fun(self: TG.Script_VallhundGame_TileFunctionLibrary, WorldPosition: any, TileAnchor: integer, TileSize: integer, GridSize: integer): any
---@field IsTileInsideGridTile fun(self: TG.Script_VallhundGame_TileFunctionLibrary, InTile: TG.Script_VallhundGame_VallhundTile, GridWorldPosition: any, GridSize: integer, TileSize: integer): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.TilePartRef
---@class TG.Script_VallhundGame_TilePartRef
local declaration = {}
end

do
--- /Script/VallhundGame.TitleAndParagraphRichTextElementData
---@class TG.Script_VallhundGame_TitleAndParagraphRichTextElementData
local declaration = {}
end

do
--- /Script/VallhundGame.TitleWithParagraph
---@class TG.Script_VallhundGame_TitleWithParagraph
---@field CheatButtons any
---@field Paragraphs any
---@field Title any
local declaration = {}
end

do
--- /Script/VallhundGame.TraceProfile
---@class TG.Script_VallhundGame_TraceProfile
---@field CollisionProfile any
---@field FindInitialOverlaps boolean
---@field IgnoreBlocks boolean
---@field IgnoreTouches boolean
---@field ReturnPhysicalMaterial boolean
---@field ShapeType integer
---@field SkipNarrowPhase boolean
---@field TraceComplex boolean
---@field TraceComplexAndSimple boolean
---@field TraceType integer
local declaration = {}
end

do
--- /Script/VallhundGame.TraceProfileDebugData
---@class TG.Script_VallhundGame_TraceProfileDebugData
---@field ArrowColorImpactNormal any
---@field ArrowColorImpactPoint any
---@field BoxColor any
---@field BoxThickness number
---@field ImpactPointColor any
---@field ImpactPointThickness number
---@field ImpactPointWrongNormalColor any
---@field LineColor any
---@field LineThickness number
---@field OverlapFailureColor any
---@field OverlapSuccessColor any
---@field ShapeColor any
local declaration = {}
end

do
--- /Script/VallhundGame.TraceShapeArgs
---@class TG.Script_VallhundGame_TraceShapeArgs
---@field CollisionShapeType integer
---@field Extent number
---@field Radius number
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_AddFuel
---@class TG.Script_VallhundGame_TriggerPayload_AddFuel: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_CharacterDiscovered
---@class TG.Script_VallhundGame_TriggerPayload_CharacterDiscovered: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field Identity TG.Script_VallhundGame_OL_VaesenIdentityDescription
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_Construct
---@class TG.Script_VallhundGame_TriggerPayload_Construct: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field ConstructionDefinition any
---@field PlaceableStructureActor any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_ConsumeItem
---@class TG.Script_VallhundGame_TriggerPayload_ConsumeItem: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field ConsumedItem any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_Craft
---@class TG.Script_VallhundGame_TriggerPayload_Craft: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field ItemInformation TG.Script_VallhundGame_OL_ItemInformation
---@field Recipe any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_DialogueFinished
---@class TG.Script_VallhundGame_TriggerPayload_DialogueFinished: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field Dialogue TG.Script_OLDialogue_OL_Dialogue
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_Discover
---@class TG.Script_VallhundGame_TriggerPayload_Discover: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field AreaTag any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_GameStart
---@class TG.Script_VallhundGame_TriggerPayload_GameStart: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field GameStart boolean
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_Gather
---@class TG.Script_VallhundGame_TriggerPayload_Gather: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field GatheredItem any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_GiveQuestItem
---@class TG.Script_VallhundGame_TriggerPayload_GiveQuestItem: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field Amount integer
---@field Item any
---@field Objective TG.Script_SaltyQuestEditorRuntime_OL_QuestObjective
---@field Receiver any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_Learn
---@class TG.Script_VallhundGame_TriggerPayload_Learn: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field Recipe any
---@field RevelContext any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_PlayerHopeUpdated
---@class TG.Script_VallhundGame_TriggerPayload_PlayerHopeUpdated: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field Gnome any
---@field HopeAbsolute number
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_ProcessingComplete
---@class TG.Script_VallhundGame_TriggerPayload_ProcessingComplete: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field ProcessingType any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_RemoveConstruction
---@class TG.Script_VallhundGame_TriggerPayload_RemoveConstruction: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field ConstructionDefinition any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_RescueGnome
---@class TG.Script_VallhundGame_TriggerPayload_RescueGnome: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field Gnome any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_RevelHopeUpdated
---@class TG.Script_VallhundGame_TriggerPayload_RevelHopeUpdated: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field HopeAbsolute number
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_Rumor
---@class TG.Script_VallhundGame_TriggerPayload_Rumor: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field Rumor any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_Rune
---@class TG.Script_VallhundGame_TriggerPayload_Rune: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field RuneDefinition any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_SeenCharacter
---@class TG.Script_VallhundGame_TriggerPayload_SeenCharacter: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field CharacterTag any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_Spy
---@class TG.Script_VallhundGame_TriggerPayload_Spy: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field CharacterTag any
local declaration = {}
end

do
--- /Script/VallhundGame.TriggerPayload_Tags_Granted
---@class TG.Script_VallhundGame_TriggerPayload_Tags_Granted: TG.Script_OLCallbackSystem_OL_CallbackSubsystemPayloadType
---@field GrantedTags any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAIController
---@class TG.Script_VallhundGame_VallhundAIController
---@field BehaviourTree any
---@field BehaviourTreeComponent any
---@field StartTreeLogic fun(self: TG.Script_VallhundGame_VallhundAIController)
---@field StopTreeLogic fun(self: TG.Script_VallhundGame_VallhundAIController)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAIFunctionLibrary
---@class TG.Script_VallhundGame_VallhundAIFunctionLibrary
---@field CreateAITask fun(self: TG.Script_VallhundGame_VallhundAIFunctionLibrary, TaskType: any, InController: any, NewInstanceName: any): any
---@field FindActorsWithinRangeByTag fun(self: TG.Script_VallhundGame_VallhundAIFunctionLibrary, InSearchee: any, InOriginLocation: any, InRadius: number, InTagContainer: any): any
---@field FindLookAtRotation fun(self: TG.Script_VallhundGame_VallhundAIFunctionLibrary, InLocationA: any, InLocationB: any): any
---@field GetAIPathEndPoint fun(self: TG.Script_VallhundGame_VallhundAIFunctionLibrary, InController: any, OutEndPoint: any): boolean
---@field GetClosestValueFromMap fun(self: TG.Script_VallhundGame_VallhundAIFunctionLibrary, Map: any, Target: integer): number
---@field GetRandomPointInRange fun(self: TG.Script_VallhundGame_VallhundAIFunctionLibrary, InSearchPoint: any, InRadius: number): any
---@field IsConsideredOpenArea fun(self: TG.Script_VallhundGame_VallhundAIFunctionLibrary, NumberOfDirections: integer): boolean
---@field UseSmartObjectWithGameplayInteraction fun(self: TG.Script_VallhundGame_VallhundAIFunctionLibrary, Controller: any, ClaimHandle: any, LockAILogic: boolean): any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAISubsystem
---@class TG.Script_VallhundGame_VallhundAISubsystem
---@field KotteNavigationClass any
---@field PathFollowerClass any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAISystem
---@class TG.Script_VallhundGame_VallhundAISystem
---@field DefaultPathFollower any
---@field KotteNavigation any
---@field Get fun(self: TG.Script_VallhundGame_VallhundAISystem): TG.Script_VallhundGame_VallhundAISystem
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAITask_MoveTo
---@class TG.Script_VallhundGame_VallhundAITask_MoveTo
---@field OnMoveFinished any
---@field OnRequestFailed any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAbilitySet
---@class TG.Script_VallhundGame_VallhundAbilitySet
---@field GrantedAttributes any
---@field GrantedGameplayAbilities any
---@field GrantedGameplayEffects any
---@field NewCachedGrantedGameplayAbilities any
---@field K2_GiveToAbilitySystem fun(self: TG.Script_VallhundGame_VallhundAbilitySet, ASC: TG.Script_VallhundGame_VallhundAbilitySystemComponent, OutGrantedHandles: TG.Script_VallhundGame_VallhundAbilitySet_GrantedHandles, SourceObject: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAbilitySet_AttributeSet
---@class TG.Script_VallhundGame_VallhundAbilitySet_AttributeSet
---@field AttributeSet any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAbilitySet_GameplayAbility
---@class TG.Script_VallhundGame_VallhundAbilitySet_GameplayAbility
---@field Ability any
---@field AbilityLevel integer
---@field InputTag any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAbilitySet_GameplayEffect
---@class TG.Script_VallhundGame_VallhundAbilitySet_GameplayEffect
---@field EffectLevel number
---@field GameplayEffect any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAbilitySet_GrantedHandles
---@class TG.Script_VallhundGame_VallhundAbilitySet_GrantedHandles
---@field AbilitySpecHandles any
---@field GameplayEffectHandles any
---@field GrantedAttributeSets any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAbilitySystemComponent
---@class TG.Script_VallhundGame_VallhundAbilitySystemComponent
---@field AbilitySystemComponentDataAsset TG.Script_VallhundGame_AbilitySystemComponentDataAsset
---@field EnableTickableAbilities boolean
---@field GrantAbilitiesOnBeginPlay boolean
---@field InputComponent TG.Script_VallhundGame_VallhundInputComponent
---@field OnAttributeModifiersChanged any
---@field OnEffectEnded any
---@field OnInputAdded any
---@field OnInputConfigsChanged any
---@field OnInputRemoved any
---@field OnTickDone any
---@field AddToInput fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, InHandle: any, InInputAction: TG.Script_VallhundGame_OL_AbilityInputAction)
---@field ApplyModMagnitudeToAttribute fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Attribute: any, ModifierOp: integer, ModifierMagnitude: number)
---@field BlockTag fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Tag: any)
---@field BlockTags fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Tags: any)
---@field CanApplyEffectSpecAttributeModifiers fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, SpecHandle: any): boolean
---@field ClearAllowedAbilityInputTags fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent)
---@field FindInputActionFromTag fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Tag: any): any
---@field GetAbilitiesThatRespondsToTrigger fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Tag: any, SourceType: integer, OutAbilities: any): boolean
---@field GetAbilityInstanceThatRespondsToTrigger fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Tag: any, SourceType: integer): TG.Script_VallhundGame_VallhundGameplayAbility
---@field GetActiveGameplayEffectLevel fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Handle: any): any
---@field GetAttributeGameplayEffectContributions fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Attribute: any): any
---@field GetAttributeGameplayEffectContributions_PositiveBuffAttribute fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Attribute: any): any
---@field GetGameplayAttributeBaseValue fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Attribute: any): number
---@field GetGameplayAttributeCurrentValue fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Attribute: any): number
---@field GetQualifiedAdditiveAttributeContributions fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Attribute: any): any
---@field HasAbilityThatRespondsToTrigger fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Tag: any, SourceType: integer): boolean
---@field IsActiveGameplayEffect fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Handle: any): boolean
---@field ReactivateOnSpawnAbilities fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent)
---@field ReceiveSetupInput fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, EnhancedInputComponent: any)
---@field RegisterEffectAttributeSets fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Effect: any)
---@field RegisterGameplayTagEventCallback fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, InTag: any, InEventType: integer, InObject: any, InFunctionName: any)
---@field RegisterInputConfigs fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, InInputComponent: TG.Script_VallhundGame_VallhundInputComponent, InputConfigs: any)
---@field RemoveFromInput fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, InHandle: any, InInputAction: TG.Script_VallhundGame_OL_AbilityInputAction)
---@field SetAllowedAbilityInputTags fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, AllowedInputTags: any)
---@field SetAttributeBase fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Attribute: any, Value: number)
---@field SetGEReplicationMode fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, NewReplicationMode: integer)
---@field SetTimedEffectRemainingDuration fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Handle: any, RemainingSeconds: number): boolean
---@field TryGetGameplayAttributeValue fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Attribute: any, FoundValue: number): boolean
---@field UnblockTag fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Tag: any)
---@field UnblockTags fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, Tags: any)
---@field UnregisterGameplayTagEventCallback fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, InTag: any, InEventType: integer, InObject: any, InFunctionName: any)
---@field UnregisterInputConfigs fun(self: TG.Script_VallhundGame_VallhundAbilitySystemComponent, InInputComponent: TG.Script_VallhundGame_VallhundInputComponent, InputConfigs: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundActivatableWidget
---@class TG.Script_VallhundGame_VallhundActivatableWidget
---@field AdditionalUIWidgets any
---@field WidgetGameplayTag any
---@field WidgetLockedVisibility integer
---@field WidgetUnlockedVisibility integer
---@field bBlockGameplayMouseInput boolean
---@field OnGameplayMouseInputBlocked fun(self: TG.Script_VallhundGame_VallhundActivatableWidget)
---@field OnVisibleUIGameplayTagsChanged fun(self: TG.Script_VallhundGame_VallhundActivatableWidget, VisibleUIGameplayTagsContainer: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundActorFunctionLibrary
---@class TG.Script_VallhundGame_VallhundActorFunctionLibrary
---@field DelayedDestroyActor fun(self: TG.Script_VallhundGame_VallhundActorFunctionLibrary, Actor: any, Delay: number)
---@field GetCapsuleBoundingBox fun(self: TG.Script_VallhundGame_VallhundActorFunctionLibrary, InActor: any): any
---@field GetEnhancedInputComponent fun(self: TG.Script_VallhundGame_VallhundActorFunctionLibrary, Actor: any): any
---@field GetInputComponent fun(self: TG.Script_VallhundGame_VallhundActorFunctionLibrary, Actor: any): any
---@field GetVisibleBoundingBox fun(self: TG.Script_VallhundGame_VallhundActorFunctionLibrary, InActor: any): any
---@field IsBeingDelayedDestroyed fun(self: TG.Script_VallhundGame_VallhundActorFunctionLibrary, Actor: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAirConnection
---@class TG.Script_VallhundGame_VallhundAirConnection
---@field ConnectingPoint any
---@field ConnectionDistance number
---@field FromPoint any
---@field PathConnection integer
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAirTileData
---@class TG.Script_VallhundGame_VallhundAirTileData
---@field OctreeTile TG.Script_VallhundGame_VallhundOctreeTile
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAssetManager
---@class TG.Script_VallhundGame_VallhundAssetManager
---@field CommonGameplayEffects TG.Script_VallhundGame_CommonGameplayEffects
---@field LoadedAssets any
---@field RevelSubsystemActor any
---@field StartupJobs any
---@field AddLoadedAsset fun(self: TG.Script_VallhundGame_VallhundAssetManager, Asset: any, ContextString: string)
---@field FinishStartupJobWithName fun(self: TG.Script_VallhundGame_VallhundAssetManager, JobName: any)
---@field FinishStartupJobWithTag fun(self: TG.Script_VallhundGame_VallhundAssetManager, Tag: any)
---@field GetPtr fun(self: TG.Script_VallhundGame_VallhundAssetManager): TG.Script_VallhundGame_VallhundAssetManager
---@field K2_AddStartUpJobWithName fun(self: TG.Script_VallhundGame_VallhundAssetManager, JobName: any, DoJob: any)
---@field K2_AddStartUpJobWithTag fun(self: TG.Script_VallhundGame_VallhundAssetManager, Tag: any, DoJob: any)
---@field K2_StartInitialLoading fun(self: TG.Script_VallhundGame_VallhundAssetManager)
---@field LoadAndWaitPrimaryAssetTypes fun(self: TG.Script_VallhundGame_VallhundAssetManager, PrimaryAssetType: any, LoadBundles: any, OptionalCallbackObject: any, OptionalFinishedCallbackFunctionName: any)
---@field LoadSoftObjectPointer fun(self: TG.Script_VallhundGame_VallhundAssetManager, InObject: any, WaitUntilDone: boolean): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAssetUserDataBlueprintFunctionLibrary
---@class TG.Script_VallhundGame_VallhundAssetUserDataBlueprintFunctionLibrary
---@field AddTagAssetUserData fun(self: TG.Script_VallhundGame_VallhundAssetUserDataBlueprintFunctionLibrary, Object: any): TG.Script_VallhundGame_VallhundTagAssetUserData
---@field GetHitTagUserData fun(self: TG.Script_VallhundGame_VallhundAssetUserDataBlueprintFunctionLibrary, Hit: any): TG.Script_VallhundGame_VallhundTagAssetUserData
---@field GetTagAssetUserData fun(self: TG.Script_VallhundGame_VallhundAssetUserDataBlueprintFunctionLibrary, Object: any): TG.Script_VallhundGame_VallhundTagAssetUserData
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAsyncLibrary
---@class TG.Script_VallhundGame_VallhundAsyncLibrary
---@field ActivateAsyncAction fun(self: TG.Script_VallhundGame_VallhundAsyncLibrary, InAsyncAction: any): boolean
---@field ActivateWaitForAttributeChanged fun(self: TG.Script_VallhundGame_VallhundAsyncLibrary, TargetActor: any, GameplayAttribute: any, OnlyTriggerOnce: boolean, ObjectToBind: any, FunctionName: any, AsyncAction: any): boolean
---@field ActivateWaitGameplayTagCountChanged fun(self: TG.Script_VallhundGame_VallhundAsyncLibrary, TargetActor: any, GameplayTag: any, ObjectToBind: any, FunctionName: any, AsyncAction: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAttackReceiverComponent
---@class TG.Script_VallhundGame_VallhundAttackReceiverComponent: TG.Script_VallhundGame_OL_ActorComponent
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAttributeSet
---@class TG.Script_VallhundGame_VallhundAttributeSet
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAudioMixEffectsSubsystem
---@class TG.Script_VallhundGame_VallhundAudioMixEffectsSubsystem
---@field AmbientControlBus any
---@field DefaultBaseMix any
---@field HDRSubmixEffectChain any
---@field LDRSubmixEffectChain any
---@field LoadingScreenMix any
---@field MusicControlBus any
---@field OverallControlBus any
---@field SoundFXControlBus any
---@field UserMix any
---@field VideoMix any
---@field ApplyVolumeFromSettings fun(self: TG.Script_VallhundGame_VallhundAudioMixEffectsSubsystem, WorldContextObject: any)
---@field OnLoadingScreenStatusChanged fun(self: TG.Script_VallhundGame_VallhundAudioMixEffectsSubsystem, bIsVisible: boolean)
---@field SetVideoIsPlaying fun(self: TG.Script_VallhundGame_VallhundAudioMixEffectsSubsystem, bIsPlayingVideo: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAudioSettings
---@class TG.Script_VallhundGame_VallhundAudioSettings
---@field AmbientVolumeControlBus any
---@field DefaultControlBusMix any
---@field HDRAudioSubmixEffectChain any
---@field LDRAudioSubmixEffectChain any
---@field LoadingScreenControlBusMix any
---@field MusicVolumeControlBus any
---@field OverallVolumeControlBus any
---@field SoundFXVolumeControlBus any
---@field UserSettingsControlBusMix any
---@field VideoControlBusMix any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundAudioSubmixEffectsChain
---@class TG.Script_VallhundGame_VallhundAudioSubmixEffectsChain
---@field Submix any
---@field SubmixEffectChain any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundBillboardWidgetComponent
---@class TG.Script_VallhundGame_VallhundBillboardWidgetComponent
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundBlueprintLandscapeLibrary
---@class TG.Script_VallhundGame_VallhundBlueprintLandscapeLibrary
---@field RecreateRenderStates fun(self: TG.Script_VallhundGame_VallhundBlueprintLandscapeLibrary)
---@field RegenerateLandscape fun(self: TG.Script_VallhundGame_VallhundBlueprintLandscapeLibrary, WorldContextObject: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundBlueprintValidationLibrary
---@class TG.Script_VallhundGame_VallhundBlueprintValidationLibrary
---@field CheckCollisionBounds fun(self: TG.Script_VallhundGame_VallhundBlueprintValidationLibrary, MeshToValidate: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundBorderAirTile
---@class TG.Script_VallhundGame_VallhundBorderAirTile
---@field ConnectedOuterBorderTiles any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundBorderTile
---@class TG.Script_VallhundGame_VallhundBorderTile
---@field ConnectedOuterBorderTiles any
---@field IslandId integer
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundButtonBase
---@class TG.Script_VallhundGame_VallhundButtonBase
---@field ButtonText any
---@field Font any
---@field Override_ButtonText boolean
---@field SetButtonText fun(self: TG.Script_VallhundGame_VallhundButtonBase, InText: any)
---@field UpdateButtonStyle fun(self: TG.Script_VallhundGame_VallhundButtonBase)
---@field UpdateButtonText fun(self: TG.Script_VallhundGame_VallhundButtonBase, InText: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundCameraComponent
---@class TG.Script_VallhundGame_VallhundCameraComponent: TG.Script_VallhundGame_OL_CharacterActorComponent
---@field InitializeDataAssetBP fun(self: TG.Script_VallhundGame_VallhundCameraComponent)
---@field SetSensMultiplier fun(self: TG.Script_VallhundGame_VallhundCameraComponent, NewMultiplier: number)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundCharacterSpawner
---@class TG.Script_VallhundGame_VallhundCharacterSpawner
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundCheatManager
---@class TG.Script_VallhundGame_VallhundCheatManager
---@field MPC_Environment any
---@field SpyglassEffect any
---@field AreAllGodFeaturesEnabled fun(self: TG.Script_VallhundGame_VallhundCheatManager): boolean
---@field GetCharacter fun(self: TG.Script_VallhundGame_VallhundCheatManager): any
---@field GiveItem_Internal fun(self: TG.Script_VallhundGame_VallhundCheatManager, ItemName: string, Amount: integer, InventoryComponents: any)
---@field GiveLootTable_Internal fun(self: TG.Script_VallhundGame_VallhundCheatManager, LootTableName: string, InventoryComponents: any)
---@field IsGodFeatureEnabled fun(self: TG.Script_VallhundGame_VallhundCheatManager, Feature: integer): boolean
---@field K2_GetCheatManagerExtension fun(self: TG.Script_VallhundGame_VallhundCheatManager, CheatManagerExtensionClass: any): any
---@field OnPlayerPawnChanged fun(self: TG.Script_VallhundGame_VallhundCheatManager, OldPawn: any, NewPawn: any)
---@field SetAllGodFeaturesEnabled fun(self: TG.Script_VallhundGame_VallhundCheatManager, bEnabled: boolean)
---@field SetGodFeatureEnabled fun(self: TG.Script_VallhundGame_VallhundCheatManager, Feature: integer, bEnabled: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundCheatToRun
---@class TG.Script_VallhundGame_VallhundCheatToRun
---@field Cheat string
---@field Enabled boolean
---@field Phase integer
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundCommonUILibrary
---@class TG.Script_VallhundGame_VallhundCommonUILibrary
---@field ActivateAsyncAction fun(self: TG.Script_VallhundGame_VallhundCommonUILibrary, InAsyncAction: any)
---@field GetHasSeenNDAPrompt fun(self: TG.Script_VallhundGame_VallhundCommonUILibrary): boolean
---@field SetHasSeenNDAPrompt fun(self: TG.Script_VallhundGame_VallhundCommonUILibrary)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundConfirmationScreen
---@class TG.Script_VallhundGame_VallhundConfirmationScreen
---@field ButtonsEntryBox any
---@field CancelAction any
---@field TapToCloseZone any
---@field BP_OnSetupDialog fun(self: TG.Script_VallhundGame_VallhundConfirmationScreen, Descriptor: any)
---@field HandleTapToCloseZoneMouseButtonDown fun(self: TG.Script_VallhundGame_VallhundConfirmationScreen, MyGeometry: any, MouseEvent: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundConstructionCollection
---@class TG.Script_VallhundGame_VallhundConstructionCollection
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundConstructionCollectionFunctionLibrary
---@class TG.Script_VallhundGame_VallhundConstructionCollectionFunctionLibrary
---@field GetCollectionName fun(self: TG.Script_VallhundGame_VallhundConstructionCollectionFunctionLibrary, TileCollection: TG.Script_VallhundGame_VallhundConstructionCollection): any
---@field GetNumMirrorVariations fun(self: TG.Script_VallhundGame_VallhundConstructionCollectionFunctionLibrary, TileCollection: TG.Script_VallhundGame_VallhundConstructionCollection): integer
---@field GetTileVariations fun(self: TG.Script_VallhundGame_VallhundConstructionCollectionFunctionLibrary, TileCollection: TG.Script_VallhundGame_VallhundConstructionCollection, AtIndex: integer, OutVariations: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundConstructionSubsystem
---@class TG.Script_VallhundGame_VallhundConstructionSubsystem
---@field OnStructureTileDestroyed any
---@field OnStructureTilePlaced any
---@field EnsureStructureIdAtLeast fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem, StructureId: TG.Script_VallhundGame_StructureId)
---@field FindGridRecord fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem, ID: TG.Script_VallhundGame_StructureId, Record: TG.Script_VallhundGame_StructureRecord): boolean
---@field FindRecordGrid fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem, ID: TG.Script_VallhundGame_StructureId): TG.Script_VallhundGame_OL_StructureGridActor
---@field GetAttachedGridRecords fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem, ParentID: TG.Script_VallhundGame_StructureId): any
---@field GetLevelCollisionBounds fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem, Level: any): any
---@field GetNextStructureId fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): TG.Script_VallhundGame_StructureId
---@field GetSlowOperationThresholdSeconds fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): number
---@field IsConstructionFree fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): boolean
---@field IsDebugDrawingEnabled fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): boolean
---@field IsDebugDrawingHoveredStabilityEnabled fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): boolean
---@field IsDebugDrawingSnaptToOtherEnabled fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): boolean
---@field IsDebugDrawingStabilityEnabled fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): boolean
---@field IsDebugDrawingTargetSocketsEnabled fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): boolean
---@field IsLoggingEnabled fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): boolean
---@field IsStabilityDisabled fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): boolean
---@field IsUsingBuildingDrone fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): boolean
---@field IsUsingInstancedStructures fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): boolean
---@field OnLevelCollisionChanged fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem, Level: any)
---@field OnLevelCollisionChanging fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem, Level: any)
---@field ReceiveShouldCreateSubsystem fun(self: TG.Script_VallhundGame_VallhundConstructionSubsystem): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundDebugFunctionLibrary
---@class TG.Script_VallhundGame_VallhundDebugFunctionLibrary
---@field DrawTextInWorld fun(self: TG.Script_VallhundGame_VallhundDebugFunctionLibrary, TextHolder: any, InLocation: any, InTextToDisplay: string, InColor: any, Duration: number, FontScale: number)
---@field PrintKey fun(self: TG.Script_VallhundGame_VallhundDebugFunctionLibrary, Message: string, Key: any, Duration: number, Color: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundDebugMenu
---@class TG.Script_VallhundGame_VallhundDebugMenu
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundDebugMenuComponent
---@class TG.Script_VallhundGame_VallhundDebugMenuComponent: TG.Script_VallhundGame_VallhundPlayerControllerActorComponent
---@field DebugMenuPage TG.Script_VallhundGame_VallhundUWDebugMenuPage
---@field DebugMenuPageClass any
---@field InputActionToggleDebugMenu any
---@field InputActionToggleShowMouseCursor any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundDebugMenuFunctionLibrary
---@class TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary
---@field AddButtonAsFloat fun(self: TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary, InDebugData: TG.Script_VallhundGame_DebugData, InText: any): TG.Script_VallhundGame_DebugButtonData
---@field AddButtonAsGameplayTag fun(self: TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary, InDebugData: TG.Script_VallhundGame_DebugData, InText: any, InTagCategory: any): TG.Script_VallhundGame_DebugButtonData
---@field AddButtonAsInt fun(self: TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary, InDebugData: TG.Script_VallhundGame_DebugData, InText: any): TG.Script_VallhundGame_DebugButtonData
---@field AddButtonAsToggle fun(self: TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary, InDebugData: TG.Script_VallhundGame_DebugData, InText: any, StartValue: boolean): TG.Script_VallhundGame_DebugButtonData
---@field AddButtonAsVoid fun(self: TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary, InDebugData: TG.Script_VallhundGame_DebugData, ButtonName: any): TG.Script_VallhundGame_DebugButtonData
---@field AddDebugContext fun(self: TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary, DebugMenu: any, WorldContextObject: any)
---@field AddParagraph fun(self: TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary, InDebugData: TG.Script_VallhundGame_DebugData, InParagraph: any)
---@field AddTitleWithParagraph fun(self: TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary, InDebugData: TG.Script_VallhundGame_DebugData, InTitleWithParagraph: TG.Script_VallhundGame_TitleWithParagraph)
---@field GetTitleWithParagraph fun(self: TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary, InOptionalTitleText: any): TG.Script_VallhundGame_TitleWithParagraph
---@field RemoveDebugContext fun(self: TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary, DebugMenu: any, WorldContextObject: any)
---@field SanitizeFloatToText fun(self: TG.Script_VallhundGame_VallhundDebugMenuFunctionLibrary, InFloat: number, InMinFractionalUnits: integer): any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundDebugMenuSubsystem
---@class TG.Script_VallhundGame_VallhundDebugMenuSubsystem
---@field DebugDataInterfaces any
---@field AddDebugMenuInterface fun(self: TG.Script_VallhundGame_VallhundDebugMenuSubsystem, InInterface: any)
---@field RemoveDebugMenuInterface fun(self: TG.Script_VallhundGame_VallhundDebugMenuSubsystem, InInterface: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundDeveloperSettings
---@class TG.Script_VallhundGame_VallhundDeveloperSettings
---@field CheatsToRun any
---@field DeveloperCulture string
---@field EnableCheatsToRun boolean
---@field SkipLoadingCosmeticBackgroundsInPIE boolean
---@field TestFullGameFlowInPIE boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundDevelopmentStatics
---@class TG.Script_VallhundGame_VallhundDevelopmentStatics
---@field ShouldLoadCosmeticBackgrounds fun(self: TG.Script_VallhundGame_VallhundDevelopmentStatics): boolean
---@field ShouldRunGameFlowInPIE fun(self: TG.Script_VallhundGame_VallhundDevelopmentStatics, WorldContextObject: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundEditorNavSystem
---@class TG.Script_VallhundGame_VallhundEditorNavSystem
---@field Activated boolean
---@field ClimbFrom any
---@field ClimbTo any
---@field ClosedSetPathPointPointSize number
---@field CurrentGridTile any
---@field DebugTickInterval number
---@field DrawStartAndEndLocation boolean
---@field EndPathLocation any
---@field FindClosestGridTilePartAndTile boolean
---@field FindClosestGroundDirection boolean
---@field FindOnlyOpenArea boolean
---@field FocusLocation any
---@field FocusLocationGridTile any
---@field FocusLocationOctreeTile any
---@field FocusLocationTile any
---@field FocusWorldLocation any
---@field ForceTickInGame boolean
---@field GetAllOctreeTileSizesByLocation boolean
---@field GridPathPointBoxSizeMultiplier number
---@field GridPathPointPointSize number
---@field GridPathPointThickness number
---@field GridSearches integer
---@field GridUpdateInterval number
---@field HeightOffset number
---@field MaxRange number
---@field MinRange number
---@field NavDebugData TG.Script_VallhundGame_NavDebugData
---@field NavGenerationData TG.Script_VallhundGame_NavGenerationDataAsset
---@field NavGridSystemController TG.Script_VallhundGame_VallhundNavGridSystemController
---@field OctreeSize integer
---@field OnlyUseDetailedCanWalkTo boolean
---@field PathColors any
---@field PathPointPointSize number
---@field RandomPointActor any
---@field RandomPointRadius number
---@field RootSceneComponent any
---@field ShowAllBorderTiles boolean
---@field ShowEnd boolean
---@field ShowFindNearbyGridsThreshold boolean
---@field ShowFocusedLocationAsTile boolean
---@field ShowOnlyFoundTile boolean
---@field ShowOnlySpecificTile boolean
---@field ShowPathTiles boolean
---@field ShowRandomPoint boolean
---@field ShowStart boolean
---@field ShowTargetTiles boolean
---@field ShowTilePosition boolean
---@field StartPathLocation any
---@field TestPath boolean
---@field TestPathResult string
---@field Tile any
---@field TryCalculatePath boolean
---@field TryClimbToDebug boolean
---@field ValidWorldGridIslandIds any
---@field VisualizeClosedSet boolean
---@field VisualizeRange boolean
---@field VisualizeSearchedGridTiles boolean
---@field FindRandomValidPoint fun(self: TG.Script_VallhundGame_VallhundEditorNavSystem)
---@field ResetGrid fun(self: TG.Script_VallhundGame_VallhundEditorNavSystem)
---@field ResetIsolatedLocation fun(self: TG.Script_VallhundGame_VallhundEditorNavSystem)
---@field RunOnce fun(self: TG.Script_VallhundGame_VallhundEditorNavSystem)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundEngineBlueprintFunctionLibrary
---@class TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary
---@field FindFirstClass fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary, ClassName: string): any
---@field GetBranchName fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary, WithStreamRoot: boolean): string
---@field GetBuildConfiguration fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary): integer
---@field GetBuildDate fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary): string
---@field GetBuildDateAndTime fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary): string
---@field GetCurrentChangelist fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary): string
---@field GetExtendedEngineVersion fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary): string
---@field GetPrimaryAssetType fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary, Object: any): any
---@field GetPrimaryAssetTypeHash fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary, Key: any): integer
---@field IsRunningInEditor fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary): boolean
---@field IsShippingOrTest fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary): boolean
---@field ToString fun(self: TG.Script_VallhundGame_VallhundEngineBlueprintFunctionLibrary, BuildConfiguration: integer): string
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundEnvironmentActor
---@class TG.Script_VallhundGame_VallhundEnvironmentActor
---@field OnAnyPropertyChangedDelegate any
---@field OnEnvironmentSettingsUpdated fun(self: TG.Script_VallhundGame_VallhundEnvironmentActor)
---@field OnEnvironmentSwitched fun(self: TG.Script_VallhundGame_VallhundEnvironmentActor)
---@field TriggerEnvironmentSettingsUpdated fun(self: TG.Script_VallhundGame_VallhundEnvironmentActor)
---@field TriggerEnvironmentSwitched fun(self: TG.Script_VallhundGame_VallhundEnvironmentActor)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundExternalMover
---@class TG.Script_VallhundGame_VallhundExternalMover
---@field ActorLeavesMover fun(self: TG.Script_VallhundGame_VallhundExternalMover, Actor: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundFrontendStateComponent
---@class TG.Script_VallhundGame_VallhundFrontendStateComponent
---@field MainScreenClass any
---@field PressStartScreenClass any
---@field OnUserInitialized fun(self: TG.Script_VallhundGame_VallhundFrontendStateComponent, UserInfo: any, bSuccess: boolean, Error: any, RequestedPrivilege: integer, OnlineContext: integer)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGASFunctionLibrary
---@class TG.Script_VallhundGame_VallhundGASFunctionLibrary
---@field AbilityTargetDataFromClimbTarget fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Data: TG.Script_VallhundGame_OL_ClimbData): any
---@field AbilityTargetDataFromInteractableTarget fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Data: TG.Script_VallhundGame_OL_InteractableTargetData): any
---@field AbilityTargetDataFromInventoryItemTarget fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Data: TG.Script_VallhundGame_OL_InventoryItemTargetData): any
---@field AbilityTargetDataFromRangedFireTarget fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Data: TG.Script_VallhundGame_OL_RangedFireTargetData): any
---@field AddTargetDataHandle fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, EventData: any, TargetDataHandle: any)
---@field DoesGameplayEffectModifyAttribute fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, GameplayEffect: any, Attribute: any): boolean
---@field Equal_GameplayAbilitySpecHandle fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, A: any, B: any): boolean
---@field FindGameplayEffectSpecFromGEHandle fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, ActiveGameplayEffectHandle: any, Spec: any, bIncludeInhibited: boolean): boolean
---@field GetActiveGEHandlesWithEqualClassAndLevel fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, AbilitySystemComponent: any, ActiveGEHandleToCompare: any): any
---@field GetActiveGameplayEffectLevel fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, ActiveHandle: any): any
---@field GetAllActiveGameplayEffectSpecs fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, AbilitySystemComponent: any, OutSpecCopies: any)
---@field GetGameplayEffectSpecFromActiveEffectSpecHandle fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, AbilitySystemComponent: any, ActiveGameplayEffectHandle: any): any
---@field GetMontageSectionLength fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Montage: any, MontageSectionName: any): number
---@field GetOwnedGameplayTags fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Object: any): any
---@field HasAllMatchingGameplayTags fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Object: any, TagContainer: any): boolean
---@field HasAnyExactMatchingGameplayTags fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Object: any, TagContainer: any): boolean
---@field HasAnyMatchingGameplayTags fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Object: any, TagContainer: any): boolean
---@field HasDuration fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, GameplayEffect: any): boolean
---@field HasExactMatchingGameplayTag fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Object: any, TagToCheck: any): boolean
---@field HasMatchingGameplayTag fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Object: any, TagToCheck: any): boolean
---@field IsBlockedByTag fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, Actor: any, Tag: any): boolean
---@field RequestAllGameplayTags fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, TagContainer: any, OnlyIncludeDictionaryTags: boolean)
---@field ResetAttributesBaseToDefaultValue fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, AbilitySystemComponent: TG.Script_VallhundGame_VallhundAbilitySystemComponent)
---@field TryGetClimbTargetByHandle fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, TargetDataHandle: any, OutData: TG.Script_VallhundGame_GameplayAbilityTargetData_ClimbData): boolean
---@field TryGetInteractableDataByHandle fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, TargetDataHandle: any, OutInteractableTarget: TG.Script_VallhundGame_GameplayAbilityTargetData_InteractableData): boolean
---@field TryGetRangedFireTargetByHandle fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, TargetDataHandle: any, OutLocationInfo: TG.Script_VallhundGame_GameplayAbilityTargetData_RangedFireTarget): boolean
---@field TryGetTargetingClimbData fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, EventData: any, OutClimbData: TG.Script_VallhundGame_GameplayAbilityTargetData_ClimbData): boolean
---@field TryGetTargetingInteractableData fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, EventData: any, OutInteractableTarget: TG.Script_VallhundGame_GameplayAbilityTargetData_InteractableData): boolean
---@field TryGetTargetingInventoryItemTarget fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, EventData: any, OutInventoryItemTarget: TG.Script_VallhundGame_GameplayAbilityTargetData_InventoryItemTarget): boolean
---@field TryGetTargetingLocationInfo fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, EventData: any, OutLocationInfo: any): boolean
---@field TryGetTargetingRangedFireTarget fun(self: TG.Script_VallhundGame_VallhundGASFunctionLibrary, EventData: any, OutInventoryItemTarget: TG.Script_VallhundGame_GameplayAbilityTargetData_RangedFireTarget): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGameFlowStateComponent
---@class TG.Script_VallhundGame_VallhundGameFlowStateComponent
---@field MapToTravel any
---@field NextGameMode string
---@field ReadyScreen any
---@field OnPlayerControllerLayoutCheck fun(self: TG.Script_VallhundGame_VallhundGameFlowStateComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGameInstance
---@class TG.Script_VallhundGame_VallhundGameInstance
---@field CurrentMap any
---@field MainMap any
---@field GenericHostGame fun(self: TG.Script_VallhundGame_VallhundGameInstance, HostingPlayer: any, ExtraArgs: any, Map: any): any
---@field GetCurrentMap fun(self: TG.Script_VallhundGame_VallhundGameInstance): any
---@field HostGameFromSave fun(self: TG.Script_VallhundGame_VallhundGameInstance, PlayerController: any, SaveFileInfo: TG.Script_OLSaveLoad_OL_SaveFileInfo, WorldInfo: TG.Script_VallhundGame_OL_WorldInfo): any
---@field HostGameNoLobby fun(self: TG.Script_VallhundGame_VallhundGameInstance, HostingPlayer: any, Map: any): any
---@field HostGameWithLobby fun(self: TG.Script_VallhundGame_VallhundGameInstance, HostingPlayer: any, Map: any): any
---@field OnCreateSessionComplete fun(self: TG.Script_VallhundGame_VallhundGameInstance, InResult: any)
---@field OnLoadingScreenVisibilityChanged fun(self: TG.Script_VallhundGame_VallhundGameInstance, bIsVisible: boolean)
---@field OnLocalSettingsApplied fun(self: TG.Script_VallhundGame_VallhundGameInstance)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGameMode
---@class TG.Script_VallhundGame_VallhundGameMode
---@field AutoSaveComponent TG.Script_VallhundGame_OL_AutoSaveComponent
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGameState
---@class TG.Script_VallhundGame_VallhundGameState
---@field LoreComponent TG.Script_VallhundGame_OL_LoreComponent
---@field MapManager TG.Script_VallhundGame_OL_GeneratedWorldMapManager
---@field PCGSaveComponent TG.Script_VallhundGame_OL_PCGSaveComponent
---@field ServerFPS number
---@field SpawnPointRegistryComponent TG.Script_OLPlayerStart_OL_SpawnPointRegistryComponent
---@field GetGlobalMapManager fun(self: TG.Script_VallhundGame_VallhundGameState, WorldContextObject: any): TG.Script_VallhundGame_OL_GeneratedWorldMapManager
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGameStateActorComponent
---@class TG.Script_VallhundGame_VallhundGameStateActorComponent
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGameUIManagerSubsystem
---@class TG.Script_VallhundGame_VallhundGameUIManagerSubsystem
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGameViewportClient
---@class TG.Script_VallhundGame_VallhundGameViewportClient
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGameplayAbility
---@class TG.Script_VallhundGame_VallhundGameplayAbility
---@field AbilityInputAction TG.Script_VallhundGame_OL_AbilityInputAction
---@field ActivationPolicy integer
---@field AdditionalCosts any
---@field DisplayName any
---@field OnPostGameplayAbilityEnded any
---@field ShouldTick boolean
---@field ShouldTickWhileInactive boolean
---@field ShownUITag any
---@field TickInterval number
---@field AddAbilityTrigger fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any, SourceType: integer)
---@field AddActivationBlockedTag fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any)
---@field AddActivationOwnedTag fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any)
---@field AddActivationRequiredTag fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any)
---@field AddCancelAbilitiesWithTag fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any)
---@field AddSourceBlockedTag fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any)
---@field AddSourceRequiredTag fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any)
---@field AddStatTagStack fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any, StackCount: number)
---@field AddTargetBlockedTag fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any)
---@field AddTargetRequiredTag fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any)
---@field BindToAbilityTargetDelegate fun(self: TG.Script_VallhundGame_VallhundGameplayAbility)
---@field BindToEndAbility fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Object: any, FunctionName: any)
---@field FindInputAction fun(self: TG.Script_VallhundGame_VallhundGameplayAbility): any
---@field GetAbilitySpec fun(self: TG.Script_VallhundGame_VallhundGameplayAbility): any
---@field GetAbilityTagsContainer fun(self: TG.Script_VallhundGame_VallhundGameplayAbility): any
---@field GetCurrentPredictionKey fun(self: TG.Script_VallhundGame_VallhundGameplayAbility): integer
---@field GetDisplayName fun(self: TG.Script_VallhundGame_VallhundGameplayAbility): any
---@field GetIsActive fun(self: TG.Script_VallhundGame_VallhundGameplayAbility): boolean
---@field GetStatTagStackCount fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any): number
---@field GetTickInterval fun(self: TG.Script_VallhundGame_VallhundGameplayAbility): number
---@field GetWouldActivateTrigger fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any): boolean
---@field HasAbilityTrigger fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any, SourceType: integer): boolean
---@field IsInputBound fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, InInputAction: any): boolean
---@field K2_GetInstancingPolicy fun(self: TG.Script_VallhundGame_VallhundGameplayAbility): integer
---@field K2_GetNetExecutionPolicy fun(self: TG.Script_VallhundGame_VallhundGameplayAbility): integer
---@field K2_GetReplicationPolicy fun(self: TG.Script_VallhundGame_VallhundGameplayAbility): integer
---@field OnControllerChanged_Response fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Pawn: any, OldController: any, NewController: any)
---@field OnInputHeld fun(self: TG.Script_VallhundGame_VallhundGameplayAbility)
---@field OnInputHeldByTags fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, InInputTagContainer: any)
---@field OnInputPressed fun(self: TG.Script_VallhundGame_VallhundGameplayAbility)
---@field OnInputPressedByTags fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, InInputTagContainer: any)
---@field OnInputReleased fun(self: TG.Script_VallhundGame_VallhundGameplayAbility)
---@field OnInputReleasedByTags fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, InInputTagContainer: any)
---@field ReceiveOnGiveAbility fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, ActorInfo: any, Spec: any)
---@field ReceiveOnRemoveAbility fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Spec: any)
---@field ReceiveOnTargetDataReady fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, GameplayAbilityTargetDataHandle: any, GameplayTag: any)
---@field ReceiveTickAbility fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, DeltaTime: number)
---@field RemoveStatTagStack fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, Tag: any, StackCount: number)
---@field SendTargetDataToServer fun(self: TG.Script_VallhundGame_VallhundGameplayAbility, InData: any, InEventTag: any)
---@field TryGetAssociatedItem fun(self: TG.Script_VallhundGame_VallhundGameplayAbility): TG.Script_VallhundGame_OL_InventoryItemInstance
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGameplayEffect
---@class TG.Script_VallhundGame_VallhundGameplayEffect
---@field AddGEComponent fun(self: TG.Script_VallhundGame_VallhundGameplayEffect, GameplayEffectComponent: any)
---@field GetExecutions fun(self: TG.Script_VallhundGame_VallhundGameplayEffect): any
---@field OnTryGetSpecDisplayName fun(self: TG.Script_VallhundGame_VallhundGameplayEffect, Spec: any, Text: any): boolean
---@field TryGetSpecDisplayName fun(self: TG.Script_VallhundGame_VallhundGameplayEffect, Spec: any, Text: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGameplayEffectsSettings
---@class TG.Script_VallhundGame_VallhundGameplayEffectsSettings
---@field GEAttackInProgress any
---@field GECharacterTag any
---@field GEDealHitForceFeedback any
---@field GEDealKnockback any
---@field GEDealPostureDamage any
---@field GEModifyStamina any
---@field Get fun(self: TG.Script_VallhundGame_VallhundGameplayEffectsSettings): TG.Script_VallhundGame_VallhundGameplayEffectsSettings
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGauntletControllerBase
---@class TG.Script_VallhundGame_VallhundGauntletControllerBase
---@field GauntletSettings TG.Script_VallhundGame_VallhundGauntletControllerSettings
---@field Test TG.Script_VallhundGame_VallhundGauntletStateTest
---@field OnLoadingScreenVisibilityChanged fun(self: TG.Script_VallhundGame_VallhundGauntletControllerBase, bNewVisibility: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGauntletControllerSettings
---@class TG.Script_VallhundGame_VallhundGauntletControllerSettings
---@field GauntletControllerData any
---@field ID any
---@field OwningGauntlet any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGauntletController_Benchmark
---@class TG.Script_VallhundGame_VallhundGauntletController_Benchmark: TG.Script_VallhundGame_VallhundGauntletControllerBase
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGauntletController_SpawnCharacter
---@class TG.Script_VallhundGame_VallhundGauntletController_SpawnCharacter: TG.Script_VallhundGame_VallhundGauntletControllerBase
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGauntletStateTest
---@class TG.Script_VallhundGame_VallhundGauntletStateTest
---@field GetGauntletSettings fun(self: TG.Script_VallhundGame_VallhundGauntletStateTest): TG.Script_VallhundGame_VallhundGauntletControllerSettings
---@field ReceiveBeginTest fun(self: TG.Script_VallhundGame_VallhundGauntletStateTest)
---@field ReceiveOnPostMapChange fun(self: TG.Script_VallhundGame_VallhundGauntletStateTest, World: any)
---@field ReceiveTick fun(self: TG.Script_VallhundGame_VallhundGauntletStateTest, DeltaTime: number, TimeInCurrentState: number)
---@field TestFinished fun(self: TG.Script_VallhundGame_VallhundGauntletStateTest, IsSuccess: boolean, Reason: string)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundGridNode
---@class TG.Script_VallhundGame_VallhundGridNode
---@field GCost number
---@field HCost number
---@field Tile TG.Script_VallhundGame_NodeDetail
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundHUD
---@class TG.Script_VallhundGame_VallhundHUD
---@field OnNewPlayerPawnSet any
---@field InitializeHUD fun(self: TG.Script_VallhundGame_VallhundHUD)
---@field OnNewPlayerPawnSetDelegate fun(self: TG.Script_VallhundGame_VallhundHUD): any
---@field OnPlayerStateChanged fun(self: TG.Script_VallhundGame_VallhundHUD, InPawn: any, InNewPlayerState: any)
---@field OnPossessedPawnChanged fun(self: TG.Script_VallhundGame_VallhundHUD, OldPawn: any, NewPawn: any)
---@field ResetHUD fun(self: TG.Script_VallhundGame_VallhundHUD)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundInputAction
---@class TG.Script_VallhundGame_VallhundInputAction
---@field InputAction any
---@field InputTag any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundInputComponent
---@class TG.Script_VallhundGame_VallhundInputComponent
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundInputConfig
---@class TG.Script_VallhundGame_VallhundInputConfig
---@field AbilityInputActions any
---@field NativeInputActions any
---@field FindAbilityInputActionForTag fun(self: TG.Script_VallhundGame_VallhundInputConfig, InputTag: any, bLogNotFound: boolean): any
---@field FindNativeInputActionForTag fun(self: TG.Script_VallhundGame_VallhundInputConfig, InputTag: any, bLogNotFound: boolean): any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundInteractableComponent
---@class TG.Script_VallhundGame_VallhundInteractableComponent: TG.Script_VallhundGame_OL_ActorComponent
---@field GetCanBeInteractedWith fun(self: TG.Script_VallhundGame_VallhundInteractableComponent): boolean
---@field SetCanBeInteractedWith fun(self: TG.Script_VallhundGame_VallhundInteractableComponent, NewValue: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundInventoryComponent
---@class TG.Script_VallhundGame_VallhundInventoryComponent: TG.Script_VallhundGame_OL_CharacterActorComponent
---@field InventoryItems any
---@field InventoryUpdatedDelegate any
---@field AddInventoryItem fun(self: TG.Script_VallhundGame_VallhundInventoryComponent, NewItemId: any, AddedAmount: integer)
---@field GetInventoryItems fun(self: TG.Script_VallhundGame_VallhundInventoryComponent): any
---@field GetItemCount fun(self: TG.Script_VallhundGame_VallhundInventoryComponent, ItemId: any): integer
---@field HasItem fun(self: TG.Script_VallhundGame_VallhundInventoryComponent, ItemId: any): boolean
---@field HasItemCount fun(self: TG.Script_VallhundGame_VallhundInventoryComponent, ItemId: any, Count: integer): boolean
---@field OnRep_InventoryItems fun(self: TG.Script_VallhundGame_VallhundInventoryComponent)
---@field RemoveAllItemsOfId fun(self: TG.Script_VallhundGame_VallhundInventoryComponent, ItemIdToRemove: any)
---@field RemoveInventoryItem fun(self: TG.Script_VallhundGame_VallhundInventoryComponent, ItemIdToRemove: any, AmountToRemove: integer)
---@field ServerAddInventoryItem fun(self: TG.Script_VallhundGame_VallhundInventoryComponent, NewItem: any, AddedAmount: integer)
---@field ServerRemoveAllItemsOfId fun(self: TG.Script_VallhundGame_VallhundInventoryComponent, ItemToRemove: any)
---@field ServerRemoveInventoryItem fun(self: TG.Script_VallhundGame_VallhundInventoryComponent, ItemToRemove: any, AmountToRemove: integer)
---@field SetInventoryItems fun(self: TG.Script_VallhundGame_VallhundInventoryComponent, NewInventory: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundKotteNavigation
---@class TG.Script_VallhundGame_VallhundKotteNavigation
---@field NavGridSystemController TG.Script_VallhundGame_VallhundNavGridSystemController
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundKotteNavigationSubsystem
---@class TG.Script_VallhundGame_VallhundKotteNavigationSubsystem
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundLevelComponent
---@class TG.Script_VallhundGame_VallhundLevelComponent: TG.Script_VallhundGame_VallhundGameStateActorComponent
---@field ReceiveGetDebugData fun(self: TG.Script_VallhundGame_VallhundLevelComponent, DebugData: TG.Script_VallhundGame_DebugData)
---@field ReceiveOnDebugMenuButtonPressed fun(self: TG.Script_VallhundGame_VallhundLevelComponent, DebugData: TG.Script_VallhundGame_DebugButtonData)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundLocalPlayer
---@class TG.Script_VallhundGame_VallhundLocalPlayer
---@field SharedSettings TG.Script_VallhundGame_VallhundSettingsShared
---@field GetLocalSettings fun(self: TG.Script_VallhundGame_VallhundLocalPlayer): TG.Script_VallhundGame_VallhundSettingsLocal
---@field GetSharedSettings fun(self: TG.Script_VallhundGame_VallhundLocalPlayer): TG.Script_VallhundGame_VallhundSettingsShared
---@field K2_PlayerControllerReceived fun(self: TG.Script_VallhundGame_VallhundLocalPlayer, NewController: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundMeleeWeapon
---@class TG.Script_VallhundGame_VallhundMeleeWeapon
---@field CapsuleComponent any
---@field HitBoxes any
---@field SphereComponent any
---@field GetHitboxActive fun(self: TG.Script_VallhundGame_VallhundMeleeWeapon): boolean
---@field SetHitboxActive fun(self: TG.Script_VallhundGame_VallhundMeleeWeapon, Activate: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundMesh
---@class TG.Script_VallhundGame_VallhundMesh
---@field LocalTranform any
---@field MeshAsset any
---@field ShowInGame boolean
---@field TagStrings any
---@field Tags any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundMessageComponent
---@class TG.Script_VallhundGame_VallhundMessageComponent: TG.Script_VallhundGame_VallhundPlayerControllerActorComponent
---@field Client_ReceiveMessage fun(self: TG.Script_VallhundGame_VallhundMessageComponent, Message: string)
---@field Server_SendMessageToAllClients fun(self: TG.Script_VallhundGame_VallhundMessageComponent, Message: string)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundMoveRequest
---@class TG.Script_VallhundGame_VallhundMoveRequest
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundNavArea
---@class TG.Script_VallhundGame_VallhundNavArea
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundNavGrid
---@class TG.Script_VallhundGame_VallhundNavGrid
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundNavGridSystemController
---@class TG.Script_VallhundGame_VallhundNavGridSystemController
---@field CharacterToNavGenerationDataAsset any
---@field WorldGridControllers any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundNavigationComponent
---@class TG.Script_VallhundGame_VallhundNavigationComponent: TG.Script_VallhundGame_OL_CharacterActorComponent
---@field DebugMessages any
---@field PathFollower TG.Script_VallhundGame_VallhundPathFollower
---@field RequestID any
---@field AddOnScreenNavigationStateMessage fun(self: TG.Script_VallhundGame_VallhundNavigationComponent, InText: string, Duration: number, Key: integer)
---@field ReceiveOnPathFinished fun(self: TG.Script_VallhundGame_VallhundNavigationComponent, InType: integer)
---@field RemoveOnScreenNavigationStateMessage fun(self: TG.Script_VallhundGame_VallhundNavigationComponent, Key: integer)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundNavigationDeveloperSettings
---@class TG.Script_VallhundGame_VallhundNavigationDeveloperSettings
---@field AirBorderTiles TG.Script_VallhundGame_NavDebugData_Values
---@field AirGridTileAirConnections TG.Script_VallhundGame_NavDebugData_Values
---@field AirGridTileConnections TG.Script_VallhundGame_NavDebugData_Values
---@field AirTileToGroundFlowField TG.Script_VallhundGame_NavDebugData_Values
---@field AirToGroundTileConnections TG.Script_VallhundGame_NavDebugData_Values
---@field ClimbToAlgorithm TG.Script_VallhundGame_NavDebugData_Values
---@field ClimbingConnectionPoints TG.Script_VallhundGame_NavDebugData_Values
---@field ClimbingConnections TG.Script_VallhundGame_NavDebugData_Values
---@field ClimbingTraces TG.Script_VallhundGame_NavDebugData_Values
---@field EnableKotteNav boolean
---@field GroundAndAirConnections TG.Script_VallhundGame_NavDebugData_Values
---@field GroundConnectionPoints TG.Script_VallhundGame_NavDebugData_Values
---@field GroundConnections TG.Script_VallhundGame_NavDebugData_Values
---@field GroundToAirTileConnections TG.Script_VallhundGame_NavDebugData_Values
---@field LoadedGrids TG.Script_VallhundGame_NavDebugData_Values
---@field MarkCountUntilTileRemoval integer
---@field MaxAStarLoops integer
---@field NavCostConfig TG.Script_VallhundGame_NavCostConfig
---@field NavigatableOctreeTileConnections TG.Script_VallhundGame_NavDebugData_Values
---@field NavigatableOctreeTiles TG.Script_VallhundGame_NavDebugData_Values
---@field NavigationInvokerGenerationRadius number
---@field NavigationInvokerRemovalRadius number
---@field NeighborBorderAirTiles TG.Script_VallhundGame_NavDebugData_Values
---@field NonOverlappingOctreeTiles TG.Script_VallhundGame_NavDebugData_Values
---@field OctreeCornerTiles TG.Script_VallhundGame_NavDebugData_Values
---@field OverlappingNeighboringTiles TG.Script_VallhundGame_NavDebugData_Values
---@field OverlappingOctreeTiles TG.Script_VallhundGame_NavDebugData_Values
---@field PathDirectionDegreeSensitivity number
---@field PopulateClosedSet boolean
---@field PreallocateEstimations boolean
---@field StuckTeleportTimeThreshold number
---@field SurfaceAnalyzeWorkerStartPoolCount integer
---@field Use2DHeuristics boolean
---@field VoxelLandscapeCollisionInvokerRadius number
---@field VoxelLandscapeNavigationInvokerRadius number
---@field WorldGridTaskWorkerStartPoolCount integer
---@field Get fun(self: TG.Script_VallhundGame_VallhundNavigationDeveloperSettings): TG.Script_VallhundGame_VallhundNavigationDeveloperSettings
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundNavigationFunctionLibrary
---@class TG.Script_VallhundGame_VallhundNavigationFunctionLibrary
---@field IsCharacterReachable fun(self: TG.Script_VallhundGame_VallhundNavigationFunctionLibrary, FromCharacter: any, ToCharacter: any): boolean
---@field IsLocationReachable fun(self: TG.Script_VallhundGame_VallhundNavigationFunctionLibrary, FromCharacter: any, InEndLocation: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundNetworkFunctionLibrary
---@class TG.Script_VallhundGame_VallhundNetworkFunctionLibrary
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundNode
---@class TG.Script_VallhundGame_VallhundNode
---@field CameFrom TG.Script_VallhundGame_TilePartRef
---@field ExactPosition any
---@field GCost number
---@field HCost number
---@field Tile TG.Script_VallhundGame_VallhundTile
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundNullpointerTest
---@class TG.Script_VallhundGame_VallhundNullpointerTest: TG.Script_VallhundGame_VallhundGameStateActorComponent
---@field PointerWithUproperty_UCLASS any
---@field StructWithUproperty TG.Script_VallhundGame_IsPointerValidStruct
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundOctreeGrid
---@class TG.Script_VallhundGame_VallhundOctreeGrid
---@field Depth integer
---@field OctreeTile TG.Script_VallhundGame_VallhundOctreeTile
---@field Overlaps any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundOctreeTile
---@class TG.Script_VallhundGame_VallhundOctreeTile
---@field Size integer
---@field Tile TG.Script_VallhundGame_VallhundTile
---@field TileSize integer
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPCGSpawnLevelInstance
---@class TG.Script_VallhundGame_VallhundPCGSpawnLevelInstance
---@field Level any
---@field StreamingGridName any
---@field bUseRotation boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPathConnection
---@class TG.Script_VallhundGame_VallhundPathConnection
---@field ConnectingPoint any
---@field ConnectionCost number
---@field ConnectionDistance number
---@field ConnectionNormal any
---@field FromPoint any
---@field NormalizedDirection any
---@field PathConnection integer
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPathFollower
---@class TG.Script_VallhundGame_VallhundPathFollower
---@field AgentHalfHeight number
---@field AgentRadius number
---@field AgentRadiusMultiplier number
---@field BlockDetectionDistance number
---@field BlockDetectionInterval number
---@field BlockDetectionSampleCount integer
---@field BlockedCount integer
---@field Character any
---@field HasMovementAuthority boolean
---@field InputScale number
---@field InputVector any
---@field LastSampleTime number
---@field LocationSamples any
---@field MinimumBlockCountUntilNotification integer
---@field NavigationComponent any
---@field NextSampleIdx integer
---@field PathSegmentData TG.Script_VallhundGame_PathSegmentData
---@field UseBlockDetection boolean
---@field IsBlocked fun(self: TG.Script_VallhundGame_VallhundPathFollower): boolean
---@field IsClimbing fun(self: TG.Script_VallhundGame_VallhundPathFollower): boolean
---@field ReceiveOnFollowPathSegment fun(self: TG.Script_VallhundGame_VallhundPathFollower, DeltaTime: number, InPathSegmentData: TG.Script_VallhundGame_PathSegmentData): any
---@field ReceiveOnInitialize fun(self: TG.Script_VallhundGame_VallhundPathFollower)
---@field ReceiveOnIsBlocked fun(self: TG.Script_VallhundGame_VallhundPathFollower)
---@field ReceiveOnTick fun(self: TG.Script_VallhundGame_VallhundPathFollower, DeltaTime: number)
---@field ReportMovementIsBlocked fun(self: TG.Script_VallhundGame_VallhundPathFollower)
---@field RequestJump fun(self: TG.Script_VallhundGame_VallhundPathFollower)
---@field RequestStopClimb fun(self: TG.Script_VallhundGame_VallhundPathFollower)
---@field SetInputScale fun(self: TG.Script_VallhundGame_VallhundPathFollower, InInputScale: number)
---@field StopPathing fun(self: TG.Script_VallhundGame_VallhundPathFollower)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPathTileData
---@class TG.Script_VallhundGame_VallhundPathTileData
---@field CostToEnter number
---@field ImpactPointLocations any
---@field ImpactPointNormals any
---@field IsBorderTile boolean
---@field IsClimbable boolean
---@field IslandId integer
---@field NeighborCost number
---@field NumberOfDirections integer
---@field SurfaceTypes any
---@field Tile TG.Script_VallhundGame_VallhundTile
---@field TileSize integer
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPawn
---@class TG.Script_VallhundGame_VallhundPawn
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPawnFunctionLibrary
---@class TG.Script_VallhundGame_VallhundPawnFunctionLibrary
---@field GetAllPlayerPawns fun(self: TG.Script_VallhundGame_VallhundPawnFunctionLibrary, WorldContextObject: any): any
---@field GetLocalPlayerPawn fun(self: TG.Script_VallhundGame_VallhundPawnFunctionLibrary, WorldContextObject: any): any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPerformanceDebugMenu
---@class TG.Script_VallhundGame_VallhundPerformanceDebugMenu
---@field TryStartTimer fun(self: TG.Script_VallhundGame_VallhundPerformanceDebugMenu, TimerName: any, InCategory: any)
---@field TryStopTimer fun(self: TG.Script_VallhundGame_VallhundPerformanceDebugMenu, TimerName: any, InCategory: any): number
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPerformanceDisplay
---@class TG.Script_VallhundGame_VallhundPerformanceDisplay
---@field Interval number
---@field PerformanceTrackers any
---@field PrintOnScreen boolean
---@field PrintToLog boolean
---@field ShowAverage boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPerformanceFunctionLibrary
---@class TG.Script_VallhundGame_VallhundPerformanceFunctionLibrary
---@field GetPerformance fun(self: TG.Script_VallhundGame_VallhundPerformanceFunctionLibrary, TimerName: any, InCategory: any): string
---@field StartTimer fun(self: TG.Script_VallhundGame_VallhundPerformanceFunctionLibrary, TimerName: any, InCategory: any)
---@field StopTimer fun(self: TG.Script_VallhundGame_VallhundPerformanceFunctionLibrary, TimerName: any, InCategory: any): number
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPerformanceSettings
---@class TG.Script_VallhundGame_VallhundPerformanceSettings
---@field DesktopFrameRateLimits any
---@field PerPlatformSettings any
---@field UserFacingPerformanceStats any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPerformanceStatGroup
---@class TG.Script_VallhundGame_VallhundPerformanceStatGroup
---@field AllowedStats any
---@field VisibilityQuery any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPerformanceStatSubsystem
---@class TG.Script_VallhundGame_VallhundPerformanceStatSubsystem
---@field GetCachedStat fun(self: TG.Script_VallhundGame_VallhundPerformanceStatSubsystem, Stat: integer): number
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPhysicalMaterial
---@class TG.Script_VallhundGame_VallhundPhysicalMaterial
---@field ClimbingDifficulty number
---@field NaturalShelterFactor number
---@field GetClimbingDifficulty fun(self: TG.Script_VallhundGame_VallhundPhysicalMaterial): number
---@field GetNaturalShelterFactor fun(self: TG.Script_VallhundGame_VallhundPhysicalMaterial): number
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPlatformEmulationSettings
---@class TG.Script_VallhundGame_VallhundPlatformEmulationSettings
---@field AdditionalPlatformTraitsToEnable any
---@field AdditionalPlatformTraitsToSuppress any
---@field ApplyDeviceProfilesInPIE boolean
---@field ApplyFrameRateSettingsInPIE boolean
---@field ApplyFrontEndPerformanceOptionsInPIE boolean
---@field PretendBaseDeviceProfile any
---@field PretendPlatform any
---@field GetKnownDeviceProfiles fun(self: TG.Script_VallhundGame_VallhundPlatformEmulationSettings): any
---@field GetKnownPlatformIds fun(self: TG.Script_VallhundGame_VallhundPlatformEmulationSettings): any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPlatformSpecificRenderingSettings
---@class TG.Script_VallhundGame_VallhundPlatformSpecificRenderingSettings
---@field DefaultDeviceProfileSuffix string
---@field FramePacingMode integer
---@field MobileFrameRateLimits any
---@field UserFacingDeviceProfileOptions any
---@field bSupportsAutomaticVideoQualityBenchmark boolean
---@field bSupportsGranularVideoQualitySettings boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPlayerController
---@class TG.Script_VallhundGame_VallhundPlayerController
---@field CustomizationScreenComponent TG.Script_VallhundGame_OL_CustomizationScreenComponent
---@field DialogueComponent TG.Script_VallhundGame_OL_PlayerDialogueComponent
---@field LocationGenSource TG.Script_OLLocations_OL_LocationGenSource
---@field PlayerSpawnComponent TG.Script_VallhundGame_OL_PlayerSpawnComponent
---@field ClientGenericPlayerInitialization fun(self: TG.Script_VallhundGame_VallhundPlayerController)
---@field ClientReceiveWelcomeMessage fun(self: TG.Script_VallhundGame_VallhundPlayerController, PlayerName: string)
---@field GetVallhundAbilitySystemComponent fun(self: TG.Script_VallhundGame_VallhundPlayerController): TG.Script_VallhundGame_VallhundAbilitySystemComponent
---@field K2_GenericPlayerInitialization fun(self: TG.Script_VallhundGame_VallhundPlayerController)
---@field ReceiveHandleWelcomeMessage fun(self: TG.Script_VallhundGame_VallhundPlayerController, PlayerName: string)
---@field ToggleShowMouseCursor fun(self: TG.Script_VallhundGame_VallhundPlayerController, NewShow: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPlayerControllerActorComponent
---@class TG.Script_VallhundGame_VallhundPlayerControllerActorComponent
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPlayerFunctionLibrary
---@class TG.Script_VallhundGame_VallhundPlayerFunctionLibrary
---@field GetAllPlayerControllers fun(self: TG.Script_VallhundGame_VallhundPlayerFunctionLibrary, WorldContextObject: any): any
---@field GetAllValidPlayerStates fun(self: TG.Script_VallhundGame_VallhundPlayerFunctionLibrary, WorldContextObject: any): any
---@field GetLocalPlayer fun(self: TG.Script_VallhundGame_VallhundPlayerFunctionLibrary, Controller: any): any
---@field GetLocalPlayerController fun(self: TG.Script_VallhundGame_VallhundPlayerFunctionLibrary, WorldContextObject: any): any
---@field GetRandomPlayer fun(self: TG.Script_VallhundGame_VallhundPlayerFunctionLibrary, WorldContextObject: any): TG.Script_VallhundGame_VallhundPlayerController
---@field GetVallhundPlayerController fun(self: TG.Script_VallhundGame_VallhundPlayerFunctionLibrary, InPawn: any): TG.Script_VallhundGame_VallhundPlayerController
---@field ToggleShowMouseCursor fun(self: TG.Script_VallhundGame_VallhundPlayerFunctionLibrary, InPawn: any, NewShow: boolean, Caller: string)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPlayerJoinFlowComponent
---@class TG.Script_VallhundGame_VallhundPlayerJoinFlowComponent
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPlayerState
---@class TG.Script_VallhundGame_VallhundPlayerState
---@field OnPlayerNameUpdated any
---@field PlayerSaveComponent TG.Script_OLSaveLoad_OL_PlayerSaveComponent
---@field UIVisibilityComponent TG.Script_VallhundGame_OL_UIVisibilityComponent
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPrimaryAssetFunctionLibrary
---@class TG.Script_VallhundGame_VallhundPrimaryAssetFunctionLibrary
---@field ConvertGameplayTagToPrimaryAssetId fun(self: TG.Script_VallhundGame_VallhundPrimaryAssetFunctionLibrary, OutAssetId: any, InAssetTag: any, TagIndents: integer): boolean
---@field GetGameplayTagFromClassName fun(self: TG.Script_VallhundGame_VallhundPrimaryAssetFunctionLibrary, ClassName: any, InCategoryTag: any): any
---@field GetPrimaryAssetType fun(self: TG.Script_VallhundGame_VallhundPrimaryAssetFunctionLibrary, InClass: any): any
---@field GetPrimaryDataAssetFromGameplayTag fun(self: TG.Script_VallhundGame_VallhundPrimaryAssetFunctionLibrary, InAssetTag: any, TagIndents: integer): any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundPrimaryDataAsset
---@class TG.Script_VallhundGame_VallhundPrimaryDataAsset
---@field AssetName any
---@field OverrideAssetName boolean
---@field TagIndentsAsType integer
---@field ForceUpdate fun(self: TG.Script_VallhundGame_VallhundPrimaryDataAsset)
---@field GetPrimaryAssetId fun(self: TG.Script_VallhundGame_VallhundPrimaryDataAsset): any
---@field K2_IsDataValid fun(self: TG.Script_VallhundGame_VallhundPrimaryDataAsset, OutError: string): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundQualityDeviceProfileVariant
---@class TG.Script_VallhundGame_VallhundQualityDeviceProfileVariant
---@field DeviceProfileSuffix string
---@field DisplayName any
---@field MinRefreshRate integer
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundResourceActor
---@class TG.Script_VallhundGame_VallhundResourceActor
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundResourceSpawnerActor
---@class TG.Script_VallhundGame_VallhundResourceSpawnerActor: TG.Script_VallhundGame_OL_DestructibleObject
---@field OwnedAssetTags any
---@field OnGetOwnedGameplayTags fun(self: TG.Script_VallhundGame_VallhundResourceSpawnerActor, TagContainer: any)
---@field ReceiveGetComponentBoundingBox fun(self: TG.Script_VallhundGame_VallhundResourceSpawnerActor, bNonColliding: boolean, bIncludeFromChildActors: boolean): any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundRopeElevator
---@class TG.Script_VallhundGame_VallhundRopeElevator: TG.Script_VallhundGame_VallhundExternalMover
---@field AbilitySystemComponent TG.Script_VallhundGame_VallhundAbilitySystemComponent
---@field BottomSphereComponent any
---@field CurrentGnomes any
---@field DistanceFromFloor number
---@field ElevatorDelay number
---@field ElevatorSpeedZ number
---@field FloorCheckDistance number
---@field InteractableComponent TG.Script_VallhundGame_VallhundInteractableComponent
---@field RopeElevatorAbility any
---@field RopeLengthAtScale1 number
---@field RopeMeshActor any
---@field TopCheckMargin number
---@field TopSphereComponent any
---@field OnInteract fun(self: TG.Script_VallhundGame_VallhundRopeElevator, InteractingActor: any)
---@field OnInteractWithConstCastHack fun(self: TG.Script_VallhundGame_VallhundRopeElevator, InteractingActor: any)
---@field ServerEnterState fun(self: TG.Script_VallhundGame_VallhundRopeElevator, NewState: integer, RopeLength: number)
---@field ServerOnInteract fun(self: TG.Script_VallhundGame_VallhundRopeElevator, InteractingActor: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundScalabilitySnapshot
---@class TG.Script_VallhundGame_VallhundScalabilitySnapshot
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundSettingsLocal
---@class TG.Script_VallhundGame_VallhundSettingsLocal
---@field AmbientVolume number
---@field AudioOutputDeviceId string
---@field ControlBusMap any
---@field ControlBusMix any
---@field ControllerPlatform any
---@field ControllerPreset any
---@field CurrentAppliedDeviceProfileOverrideSuffix string
---@field DesiredHeadphoneMode boolean
---@field DesiredUserChosenDeviceProfileSuffix string
---@field DisplayGamma number
---@field DisplayStatList any
---@field FrameRateLimit_InMenu number
---@field FrameRateLimit_OnBattery number
---@field FrameRateLimit_WhenBackgrounded number
---@field InputConfigName any
---@field MusicVolume number
---@field OnGammaCalibrationRequested any
---@field OnSettingsApplied any
---@field OverallVolume number
---@field RayTracingQuality integer
---@field SafeZoneScale number
---@field SoundControlBusMixLoaded boolean
---@field SoundFXVolume number
---@field UpscalingMode integer
---@field UpscalingQuality integer
---@field UseHDRAudioMode boolean
---@field UseHeadphoneMode boolean
---@field UserChosenDeviceProfileSuffix string
---@field bDLSSFrameGenerationEnabled boolean
---@field bDepthOfFieldEnabled boolean
---@field bHasAutoSelectedInitialUpscaler boolean
---@field bHasCompletedGammaCalibration boolean
---@field bRayTracingEnabled boolean
---@field bTessellationEnabled boolean
---@field bUseCustomFrameRateLimit boolean
---@field CanModifyHeadphoneModeEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): boolean
---@field CanRunAutoBenchmark fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): boolean
---@field GetAmbientVolume fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): number
---@field GetAppliedRenderingSettingsSummary fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): TG.Script_VallhundGame_OL_RenderingSettingsSummary
---@field GetAudioOutputDeviceId fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): string
---@field GetControllerPlatform fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): any
---@field GetDesiredDeviceProfileQualitySuffix fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): string
---@field GetDisplayGamma fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): number
---@field GetFrameRateLimit_Always fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): number
---@field GetMusicVolume fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): number
---@field GetOverallVolume fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): number
---@field GetRayTracingQuality fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): integer
---@field GetSoundFXVolume fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): number
---@field GetUpscalingMode fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): integer
---@field GetUpscalingQuality fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): integer
---@field GetUseCustomFrameRateLimit fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): boolean
---@field IsDLSSFrameGenerationEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): boolean
---@field IsDepthOfFieldEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): boolean
---@field IsHDRAudioModeEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): boolean
---@field IsHeadphoneModeEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): boolean
---@field IsRayTracingEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): boolean
---@field IsTessellationEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): boolean
---@field ReloadVolumes fun(self: TG.Script_VallhundGame_VallhundSettingsLocal)
---@field RunAutoBenchmark fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, SaveImmediately: boolean)
---@field SetAmbientVolume fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InVolume: number)
---@field SetAudioOutputDeviceId fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InAudioOutputDeviceId: string)
---@field SetControllerPlatform fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InControllerPlatform: any)
---@field SetDLSSFrameGenerationEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, bEnabled: boolean)
---@field SetDepthOfFieldEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, bEnabled: boolean)
---@field SetDesiredDeviceProfileQualitySuffix fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InDesiredSuffix: string)
---@field SetDisplayGamma fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InGamma: number)
---@field SetFrameRateLimit_Always fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, NewLimitFPS: number)
---@field SetHDRAudioModeEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, Enabled: boolean)
---@field SetHeadphoneModeEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, Enabled: boolean)
---@field SetMusicVolume fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InVolume: number)
---@field SetOverallVolume fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InVolume: number)
---@field SetRayTracingEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, bEnabled: boolean)
---@field SetRayTracingQuality fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InQuality: integer)
---@field SetResolutionScaleNormalized_Fixed fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, NewScaleNormalized: number)
---@field SetSoundFXVolume fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InVolume: number)
---@field SetTessellationEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, bEnabled: boolean)
---@field SetUpscalingMode fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InMode: integer)
---@field SetUpscalingQuality fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InQuality: integer)
---@field SetUseCustomFrameRateLimit fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, bEnabled: boolean)
---@field SetWindowMode fun(self: TG.Script_VallhundGame_VallhundSettingsLocal, InWindowMode: integer)
---@field ShouldRunAutoBenchmarkAtStartup fun(self: TG.Script_VallhundGame_VallhundSettingsLocal): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundSettingsShared
---@class TG.Script_VallhundGame_VallhundSettingsShared
---@field AllowAudioInBackground integer
---@field ColorBlindMode integer
---@field ColorBlindStrength integer
---@field CompassWidgetVisible boolean
---@field EnableInteractionFeedback boolean
---@field EnableSubtitles boolean
---@field FloaterWidgetsVisible boolean
---@field GamepadLookSensitivityPreset integer
---@field GamepadTargetingSensitivityPreset integer
---@field HotbarVisible boolean
---@field InputLegendVisible boolean
---@field InteractionWidgetsVisible boolean
---@field InvertVerticalAxis boolean
---@field MouseSensitivityX number
---@field MouseSensitivityY number
---@field OnSettingsApplied any
---@field PendingCulture string
---@field QuestTrackerVisible boolean
---@field ShortcutsVisible boolean
---@field ShownUITags any
---@field StaminaMeterVisible boolean
---@field SubtitleDisplaySpeed integer
---@field SubtitleTextSize integer
---@field TimeOfDayVisible boolean
---@field ToastersVisible boolean
---@field UseNewSnapSystem boolean
---@field WeaponInfoVisible boolean
---@field ApplyDefaultMode fun(self: TG.Script_VallhundGame_VallhundSettingsShared)
---@field ApplyImmersiveMode fun(self: TG.Script_VallhundGame_VallhundSettingsShared)
---@field ClearUITagSeen fun(self: TG.Script_VallhundGame_VallhundSettingsShared, UITag: any): boolean
---@field GetAllowAudioInBackgroundSetting fun(self: TG.Script_VallhundGame_VallhundSettingsShared): integer
---@field GetColorBlindMode fun(self: TG.Script_VallhundGame_VallhundSettingsShared): integer
---@field GetColorBlindStrength fun(self: TG.Script_VallhundGame_VallhundSettingsShared): integer
---@field GetCompassWidgetVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetFloaterWidgetsVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetHotbarVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetInputLegendVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetInteractionFeedbackEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetInteractionWidgetsVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetInvertVerticalAxis fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetMouseSensitivityX fun(self: TG.Script_VallhundGame_VallhundSettingsShared): number
---@field GetMouseSensitivityY fun(self: TG.Script_VallhundGame_VallhundSettingsShared): number
---@field GetQuestTrackerVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetShortcutsVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetStaminaMeterVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetSubtitleDisplaySpeed fun(self: TG.Script_VallhundGame_VallhundSettingsShared): integer
---@field GetSubtitlesEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetSubtitlesTextSize fun(self: TG.Script_VallhundGame_VallhundSettingsShared): integer
---@field GetTimeOfDayVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetToastersVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetUseNewSnapSystem fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field GetWeaponInfoVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared): boolean
---@field HasSeenUITag fun(self: TG.Script_VallhundGame_VallhundSettingsShared, UITag: any): boolean
---@field MarkUITagSeen fun(self: TG.Script_VallhundGame_VallhundSettingsShared, UITag: any): boolean
---@field SetAllowAudioInBackgroundSetting fun(self: TG.Script_VallhundGame_VallhundSettingsShared, NewValue: integer)
---@field SetColorBlindMode fun(self: TG.Script_VallhundGame_VallhundSettingsShared, InMode: integer)
---@field SetColorBlindStrength fun(self: TG.Script_VallhundGame_VallhundSettingsShared, InStrength: integer)
---@field SetCompassWidgetVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetFloaterWidgetsVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetHotbarVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetInputLegendVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetInteractionFeedbackEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetInteractionWidgetsVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetInvertVerticalAxis fun(self: TG.Script_VallhundGame_VallhundSettingsShared, NewValue: boolean)
---@field SetMouseSensitivityX fun(self: TG.Script_VallhundGame_VallhundSettingsShared, NewValue: number)
---@field SetMouseSensitivityY fun(self: TG.Script_VallhundGame_VallhundSettingsShared, NewValue: number)
---@field SetQuestTrackerVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetShortcutsVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetStaminaMeterVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetSubtitleDisplaySpeed fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: integer)
---@field SetSubtitlesEnabled fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetSubtitlesTextSize fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: integer)
---@field SetTimeOfDayVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetToastersVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetUseNewSnapSystem fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
---@field SetWeaponInfoVisible fun(self: TG.Script_VallhundGame_VallhundSettingsShared, Value: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundSignificanceComponent
---@class TG.Script_VallhundGame_VallhundSignificanceComponent
---@field HighSignificanceThreshold number
---@field LowSignificanceThreshold number
---@field MediumSignificanceThreshold number
---@field OnEnterHighTreshold any
---@field OnEnterLowTreshold any
---@field OnEnterMediumTreshold any
---@field RenderThreshold number
---@field ShouldRecentlyRenderedAlterSignificance integer
---@field SignificanceLevel integer
---@field UnregisterSignificanceComponent fun(self: TG.Script_VallhundGame_VallhundSignificanceComponent, DestroyedActor: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundSlider
---@class TG.Script_VallhundGame_VallhundSlider
---@field SetMouseUsesStep fun(self: TG.Script_VallhundGame_VallhundSlider, InUsesStep: boolean)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundSnapBoxesInterface
---@class TG.Script_VallhundGame_VallhundSnapBoxesInterface
---@field GetSnapBoxes fun(self: TG.Script_VallhundGame_VallhundSnapBoxesInterface): any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundSnapSocket
---@class TG.Script_VallhundGame_VallhundSnapSocket
---@field LocalPosition any
---@field LocalTransform any
---@field TagStrings any
---@field Tags any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundSpectatorPawn
---@class TG.Script_VallhundGame_VallhundSpectatorPawn
---@field LocationGenSource TG.Script_OLLocations_OL_LocationGenSource
---@field OwnedTags any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundSpringArmComponent
---@class TG.Script_VallhundGame_VallhundSpringArmComponent
---@field GroundDistanceLerpSpeed number
---@field GroundDistanceTarget number
---@field GroundProbeSize number
---@field PitchRemapCurve any
---@field ProbeOffsetDistance number
---@field RemappedPitchSpringArmLengthFactor number
---@field SideProbeSize number
---@field TargetOffsetHeightModifier number
---@field TargetOffsetRelativeRightModifier number
---@field TraceComplex boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundStructureData
---@class TG.Script_VallhundGame_VallhundStructureData
---@field ArtMeshes any
---@field FloorNeighbourPositions any
---@field IsSnapTile boolean
---@field MainMesh any
---@field MeshSockets any
---@field Name any
---@field ObjectTagStrings any
---@field ObjectTags any
---@field SnapSockets any
---@field WallNeighbourPositions any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundStructureDataFunctionLibrary
---@class TG.Script_VallhundGame_VallhundStructureDataFunctionLibrary
---@field FilterMeshByTags fun(self: TG.Script_VallhundGame_VallhundStructureDataFunctionLibrary, MeshDataArray: any, RequiredTags: any, ExcludedTags: any): any
---@field GetSnapSocketsLocations fun(self: TG.Script_VallhundGame_VallhundStructureDataFunctionLibrary, SnapSocketDataArray: any): any
---@field GetSocketByTag fun(self: TG.Script_VallhundGame_VallhundStructureDataFunctionLibrary, SnapSocketDataArray: any, OutSnapSockets: any, RequiredTag: any, ExcludedTags: any)
---@field GetSocketsAsWorldLocation fun(self: TG.Script_VallhundGame_VallhundStructureDataFunctionLibrary, Origin: any, SnapSocketDataArray: any, OutLocations: any, RequiredTags: any, ExcludedTags: any)
---@field GetSocketsByTags fun(self: TG.Script_VallhundGame_VallhundStructureDataFunctionLibrary, SnapSocketDataArray: any, OutSnapSockets: any, RequiredTags: any, ExcludedTags: any)
---@field HasSnapSocketWithAny fun(self: TG.Script_VallhundGame_VallhundStructureDataFunctionLibrary, VallhundStructureData: TG.Script_VallhundGame_VallhundStructureData, InTags: any, OutSnapSockets: any): boolean
---@field HasSnapSocketWithAnyExact fun(self: TG.Script_VallhundGame_VallhundStructureDataFunctionLibrary, VallhundStructureData: TG.Script_VallhundGame_VallhundStructureData, InTags: any, OutSnapSockets: any): boolean
---@field HasSnapSocketWithTag fun(self: TG.Script_VallhundGame_VallhundStructureDataFunctionLibrary, VallhundStructureData: TG.Script_VallhundGame_VallhundStructureData, InTag: any, OutSnapSockets: any): boolean
---@field HasSnapSocketWithTagExact fun(self: TG.Script_VallhundGame_VallhundStructureDataFunctionLibrary, VallhundStructureData: TG.Script_VallhundGame_VallhundStructureData, InTag: any, OutSnapSockets: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundSubmixEffectChainMap
---@class TG.Script_VallhundGame_VallhundSubmixEffectChainMap
---@field Submix any
---@field SubmixEffectChain any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundTagAssetUserData
---@class TG.Script_VallhundGame_VallhundTagAssetUserData
---@field AssetTags any
---@field BlockingTags any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundTags
---@class TG.Script_VallhundGame_VallhundTags
---@field TagAbilities TG.Script_VallhundGame_GameplayTags_Abilities
---@field TagAssets TG.Script_VallhundGame_GameplayTags_Assets
---@field TagAttack TG.Script_VallhundGame_GameplayTags_Attack
---@field TagCharacter TG.Script_VallhundGame_GameplayTags_Character
---@field TagCombatStatus TG.Script_VallhundGame_GameplayTags_CombatStatus
---@field TagGridQuery TG.Script_VallhundGame_GameplayTags_GridQuery
---@field Get fun(self: TG.Script_VallhundGame_VallhundTags): TG.Script_VallhundGame_VallhundTags
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundTargetTagsGameplayEffectComponent
---@class TG.Script_VallhundGame_VallhundTargetTagsGameplayEffectComponent
---@field UpdateAndApplyTargetTags fun(self: TG.Script_VallhundGame_VallhundTargetTagsGameplayEffectComponent, TagContainerMods: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundTile
---@class TG.Script_VallhundGame_VallhundTile
---@field X integer
---@field Y integer
---@field Z integer
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundTileData
---@class TG.Script_VallhundGame_VallhundTileData
---@field ImpactNormals any
---@field ImpactPointComplexityType any
---@field ImpactPointTypes any
---@field ImpactPoints any
---@field SurfaceTypes any
---@field TraceFromTiles any
---@field TraceHitTiles any
---@field TraceToTiles any
---@field TracedFromPoints any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundTraceTester
---@class TG.Script_VallhundGame_VallhundTraceTester
---@field CollisionProfile any
---@field DoLineTrace boolean
---@field DoOverlapTest boolean
---@field DoSweepTrace boolean
---@field EndPosition any
---@field ShapeSize number
---@field StartPosition any
---@field TraceProfile TG.Script_VallhundGame_TraceProfile
---@field TraceProfileDebugData TG.Script_VallhundGame_TraceProfileDebugData
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundUIActionRouter
---@class TG.Script_VallhundGame_VallhundUIActionRouter
---@field RequestRestoreDesiredInputConfig fun(self: TG.Script_VallhundGame_VallhundUIActionRouter, Fallback: any)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundUIFunctionLibrary
---@class TG.Script_VallhundGame_VallhundUIFunctionLibrary
---@field GetLayerWidget fun(self: TG.Script_VallhundGame_VallhundUIFunctionLibrary, PrimaryGameLayout: any, LayerName: any): any
---@field GetLayerWidgetInPrimaryLayout fun(self: TG.Script_VallhundGame_VallhundUIFunctionLibrary, LocalPlayer: any, LayerName: any): any
---@field GetPrimaryGameLayoutForLocalPlayer fun(self: TG.Script_VallhundGame_VallhundUIFunctionLibrary, LocalPlayer: any): any
---@field GetPrimaryGameLayoutForPlayerController fun(self: TG.Script_VallhundGame_VallhundUIFunctionLibrary, PlayerController: any): any
---@field GetPrimaryGameLayoutForPrimaryPlayer fun(self: TG.Script_VallhundGame_VallhundUIFunctionLibrary, WorldContextObject: any): any
---@field IsLoadingScreenVisible fun(self: TG.Script_VallhundGame_VallhundUIFunctionLibrary, WorldContextObject: any): boolean
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundUIManagerSubsystem
---@class TG.Script_VallhundGame_VallhundUIManagerSubsystem
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundUIMessaging
---@class TG.Script_VallhundGame_VallhundUIMessaging
---@field ActiveDialog any
---@field ConfirmationDialogClass any
---@field ConfirmationDialogClassPtr any
---@field ErrorDialogClass any
---@field ErrorDialogClassPtr any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundUWDebugMenuButton
---@class TG.Script_VallhundGame_VallhundUWDebugMenuButton
---@field Button any
---@field CachedTags any
---@field CachedTexts any
---@field ComboBox any
---@field DebugButtonData TG.Script_VallhundGame_DebugButtonData
---@field DebugMenuInterface any
---@field DefaultStyle any
---@field EditText any
---@field RichText any
---@field TagContainer any
---@field TextContainer any
---@field OnButtonClicked fun(self: TG.Script_VallhundGame_VallhundUWDebugMenuButton)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundUWDebugMenuDataPanel
---@class TG.Script_VallhundGame_VallhundUWDebugMenuDataPanel
---@field ButtonObjectClass any
---@field Buttons any
---@field DebugMenuInterface any
---@field Headline any
---@field HorizontalButtonBoxes any
---@field ListedButtons any
---@field ListedButtonsObjectClass any
---@field ParagraphObjectClass any
---@field TextElements any
---@field TitleAndParagraphs any
---@field TitleObjectClass any
---@field VerticalBox any
---@field VerticalButtonBox any
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundUWDebugMenuListedButtons
---@class TG.Script_VallhundGame_VallhundUWDebugMenuListedButtons
---@field Buttons any
---@field CachedTexts any
---@field DebugButtonData any
---@field DebugMenuInterface any
---@field DefaultStyle any
---@field RichText any
---@field ToggleButton any
---@field VallhundDebugPerformanceButton any
---@field VerticalButtonBox any
---@field OnButtonClickedResponse fun(self: TG.Script_VallhundGame_VallhundUWDebugMenuListedButtons, InButton: TG.Script_VallhundGame_VallhundUWDebugPerformanceButton)
---@field OnToggleButtonClickResponse fun(self: TG.Script_VallhundGame_VallhundUWDebugMenuListedButtons)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundUWDebugMenuPage
---@class TG.Script_VallhundGame_VallhundUWDebugMenuPage
---@field ButtonObjectClass any
---@field CloseButton any
---@field DebugMenuDataPanelClass any
---@field DebugMenuDataPanels any
---@field DebugSystemButtons any
---@field HideAllButton any
---@field LeftVerticalBox any
---@field RightVerticalBox any
---@field SystemButtonVerticalBox any
---@field UpdateIntervalTime number
---@field OnCloseButtonClicked fun(self: TG.Script_VallhundGame_VallhundUWDebugMenuPage)
---@field OnHideAllButtonClicked fun(self: TG.Script_VallhundGame_VallhundUWDebugMenuPage)
---@field ToggleDebugMenuVisibility fun(self: TG.Script_VallhundGame_VallhundUWDebugMenuPage)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundUWDebugPerformanceButton
---@class TG.Script_VallhundGame_VallhundUWDebugPerformanceButton
---@field ButtonText any
---@field DebugButtonData TG.Script_VallhundGame_DebugButtonData
---@field DefaultStyle any
---@field ParagraphText any
---@field PerformanceButton any
---@field OnButtonClickedResponse fun(self: TG.Script_VallhundGame_VallhundUWDebugPerformanceButton)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundUWDebugSystemButton
---@class TG.Script_VallhundGame_VallhundUWDebugSystemButton
---@field ButtonText any
---@field DefaultStyle any
---@field SystemButton any
---@field ButtonClicked fun(self: TG.Script_VallhundGame_VallhundUWDebugSystemButton)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundWalkComponent
---@class TG.Script_VallhundGame_VallhundWalkComponent: TG.Script_VallhundGame_OL_CharacterActorComponent
---@field DeadTag any
---@field InputActionMove any
---@field LowStaminaGE any
---@field MoveSpeedTag any
---@field RunSpeedPercentageAt0Stamina number
---@field ToggleAutoRun fun(self: TG.Script_VallhundGame_VallhundWalkComponent)
local declaration = {}
end

do
--- /Script/VallhundGame.VallhundWorldSettings
---@class TG.Script_VallhundGame_VallhundWorldSettings
---@field ForceWaitNavigationGeneration boolean
---@field WaitWithGenerationTime number
local declaration = {}
end

do
--- /Script/VallhundGame.WalkComponentDataAsset
---@class TG.Script_VallhundGame_WalkComponentDataAsset: TG.Script_VallhundGame_CharacterComponentDataAsset
---@field InputActionMove any
---@field LowStaminaGE any
---@field MoveSpeedTag any
---@field RunSpeedPercentageAt0Stamina number
local declaration = {}
end

do
--- /Script/VallhundGame.WildcardAssetType
---@class TG.Script_VallhundGame_WildcardAssetType
---@field Assemblies TG.Script_VallhundGame_PCGAssemblyCollectionPrimaryDataAsset
---@field AssetType integer
---@field Meshes TG.Script_VallhundGame_PCGMicroBiomeMeshCollection
---@field Resources TG.Script_VallhundGame_ResourceCollectionPrimaryDataAsset
local declaration = {}
end

do
--- /Script/VallhundGame.WildcardPlacement
---@class TG.Script_VallhundGame_WildcardPlacement
---@field HeightOffsetMax number
---@field HeightOffsetMin number
---@field MaxWildcardAmount integer
local declaration = {}
end
