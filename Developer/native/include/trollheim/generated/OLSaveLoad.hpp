#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLSaveLoad
{
struct type_EOL_ObjectFlag
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.EOL_ObjectFlag";
    inline static constexpr auto value_None = 0;
    inline static constexpr auto value_SaveAll = 255;
    inline static constexpr auto value_Object = 1;
    inline static constexpr auto value_PlacedActor = 2;
    inline static constexpr auto value_SpawnedActor = 4;
    inline static constexpr auto value_Component = 8;
    inline static constexpr auto value_EngineSubsystem = 16;
    inline static constexpr auto value_GameInstanceSubsystem = 32;
    inline static constexpr auto value_WorldSubsystem = 64;
    inline static constexpr auto value_GameMode = 128;
    inline static constexpr auto value_GameState = 256;
    inline static constexpr auto value_GameSession = 512;
    inline static constexpr auto value_GameInstance = 1024;
    inline static constexpr auto value_PlayerState = 2048;
    inline static constexpr auto value_PlayerController = 4096;
    inline static constexpr auto value_PlayerCharacter = 8192;
    inline static constexpr auto value_AIPawn = 16384;
    inline static constexpr auto value_LocalPlayer = 32768;
    inline static constexpr auto value_SaveLoadObject = 65536;
    inline static constexpr auto value_Subsystem = 112;
    inline static constexpr auto value_Actors = 6;
    inline static constexpr auto value_Singleton = 2032;
    inline static constexpr auto value_GameObjects = 2047;
    inline static constexpr auto value_PlayerObjects = 14345;
    inline static constexpr auto value_EOL_ObjectFlag_MAX = 65537;
};

struct type_EOL_PlayerInitializationState
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.EOL_PlayerInitializationState";
    inline static constexpr auto value_Pending = 0;
    inline static constexpr auto value_Uninitialized = 1;
    inline static constexpr auto value_Initialized = 2;
    inline static constexpr auto value_Failed = 3;
    inline static constexpr auto value_EOL_MAX = 4;
};

struct type_EOL_SaveVersionFlags
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.EOL_SaveVersionFlags";
    inline static constexpr auto value_None = 0;
    inline static constexpr auto value_BreakingChange = 1;
    inline static constexpr auto value_EOL_MAX = 2;
};

struct type_OL_ActorPersistenceSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_ActorPersistenceSubsystem";
    inline static constexpr wchar_t fn_RegisterDestroyedActor[] = L"/Script/OLSaveLoad.OL_ActorPersistenceSubsystem:RegisterDestroyedActor";
    inline static constexpr wchar_t field_DestroyedPlacedActors[] = L"DestroyedPlacedActors";
};

struct type_OL_ActorSaveLoadObject
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_ActorSaveLoadObject";
    inline static constexpr wchar_t field_ActorGuid[] = L"ActorGuid";
    inline static constexpr wchar_t field_AssignedActor[] = L"AssignedActor";
};

struct type_OL_LevelPersistenceData
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_LevelPersistenceData";
    inline static constexpr wchar_t field_DestroyedPlacedActors[] = L"DestroyedPlacedActors";
};

struct type_OL_LevelSaveLoadObject
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_LevelSaveLoadObject";
};

struct type_OL_PlayerSaveComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_PlayerSaveComponent";
    inline static constexpr wchar_t fn_GetServerPlayerData[] = L"/Script/OLSaveLoad.OL_PlayerSaveComponent:GetServerPlayerData";
    inline static constexpr wchar_t fn_LoadPlayerData[] = L"/Script/OLSaveLoad.OL_PlayerSaveComponent:LoadPlayerData";
    inline static constexpr wchar_t fn_SaveServerPlayerData[] = L"/Script/OLSaveLoad.OL_PlayerSaveComponent:SaveServerPlayerData";
    inline static constexpr wchar_t fn_Server_RequestPlayerInitializationState[] = L"/Script/OLSaveLoad.OL_PlayerSaveComponent:Server_RequestPlayerInitializationState";
    inline static constexpr wchar_t field_PlayerInitializationState[] = L"PlayerInitializationState";
    inline static constexpr wchar_t field_ServerPlayerData[] = L"ServerPlayerData";
};

struct type_OL_RestoreBarrierSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_RestoreBarrierSubsystem";
    inline static constexpr wchar_t fn_CallWhenPersistentStateRestored[] = L"/Script/OLSaveLoad.OL_RestoreBarrierSubsystem:CallWhenPersistentStateRestored";
    inline static constexpr wchar_t fn_CanSimulate[] = L"/Script/OLSaveLoad.OL_RestoreBarrierSubsystem:CanSimulate";
    inline static constexpr wchar_t fn_GetStartupFailure[] = L"/Script/OLSaveLoad.OL_RestoreBarrierSubsystem:GetStartupFailure";
    inline static constexpr wchar_t fn_IsGeometryReady[] = L"/Script/OLSaveLoad.OL_RestoreBarrierSubsystem:IsGeometryReady";
    inline static constexpr wchar_t fn_IsPersistentStateRestored[] = L"/Script/OLSaveLoad.OL_RestoreBarrierSubsystem:IsPersistentStateRestored";
    inline static constexpr wchar_t fn_IsReady[] = L"/Script/OLSaveLoad.OL_RestoreBarrierSubsystem:IsReady";
    inline static constexpr wchar_t fn_IsWorldReady[] = L"/Script/OLSaveLoad.OL_RestoreBarrierSubsystem:IsWorldReady";
    inline static constexpr wchar_t field_OnWorldReady[] = L"OnWorldReady";
    inline static constexpr wchar_t field_PersistentStateCallbacks[] = L"PersistentStateCallbacks";
};

struct type_OL_SaveBlueprintFunctionLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_SaveBlueprintFunctionLibrary";
    inline static constexpr wchar_t fn_DeleteSave[] = L"/Script/OLSaveLoad.OL_SaveBlueprintFunctionLibrary:DeleteSave";
    inline static constexpr wchar_t fn_GetFormattedDateTime[] = L"/Script/OLSaveLoad.OL_SaveBlueprintFunctionLibrary:GetFormattedDateTime";
    inline static constexpr wchar_t fn_GetFormattedFileSize[] = L"/Script/OLSaveLoad.OL_SaveBlueprintFunctionLibrary:GetFormattedFileSize";
    inline static constexpr wchar_t fn_GetLatestModifiedSaveFile[] = L"/Script/OLSaveLoad.OL_SaveBlueprintFunctionLibrary:GetLatestModifiedSaveFile";
    inline static constexpr wchar_t fn_GetSaveGameDirectory[] = L"/Script/OLSaveLoad.OL_SaveBlueprintFunctionLibrary:GetSaveGameDirectory";
    inline static constexpr wchar_t fn_GetSaveSlots[] = L"/Script/OLSaveLoad.OL_SaveBlueprintFunctionLibrary:GetSaveSlots";
    inline static constexpr wchar_t fn_IsSlotOccupied[] = L"/Script/OLSaveLoad.OL_SaveBlueprintFunctionLibrary:IsSlotOccupied";
    inline static constexpr wchar_t fn_RequestAutoSave[] = L"/Script/OLSaveLoad.OL_SaveBlueprintFunctionLibrary:RequestAutoSave";
};

struct type_OL_SaveFileInfo
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_SaveFileInfo";
    inline static constexpr wchar_t field_LastModified[] = L"LastModified";
    inline static constexpr wchar_t field_Name[] = L"Name";
    inline static constexpr wchar_t field_Path[] = L"Path";
    inline static constexpr wchar_t field_Size[] = L"Size";
};

struct type_OL_SaveLoadHandler
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_SaveLoadHandler";
    inline static constexpr wchar_t fn_GetSaveLoadObject[] = L"/Script/OLSaveLoad.OL_SaveLoadHandler:GetSaveLoadObject";
    inline static constexpr wchar_t fn_K2_CanSave[] = L"/Script/OLSaveLoad.OL_SaveLoadHandler:K2_CanSave";
    inline static constexpr wchar_t fn_K2_OnLoaded[] = L"/Script/OLSaveLoad.OL_SaveLoadHandler:K2_OnLoaded";
    inline static constexpr wchar_t fn_K2_OnSaved[] = L"/Script/OLSaveLoad.OL_SaveLoadHandler:K2_OnSaved";
    inline static constexpr wchar_t fn_K2_PrepareSave[] = L"/Script/OLSaveLoad.OL_SaveLoadHandler:K2_PrepareSave";
    inline static constexpr wchar_t fn_K2_ValidateLoaded[] = L"/Script/OLSaveLoad.OL_SaveLoadHandler:K2_ValidateLoaded";
    inline static constexpr wchar_t fn_K2_ValidateSave[] = L"/Script/OLSaveLoad.OL_SaveLoadHandler:K2_ValidateSave";
};

struct type_OL_SaveLoadHandler_ASC
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_SaveLoadHandler_ASC";
};

