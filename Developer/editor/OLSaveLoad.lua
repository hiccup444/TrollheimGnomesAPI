---@meta
do
--- /Script/OLSaveLoad.EOL_ObjectFlag
---@class TG.Script_OLSaveLoad_EOL_ObjectFlag
---@field None integer
---@field SaveAll integer
---@field Object integer
---@field PlacedActor integer
---@field SpawnedActor integer
---@field Component integer
---@field EngineSubsystem integer
---@field GameInstanceSubsystem integer
---@field WorldSubsystem integer
---@field GameMode integer
---@field GameState integer
---@field GameSession integer
---@field GameInstance integer
---@field PlayerState integer
---@field PlayerController integer
---@field PlayerCharacter integer
---@field AIPawn integer
---@field LocalPlayer integer
---@field SaveLoadObject integer
---@field Subsystem integer
---@field Actors integer
---@field Singleton integer
---@field GameObjects integer
---@field PlayerObjects integer
---@field EOL_ObjectFlag_MAX integer
local declaration = {}
end

do
--- /Script/OLSaveLoad.EOL_PlayerInitializationState
---@class TG.Script_OLSaveLoad_EOL_PlayerInitializationState
---@field Pending integer
---@field Uninitialized integer
---@field Initialized integer
---@field Failed integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLSaveLoad.EOL_SaveVersionFlags
---@class TG.Script_OLSaveLoad_EOL_SaveVersionFlags
---@field None integer
---@field BreakingChange integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_ActorPersistenceSubsystem
---@class TG.Script_OLSaveLoad_OL_ActorPersistenceSubsystem
---@field DestroyedPlacedActors any
---@field RegisterDestroyedActor fun(self: TG.Script_OLSaveLoad_OL_ActorPersistenceSubsystem, Actor: any)
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_ActorSaveLoadObject
---@class TG.Script_OLSaveLoad_OL_ActorSaveLoadObject: TG.Script_OLSaveLoad_OL_SaveLoadObject
---@field ActorGuid any
---@field AssignedActor any
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_LevelPersistenceData
---@class TG.Script_OLSaveLoad_OL_LevelPersistenceData
---@field DestroyedPlacedActors any
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_LevelSaveLoadObject
---@class TG.Script_OLSaveLoad_OL_LevelSaveLoadObject: TG.Script_OLSaveLoad_OL_SaveLoadObject
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_PlayerSaveComponent
---@class TG.Script_OLSaveLoad_OL_PlayerSaveComponent
---@field PlayerInitializationState integer
---@field ServerPlayerData TG.Script_OLSaveLoad_OL_ServerPlayerSaveLoadObject
---@field GetServerPlayerData fun(self: TG.Script_OLSaveLoad_OL_PlayerSaveComponent, ParentSlot: TG.Script_OLSaveLoad_OL_SaveLoadObject): TG.Script_OLSaveLoad_OL_ServerPlayerSaveLoadObject
---@field LoadPlayerData fun(self: TG.Script_OLSaveLoad_OL_PlayerSaveComponent, ParentSlot: TG.Script_OLSaveLoad_OL_SaveLoadObject, Pawn: any)
---@field SaveServerPlayerData fun(self: TG.Script_OLSaveLoad_OL_PlayerSaveComponent, ParentSlot: TG.Script_OLSaveLoad_OL_SaveLoadObject)
---@field Server_RequestPlayerInitializationState fun(self: TG.Script_OLSaveLoad_OL_PlayerSaveComponent)
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_RestoreBarrierSubsystem
---@class TG.Script_OLSaveLoad_OL_RestoreBarrierSubsystem
---@field OnWorldReady any
---@field PersistentStateCallbacks any
---@field CallWhenPersistentStateRestored fun(self: TG.Script_OLSaveLoad_OL_RestoreBarrierSubsystem, Callback: any)
---@field CanSimulate fun(self: TG.Script_OLSaveLoad_OL_RestoreBarrierSubsystem, Level: any): boolean
---@field GetStartupFailure fun(self: TG.Script_OLSaveLoad_OL_RestoreBarrierSubsystem): string
---@field IsGeometryReady fun(self: TG.Script_OLSaveLoad_OL_RestoreBarrierSubsystem): boolean
---@field IsPersistentStateRestored fun(self: TG.Script_OLSaveLoad_OL_RestoreBarrierSubsystem): boolean
---@field IsReady fun(self: TG.Script_OLSaveLoad_OL_RestoreBarrierSubsystem, Level: any): boolean
---@field IsWorldReady fun(self: TG.Script_OLSaveLoad_OL_RestoreBarrierSubsystem): boolean
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_SaveBlueprintFunctionLibrary
---@class TG.Script_OLSaveLoad_OL_SaveBlueprintFunctionLibrary
---@field DeleteSave fun(self: TG.Script_OLSaveLoad_OL_SaveBlueprintFunctionLibrary, Path: string)
---@field GetFormattedDateTime fun(self: TG.Script_OLSaveLoad_OL_SaveBlueprintFunctionLibrary, SaveFileInfo: TG.Script_OLSaveLoad_OL_SaveFileInfo): any
---@field GetFormattedFileSize fun(self: TG.Script_OLSaveLoad_OL_SaveBlueprintFunctionLibrary, SaveFileInfo: TG.Script_OLSaveLoad_OL_SaveFileInfo): any
---@field GetLatestModifiedSaveFile fun(self: TG.Script_OLSaveLoad_OL_SaveBlueprintFunctionLibrary, BaseFolder: string, OutSlot: TG.Script_OLSaveLoad_OL_SaveFileInfo)
---@field GetSaveGameDirectory fun(self: TG.Script_OLSaveLoad_OL_SaveBlueprintFunctionLibrary): string
---@field GetSaveSlots fun(self: TG.Script_OLSaveLoad_OL_SaveBlueprintFunctionLibrary, BaseFolder: string, OutSlots: any, SortByDate: boolean)
---@field IsSlotOccupied fun(self: TG.Script_OLSaveLoad_OL_SaveBlueprintFunctionLibrary, SlotName: string): boolean
---@field RequestAutoSave fun(self: TG.Script_OLSaveLoad_OL_SaveBlueprintFunctionLibrary, WorldContextObject: any, CustomName: string)
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_SaveFileInfo
---@class TG.Script_OLSaveLoad_OL_SaveFileInfo
---@field LastModified any
---@field Name string
---@field Path string
---@field Size integer
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_SaveLoadHandler
---@class TG.Script_OLSaveLoad_OL_SaveLoadHandler
---@field GetSaveLoadObject fun(self: TG.Script_OLSaveLoad_OL_SaveLoadHandler): TG.Script_OLSaveLoad_OL_SaveLoadObject
---@field K2_CanSave fun(self: TG.Script_OLSaveLoad_OL_SaveLoadHandler, ObjectToSave: any): boolean
---@field K2_OnLoaded fun(self: TG.Script_OLSaveLoad_OL_SaveLoadHandler, LoadedObject: any)
---@field K2_OnSaved fun(self: TG.Script_OLSaveLoad_OL_SaveLoadHandler, SavedObject: any)
---@field K2_PrepareSave fun(self: TG.Script_OLSaveLoad_OL_SaveLoadHandler, ObjectToSave: any)
---@field K2_ValidateLoaded fun(self: TG.Script_OLSaveLoad_OL_SaveLoadHandler, Object: any): boolean
---@field K2_ValidateSave fun(self: TG.Script_OLSaveLoad_OL_SaveLoadHandler, Object: any): boolean
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_SaveLoadHandler_ASC
---@class TG.Script_OLSaveLoad_OL_SaveLoadHandler_ASC: TG.Script_OLSaveLoad_OL_SaveLoadHandler
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_SaveLoadObject
---@class TG.Script_OLSaveLoad_OL_SaveLoadObject
---@field LevelToSerialize any
---@field ParentSaveLoadObject TG.Script_OLSaveLoad_OL_SaveLoadObject
---@field SaveLoadHandlers any
---@field SaveSettings TG.Script_OLSaveLoad_OL_SaveSettings
---@field SaveSubsystem TG.Script_OLSaveLoad_OL_SaveSubsystem
---@field CallWhenRestoreCompleted fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject, WorldContextObject: any, Callback: any)
---@field DeleteSaveFileFromDisk fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject)
---@field DidLoadSucceed fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): boolean
---@field DidSaveSucceed fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): boolean
---@field DoesSaveFileExistOnDisk fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): boolean
---@field ExistsOnDisk fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): boolean
---@field GetFolderName fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): string
---@field GetOperationError fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): string
---@field GetParentSaveLoadObject fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): TG.Script_OLSaveLoad_OL_SaveLoadObject
---@field GetSaveFileName fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): string
---@field GetSaveFileNameWithExtension fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): string
---@field GetSaveFilePath fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): string
---@field GetSaveFolderPath fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): string
---@field GetSavedWorldTime fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): number
---@field HasLoadCompleted fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): boolean
---@field HasSerializedData fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): boolean
---@field IsSavePending fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): boolean
---@field Load fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject)
---@field LoadSlotFromDisk fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject): boolean
---@field ReportFailure fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject, Reason: string)
---@field Save fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject)
---@field SetFolderName fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject, InFolderName: string)
---@field SetLevel fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject, InLevel: any)
---@field SetParentSaveLoadObject fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject, ParentSlot: TG.Script_OLSaveLoad_OL_SaveLoadObject)
---@field SetWorldContext fun(self: TG.Script_OLSaveLoad_OL_SaveLoadObject, WorldContextObject: any)
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_SaveSettings
---@class TG.Script_OLSaveLoad_OL_SaveSettings
---@field AutoSaveObjectClass any
---@field CachedSaveLoadHandlers any
---@field ClassesToSave any
---@field SaveVersions any
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_SaveSubsystem
---@class TG.Script_OLSaveLoad_OL_SaveSubsystem
---@field OutermostSaveObject TG.Script_OLSaveLoad_OL_SaveLoadObject
---@field FindOrAddGuidByObject fun(self: TG.Script_OLSaveLoad_OL_SaveSubsystem, Object: any): any
---@field GetObjectByGuid fun(self: TG.Script_OLSaveLoad_OL_SaveSubsystem, Guid: any): any
---@field GetOnSaveFilesChanged fun(self: TG.Script_OLSaveLoad_OL_SaveSubsystem): any
---@field GetOutermostSaveObject fun(self: TG.Script_OLSaveLoad_OL_SaveSubsystem): TG.Script_OLSaveLoad_OL_SaveLoadObject
---@field IsASaveGameActive fun(self: TG.Script_OLSaveLoad_OL_SaveSubsystem): boolean
---@field K2_CreateSaveLoadObject fun(self: TG.Script_OLSaveLoad_OL_SaveSubsystem, WorldContextObject: any, SlotName: string, SaveObjectClass: any, FolderName: string): TG.Script_OLSaveLoad_OL_SaveLoadObject
---@field SetOutermostSaveObject fun(self: TG.Script_OLSaveLoad_OL_SaveSubsystem, InOutermostSaveObject: TG.Script_OLSaveLoad_OL_SaveLoadObject)
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_SaveVersionInfo
---@class TG.Script_OLSaveLoad_OL_SaveVersionInfo
---@field Flags integer
---@field Version integer
local declaration = {}
end

do
--- /Script/OLSaveLoad.OL_ServerPlayerSaveLoadObject
---@class TG.Script_OLSaveLoad_OL_ServerPlayerSaveLoadObject: TG.Script_OLSaveLoad_OL_SaveLoadObject
---@field CharacterGUID any
---@field Pawn any
---@field PlayerControllerGUID any
---@field PlayerInitialized boolean
---@field PlayerState any
---@field PlayerStateGUID any
local declaration = {}
end

do
--- /Script/OLSaveLoad.SaveLoadHandlerInfo
---@class TG.Script_OLSaveLoad_SaveLoadHandlerInfo
---@field Class any
---@field Handler any
local declaration = {}
end