struct type_OL_SaveLoadObject
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_SaveLoadObject";
    inline static constexpr wchar_t fn_CallWhenRestoreCompleted[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:CallWhenRestoreCompleted";
    inline static constexpr wchar_t fn_DeleteSaveFileFromDisk[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:DeleteSaveFileFromDisk";
    inline static constexpr wchar_t fn_DidLoadSucceed[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:DidLoadSucceed";
    inline static constexpr wchar_t fn_DidSaveSucceed[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:DidSaveSucceed";
    inline static constexpr wchar_t fn_DoesSaveFileExistOnDisk[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:DoesSaveFileExistOnDisk";
    inline static constexpr wchar_t fn_ExistsOnDisk[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:ExistsOnDisk";
    inline static constexpr wchar_t fn_GetFolderName[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:GetFolderName";
    inline static constexpr wchar_t fn_GetOperationError[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:GetOperationError";
    inline static constexpr wchar_t fn_GetParentSaveLoadObject[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:GetParentSaveLoadObject";
    inline static constexpr wchar_t fn_GetSaveFileName[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:GetSaveFileName";
    inline static constexpr wchar_t fn_GetSaveFileNameWithExtension[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:GetSaveFileNameWithExtension";
    inline static constexpr wchar_t fn_GetSaveFilePath[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:GetSaveFilePath";
    inline static constexpr wchar_t fn_GetSaveFolderPath[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:GetSaveFolderPath";
    inline static constexpr wchar_t fn_GetSavedWorldTime[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:GetSavedWorldTime";
    inline static constexpr wchar_t fn_HasLoadCompleted[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:HasLoadCompleted";
    inline static constexpr wchar_t fn_HasSerializedData[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:HasSerializedData";
    inline static constexpr wchar_t fn_IsSavePending[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:IsSavePending";
    inline static constexpr wchar_t fn_Load[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:Load";
    inline static constexpr wchar_t fn_LoadSlotFromDisk[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:LoadSlotFromDisk";
    inline static constexpr wchar_t fn_ReportFailure[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:ReportFailure";
    inline static constexpr wchar_t fn_Save[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:Save";
    inline static constexpr wchar_t fn_SetFolderName[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:SetFolderName";
    inline static constexpr wchar_t fn_SetLevel[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:SetLevel";
    inline static constexpr wchar_t fn_SetParentSaveLoadObject[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:SetParentSaveLoadObject";
    inline static constexpr wchar_t fn_SetWorldContext[] = L"/Script/OLSaveLoad.OL_SaveLoadObject:SetWorldContext";
    inline static constexpr wchar_t field_LevelToSerialize[] = L"LevelToSerialize";
    inline static constexpr wchar_t field_ParentSaveLoadObject[] = L"ParentSaveLoadObject";
    inline static constexpr wchar_t field_SaveLoadHandlers[] = L"SaveLoadHandlers";
    inline static constexpr wchar_t field_SaveSettings[] = L"SaveSettings";
    inline static constexpr wchar_t field_SaveSubsystem[] = L"SaveSubsystem";
};

struct type_OL_SaveSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_SaveSettings";
    inline static constexpr wchar_t field_AutoSaveObjectClass[] = L"AutoSaveObjectClass";
    inline static constexpr wchar_t field_CachedSaveLoadHandlers[] = L"CachedSaveLoadHandlers";
    inline static constexpr wchar_t field_ClassesToSave[] = L"ClassesToSave";
    inline static constexpr wchar_t field_SaveVersions[] = L"SaveVersions";
};

struct type_OL_SaveSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_SaveSubsystem";
    inline static constexpr wchar_t fn_FindOrAddGuidByObject[] = L"/Script/OLSaveLoad.OL_SaveSubsystem:FindOrAddGuidByObject";
    inline static constexpr wchar_t fn_GetObjectByGuid[] = L"/Script/OLSaveLoad.OL_SaveSubsystem:GetObjectByGuid";
    inline static constexpr wchar_t fn_GetOnSaveFilesChanged[] = L"/Script/OLSaveLoad.OL_SaveSubsystem:GetOnSaveFilesChanged";
    inline static constexpr wchar_t fn_GetOutermostSaveObject[] = L"/Script/OLSaveLoad.OL_SaveSubsystem:GetOutermostSaveObject";
    inline static constexpr wchar_t fn_IsASaveGameActive[] = L"/Script/OLSaveLoad.OL_SaveSubsystem:IsASaveGameActive";
    inline static constexpr wchar_t fn_K2_CreateSaveLoadObject[] = L"/Script/OLSaveLoad.OL_SaveSubsystem:K2_CreateSaveLoadObject";
    inline static constexpr wchar_t fn_SetOutermostSaveObject[] = L"/Script/OLSaveLoad.OL_SaveSubsystem:SetOutermostSaveObject";
    inline static constexpr wchar_t field_OutermostSaveObject[] = L"OutermostSaveObject";
};

struct type_OL_SaveVersionInfo
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_SaveVersionInfo";
    inline static constexpr wchar_t field_Flags[] = L"Flags";
    inline static constexpr wchar_t field_Version[] = L"Version";
};

struct type_OL_ServerPlayerSaveLoadObject
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.OL_ServerPlayerSaveLoadObject";
    inline static constexpr wchar_t field_CharacterGUID[] = L"CharacterGUID";
    inline static constexpr wchar_t field_Pawn[] = L"Pawn";
    inline static constexpr wchar_t field_PlayerControllerGUID[] = L"PlayerControllerGUID";
    inline static constexpr wchar_t field_PlayerInitialized[] = L"PlayerInitialized";
    inline static constexpr wchar_t field_PlayerState[] = L"PlayerState";
    inline static constexpr wchar_t field_PlayerStateGUID[] = L"PlayerStateGUID";
};

struct type_SaveLoadHandlerInfo
{
    inline static constexpr wchar_t path[] = L"/Script/OLSaveLoad.SaveLoadHandlerInfo";
    inline static constexpr wchar_t field_Class[] = L"Class";
    inline static constexpr wchar_t field_Handler[] = L"Handler";
};

}
