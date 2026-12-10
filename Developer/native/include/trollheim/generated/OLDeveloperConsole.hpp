#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLDeveloperConsole
{
struct type_EOL_ConsoleArgumentKind
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.EOL_ConsoleArgumentKind";
    inline static constexpr auto value_Inferred = 0;
    inline static constexpr auto value_String = 1;
    inline static constexpr auto value_Integer = 2;
    inline static constexpr auto value_Number = 3;
    inline static constexpr auto value_Boolean = 4;
    inline static constexpr auto value_Custom = 5;
    inline static constexpr auto value_EOL_MAX = 6;
};

struct type_EOL_ConsoleOrigin
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.EOL_ConsoleOrigin";
    inline static constexpr auto value_Unreal = 0;
    inline static constexpr auto value_Project = 1;
    inline static constexpr auto value_EOL_MAX = 2;
};

struct type_EOL_ConsoleOutputLevel
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.EOL_ConsoleOutputLevel";
    inline static constexpr auto value_Log = 0;
    inline static constexpr auto value_Display = 1;
    inline static constexpr auto value_Warning = 2;
    inline static constexpr auto value_Error = 3;
    inline static constexpr auto value_Fatal = 4;
    inline static constexpr auto value_Verbose = 5;
    inline static constexpr auto value_VeryVerbose = 6;
    inline static constexpr auto value_EOL_MAX = 7;
};

struct type_EOL_ConsoleRoute
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.EOL_ConsoleRoute";
    inline static constexpr auto value_Inferred = 0;
    inline static constexpr auto value_Local = 1;
    inline static constexpr auto value_Server = 2;
    inline static constexpr auto value_HandlerManaged = 3;
    inline static constexpr auto value_EOL_MAX = 4;
};

struct type_EOL_ConsoleStateCategory
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.EOL_ConsoleStateCategory";
    inline static constexpr auto value_Gameplay = 0;
    inline static constexpr auto value_DebugTools = 1;
    inline static constexpr auto value_Rendering = 2;
    inline static constexpr auto value_Scalability = 3;
    inline static constexpr auto value_Audio = 4;
    inline static constexpr auto value_Networking = 5;
    inline static constexpr auto value_Other = 6;
    inline static constexpr auto value_EOL_MAX = 7;
};

struct type_EOL_ConsoleStateKind
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.EOL_ConsoleStateKind";
    inline static constexpr auto value_Boolean = 0;
    inline static constexpr auto value_Number = 1;
    inline static constexpr auto value_Text = 2;
    inline static constexpr auto value_CVar = 3;
    inline static constexpr auto value_Unavailable = 4;
    inline static constexpr auto value_EOL_MAX = 5;
};

struct type_EOL_ConsoleStateScope
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.EOL_ConsoleStateScope";
    inline static constexpr auto value_Inherit = 0;
    inline static constexpr auto value_Local = 1;
    inline static constexpr auto value_Server = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_EOL_ConsoleUIToggle
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.EOL_ConsoleUIToggle";
    inline static constexpr auto value_None = 0;
    inline static constexpr auto value_History = 1;
    inline static constexpr auto value_Log = 2;
    inline static constexpr auto value_Common = 3;
    inline static constexpr auto value_Favourites = 4;
    inline static constexpr auto value_Maximize = 5;
    inline static constexpr auto value_AutoClose = 6;
    inline static constexpr auto value_AutoScroll = 7;
    inline static constexpr auto value_StateSummary = 8;
    inline static constexpr auto value_OverrideDefaultConsole = 9;
    inline static constexpr auto value_Groups = 10;
    inline static constexpr auto value_EOL_MAX = 11;
};

struct type_EOL_ConsoleValueStatus
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.EOL_ConsoleValueStatus";
    inline static constexpr auto value_Resolved = 0;
    inline static constexpr auto value_Unknown = 1;
    inline static constexpr auto value_Missing = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_OL_ClassicConsole
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ClassicConsole";
};

struct type_OL_ConsoleAliasOptions
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleAliasOptions";
    inline static constexpr wchar_t field_Route[] = L"Route";
    inline static constexpr wchar_t field_Value[] = L"Value";
};

struct type_OL_ConsoleArgs
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleArgs";
    inline static constexpr wchar_t fn_Custom[] = L"/Script/OLDeveloperConsole.OL_ConsoleArgs:Custom";
    inline static constexpr wchar_t fn_Inferred[] = L"/Script/OLDeveloperConsole.OL_ConsoleArgs:Inferred";
    inline static constexpr wchar_t fn_String[] = L"/Script/OLDeveloperConsole.OL_ConsoleArgs:String";
    inline static constexpr wchar_t fn_bool[] = L"/Script/OLDeveloperConsole.OL_ConsoleArgs:bool";
    inline static constexpr wchar_t fn_float[] = L"/Script/OLDeveloperConsole.OL_ConsoleArgs:float";
    inline static constexpr wchar_t fn_int[] = L"/Script/OLDeveloperConsole.OL_ConsoleArgs:int";
};

struct type_OL_ConsoleArgumentBuilder
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleArgumentBuilder";
    inline static constexpr wchar_t field_Choices[] = L"Choices";
    inline static constexpr wchar_t field_DefaultValue[] = L"DefaultValue";
    inline static constexpr wchar_t field_Dependency[] = L"Dependency";
    inline static constexpr wchar_t field_ExampleProvider[] = L"ExampleProvider";
    inline static constexpr wchar_t field_Kind[] = L"Kind";
    inline static constexpr wchar_t field_Limits[] = L"Limits";
    inline static constexpr wchar_t field_ValueProvider[] = L"ValueProvider";
    inline static constexpr wchar_t field_Values[] = L"Values";
    inline static constexpr wchar_t field_bOptionalOmitted[] = L"bOptionalOmitted";
};

struct type_OL_ConsoleArgumentRange
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleArgumentRange";
    inline static constexpr wchar_t field_Maximum[] = L"Maximum";
    inline static constexpr wchar_t field_Minimum[] = L"Minimum";
};

struct type_OL_ConsoleAssetValues
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleAssetValues";
    inline static constexpr wchar_t fn_Enumerate[] = L"/Script/OLDeveloperConsole.OL_ConsoleAssetValues:Enumerate";
    inline static constexpr wchar_t fn_LoadedObject[] = L"/Script/OLDeveloperConsole.OL_ConsoleAssetValues:LoadedObject";
};

struct type_OL_ConsoleBoolArgumentBuilder
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleBoolArgumentBuilder";
    inline static constexpr wchar_t fn_Choice[] = L"/Script/OLDeveloperConsole.OL_ConsoleBoolArgumentBuilder:Choice";
    inline static constexpr wchar_t fn_Default[] = L"/Script/OLDeveloperConsole.OL_ConsoleBoolArgumentBuilder:Default";
    inline static constexpr wchar_t fn_DependsOn[] = L"/Script/OLDeveloperConsole.OL_ConsoleBoolArgumentBuilder:DependsOn";
    inline static constexpr wchar_t fn_Example[] = L"/Script/OLDeveloperConsole.OL_ConsoleBoolArgumentBuilder:Example";
    inline static constexpr wchar_t fn_Examples[] = L"/Script/OLDeveloperConsole.OL_ConsoleBoolArgumentBuilder:Examples";
    inline static constexpr wchar_t fn_OptionalOmitted[] = L"/Script/OLDeveloperConsole.OL_ConsoleBoolArgumentBuilder:OptionalOmitted";
};

struct type_OL_ConsoleCheat
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleCheat";
    inline static constexpr wchar_t fn_Define[] = L"/Script/OLDeveloperConsole.OL_ConsoleCheat:Define";
};

struct type_OL_ConsoleCommandBuilder
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder";
    inline static constexpr wchar_t fn_Alias[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:Alias";
    inline static constexpr wchar_t fn_AliasBool[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:AliasBool";
    inline static constexpr wchar_t fn_Arg[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:Arg";
    inline static constexpr wchar_t fn_ArgProvider[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:ArgProvider";
    inline static constexpr wchar_t fn_ExecuteByName[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:ExecuteByName";
    inline static constexpr wchar_t fn_HandlerManaged[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:HandlerManaged";
    inline static constexpr wchar_t fn_Help[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:Help";
    inline static constexpr wchar_t fn_Local[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:Local";
    inline static constexpr wchar_t fn_Name[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:Name";
    inline static constexpr wchar_t fn_OnServer[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:OnServer";
    inline static constexpr wchar_t fn_Origin[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:Origin";
    inline static constexpr wchar_t fn_State[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandBuilder:State";
    inline static constexpr wchar_t field_AliasOptions[] = L"AliasOptions";
    inline static constexpr wchar_t field_Aliases[] = L"Aliases";
    inline static constexpr wchar_t field_ArgumentNames[] = L"ArgumentNames";
    inline static constexpr wchar_t field_Arguments[] = L"Arguments";
    inline static constexpr wchar_t field_CommandName[] = L"CommandName";
    inline static constexpr wchar_t field_CommandOrigin[] = L"CommandOrigin";
    inline static constexpr wchar_t field_DefinitionClass[] = L"DefinitionClass";
    inline static constexpr wchar_t field_ExecClass[] = L"ExecClass";
    inline static constexpr wchar_t field_ExecFunction[] = L"ExecFunction";
    inline static constexpr wchar_t field_HandlerClass[] = L"HandlerClass";
    inline static constexpr wchar_t field_HandlerFunction[] = L"HandlerFunction";
    inline static constexpr wchar_t field_HelpText[] = L"HelpText";
    inline static constexpr wchar_t field_NativeHandlerClass[] = L"NativeHandlerClass";
    inline static constexpr wchar_t field_Route[] = L"Route";
    inline static constexpr wchar_t field_States[] = L"States";
    inline static constexpr wchar_t field_SuggestionClass[] = L"SuggestionClass";
    inline static constexpr wchar_t field_SuggestionFunction[] = L"SuggestionFunction";
    inline static constexpr wchar_t field_TargetName[] = L"TargetName";
    inline static constexpr wchar_t field_bAbilitySystemAlias[] = L"bAbilitySystemAlias";
    inline static constexpr wchar_t field_bCompletionOnly[] = L"bCompletionOnly";
    inline static constexpr wchar_t field_bInvalid[] = L"bInvalid";
};

struct type_OL_ConsoleCommandGroup
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandGroup";
    inline static constexpr wchar_t field_Commands[] = L"Commands";
    inline static constexpr wchar_t field_Name[] = L"Name";
};

struct type_OL_ConsoleCommandLabel
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandLabel";
    inline static constexpr wchar_t fn_SetContent[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommandLabel:SetContent";
};

struct type_OL_ConsoleCommonCommand
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleCommonCommand";
    inline static constexpr wchar_t field_Command[] = L"Command";
    inline static constexpr wchar_t field_ID[] = L"ID";
    inline static constexpr wchar_t field_Label[] = L"Label";
};

struct type_OL_ConsoleDefinitions
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleDefinitions";
    inline static constexpr wchar_t fn_Define[] = L"/Script/OLDeveloperConsole.OL_ConsoleDefinitions:Define";
};

struct type_OL_ConsoleEditorSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings";
    inline static constexpr wchar_t fn_FlushPreferences[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings:FlushPreferences";
    inline static constexpr wchar_t fn_GetBackgroundOpacity[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings:GetBackgroundOpacity";
    inline static constexpr wchar_t fn_GetCommandFeedbackDuration[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings:GetCommandFeedbackDuration";
    inline static constexpr wchar_t fn_GetConsoleShortcut[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings:GetConsoleShortcut";
    inline static constexpr wchar_t fn_GetDefaultConsoleShortcut[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings:GetDefaultConsoleShortcut";
    inline static constexpr wchar_t fn_GetMaxCommandFeedbackDuration[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings:GetMaxCommandFeedbackDuration";
    inline static constexpr wchar_t fn_SetAutoCloseOnFocusLost[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings:SetAutoCloseOnFocusLost";
    inline static constexpr wchar_t fn_SetBackgroundOpacity[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings:SetBackgroundOpacity";
    inline static constexpr wchar_t fn_SetCommandFeedbackDuration[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings:SetCommandFeedbackDuration";
    inline static constexpr wchar_t fn_SetConsoleShortcut[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings:SetConsoleShortcut";
    inline static constexpr wchar_t fn_SetToggle[] = L"/Script/OLDeveloperConsole.OL_ConsoleEditorSettings:SetToggle";
    inline static constexpr wchar_t field_BackgroundOpacity[] = L"BackgroundOpacity";
    inline static constexpr wchar_t field_CommandFeedbackDuration[] = L"CommandFeedbackDuration";
    inline static constexpr wchar_t field_CommandGroups[] = L"CommandGroups";
    inline static constexpr wchar_t field_ConsoleShortcut[] = L"ConsoleShortcut";
    inline static constexpr wchar_t field_FavouriteCommands[] = L"FavouriteCommands";
    inline static constexpr wchar_t field_OffLeashState[] = L"OffLeashState";
    inline static constexpr wchar_t field_PanelHeight[] = L"PanelHeight";
    inline static constexpr wchar_t field_UnrealState[] = L"UnrealState";
    inline static constexpr wchar_t field_bAutoCloseOnExecute[] = L"bAutoCloseOnExecute";
    inline static constexpr wchar_t field_bAutoCloseOnFocusLost[] = L"bAutoCloseOnFocusLost";
    inline static constexpr wchar_t field_bAutoScrollToLatest[] = L"bAutoScrollToLatest";
    inline static constexpr wchar_t field_bEnabled[] = L"bEnabled";
    inline static constexpr wchar_t field_bMaximized[] = L"bMaximized";
    inline static constexpr wchar_t field_bOverrideDefaultConsole[] = L"bOverrideDefaultConsole";
    inline static constexpr wchar_t field_bShowCommon[] = L"bShowCommon";
    inline static constexpr wchar_t field_bShowFavourites[] = L"bShowFavourites";
    inline static constexpr wchar_t field_bShowGroups[] = L"bShowGroups";
    inline static constexpr wchar_t field_bShowHistory[] = L"bShowHistory";
    inline static constexpr wchar_t field_bShowLog[] = L"bShowLog";
    inline static constexpr wchar_t field_bShowStateSummary[] = L"bShowStateSummary";
};

struct type_OL_ConsoleEngineStates
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleEngineStates";
    inline static constexpr wchar_t fn_ReadDebugCamera[] = L"/Script/OLDeveloperConsole.OL_ConsoleEngineStates:ReadDebugCamera";
    inline static constexpr wchar_t fn_ReadMovement[] = L"/Script/OLDeveloperConsole.OL_ConsoleEngineStates:ReadMovement";
    inline static constexpr wchar_t fn_ReadPlayersOnly[] = L"/Script/OLDeveloperConsole.OL_ConsoleEngineStates:ReadPlayersOnly";
};

struct type_OL_ConsoleExecuteButton
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleExecuteButton";
    inline static constexpr wchar_t field_bKeepOpenOnClick[] = L"bKeepOpenOnClick";
};

struct type_OL_ConsoleExecution
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleExecution";
    inline static constexpr wchar_t fn_Complete[] = L"/Script/OLDeveloperConsole.OL_ConsoleExecution:Complete";
    inline static constexpr wchar_t fn_Defer[] = L"/Script/OLDeveloperConsole.OL_ConsoleExecution:Defer";
    inline static constexpr wchar_t fn_Fail[] = L"/Script/OLDeveloperConsole.OL_ConsoleExecution:Fail";
    inline static constexpr wchar_t fn_IsActive[] = L"/Script/OLDeveloperConsole.OL_ConsoleExecution:IsActive";
    inline static constexpr wchar_t fn_Write[] = L"/Script/OLDeveloperConsole.OL_ConsoleExecution:Write";
    inline static constexpr wchar_t field_Handler[] = L"Handler";
    inline static constexpr wchar_t field_Player[] = L"Player";
};

struct type_OL_ConsoleFloatArgumentBuilder
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleFloatArgumentBuilder";
    inline static constexpr wchar_t fn_Choice[] = L"/Script/OLDeveloperConsole.OL_ConsoleFloatArgumentBuilder:Choice";
    inline static constexpr wchar_t fn_Default[] = L"/Script/OLDeveloperConsole.OL_ConsoleFloatArgumentBuilder:Default";
    inline static constexpr wchar_t fn_DependsOn[] = L"/Script/OLDeveloperConsole.OL_ConsoleFloatArgumentBuilder:DependsOn";
    inline static constexpr wchar_t fn_Example[] = L"/Script/OLDeveloperConsole.OL_ConsoleFloatArgumentBuilder:Example";
    inline static constexpr wchar_t fn_Examples[] = L"/Script/OLDeveloperConsole.OL_ConsoleFloatArgumentBuilder:Examples";
    inline static constexpr wchar_t fn_OptionalOmitted[] = L"/Script/OLDeveloperConsole.OL_ConsoleFloatArgumentBuilder:OptionalOmitted";
    inline static constexpr wchar_t fn_Range[] = L"/Script/OLDeveloperConsole.OL_ConsoleFloatArgumentBuilder:Range";
};

struct type_OL_ConsoleGroupRunCheat
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleGroupRunCheat";
    inline static constexpr wchar_t fn_Run[] = L"/Script/OLDeveloperConsole.OL_ConsoleGroupRunCheat:Run";
};

struct type_OL_ConsoleGroupValueProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleGroupValueProvider";
};

struct type_OL_ConsoleInput
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleInput";
    inline static constexpr wchar_t fn_BindConsole[] = L"/Script/OLDeveloperConsole.OL_ConsoleInput:BindConsole";
    inline static constexpr wchar_t field_Console[] = L"Console";
};

struct type_OL_ConsoleInputLayer
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleInputLayer";
    inline static constexpr wchar_t field_FocusTarget[] = L"FocusTarget";
};

struct type_OL_ConsoleIntArgumentBuilder
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleIntArgumentBuilder";
    inline static constexpr wchar_t fn_Choice[] = L"/Script/OLDeveloperConsole.OL_ConsoleIntArgumentBuilder:Choice";
    inline static constexpr wchar_t fn_Default[] = L"/Script/OLDeveloperConsole.OL_ConsoleIntArgumentBuilder:Default";
    inline static constexpr wchar_t fn_DependsOn[] = L"/Script/OLDeveloperConsole.OL_ConsoleIntArgumentBuilder:DependsOn";
    inline static constexpr wchar_t fn_Example[] = L"/Script/OLDeveloperConsole.OL_ConsoleIntArgumentBuilder:Example";
    inline static constexpr wchar_t fn_Examples[] = L"/Script/OLDeveloperConsole.OL_ConsoleIntArgumentBuilder:Examples";
    inline static constexpr wchar_t fn_OptionalOmitted[] = L"/Script/OLDeveloperConsole.OL_ConsoleIntArgumentBuilder:OptionalOmitted";
    inline static constexpr wchar_t fn_Range[] = L"/Script/OLDeveloperConsole.OL_ConsoleIntArgumentBuilder:Range";
};

struct type_OL_ConsoleMaterialState
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleMaterialState";
    inline static constexpr wchar_t fn_ReadScalar[] = L"/Script/OLDeveloperConsole.OL_ConsoleMaterialState:ReadScalar";
};

struct type_OL_ConsoleOption
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleOption";
    inline static constexpr wchar_t field_AssetPath[] = L"AssetPath";
    inline static constexpr wchar_t field_ContextRevision[] = L"ContextRevision";
    inline static constexpr wchar_t field_Destination[] = L"Destination";
    inline static constexpr wchar_t field_Detail[] = L"Detail";
    inline static constexpr wchar_t field_Icon[] = L"Icon";
    inline static constexpr wchar_t field_Identity[] = L"Identity";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_Origin[] = L"Origin";
    inline static constexpr wchar_t field_Provider[] = L"Provider";
    inline static constexpr wchar_t field_Resolution[] = L"Resolution";
    inline static constexpr wchar_t field_Status[] = L"Status";
    inline static constexpr wchar_t field_Value[] = L"Value";
};

struct type_OL_ConsoleOutputLabel
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleOutputLabel";
    inline static constexpr wchar_t fn_SetContent[] = L"/Script/OLDeveloperConsole.OL_ConsoleOutputLabel:SetContent";
};

struct type_OL_ConsoleOutputMessage
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleOutputMessage";
    inline static constexpr wchar_t field_Category[] = L"Category";
    inline static constexpr wchar_t field_Level[] = L"Level";
    inline static constexpr wchar_t field_Text[] = L"Text";
};

struct type_OL_ConsoleOutputSpan
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleOutputSpan";
    inline static constexpr wchar_t field_Category[] = L"Category";
    inline static constexpr wchar_t field_Length[] = L"Length";
    inline static constexpr wchar_t field_Level[] = L"Level";
    inline static constexpr wchar_t field_Start[] = L"Start";
};

struct type_OL_ConsolePreferences
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsolePreferences";
};

struct type_OL_ConsolePreviewProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsolePreviewProvider";
    inline static constexpr wchar_t fn_Add[] = L"/Script/OLDeveloperConsole.OL_ConsolePreviewProvider:Add";
    inline static constexpr wchar_t fn_BeginPreview[] = L"/Script/OLDeveloperConsole.OL_ConsolePreviewProvider:BeginPreview";
    inline static constexpr wchar_t fn_BuildPreview[] = L"/Script/OLDeveloperConsole.OL_ConsolePreviewProvider:BuildPreview";
    inline static constexpr wchar_t fn_CompactDetail[] = L"/Script/OLDeveloperConsole.OL_ConsolePreviewProvider:CompactDetail";
    inline static constexpr wchar_t fn_Reset[] = L"/Script/OLDeveloperConsole.OL_ConsolePreviewProvider:Reset";
    inline static constexpr wchar_t fn_ResetPreview[] = L"/Script/OLDeveloperConsole.OL_ConsolePreviewProvider:ResetPreview";
    inline static constexpr wchar_t fn_Update[] = L"/Script/OLDeveloperConsole.OL_ConsolePreviewProvider:Update";
    inline static constexpr wchar_t field_Rows[] = L"Rows";
    inline static constexpr wchar_t field_Status[] = L"Status";
    inline static constexpr wchar_t field_ThumbnailClass[] = L"ThumbnailClass";
    inline static constexpr wchar_t field_Title[] = L"Title";
    inline static constexpr wchar_t field_bComplete[] = L"bComplete";
    inline static constexpr wchar_t field_bLimited[] = L"bLimited";
    inline static constexpr wchar_t field_bUsesAsset[] = L"bUsesAsset";
};

struct type_OL_ConsolePreviewRow
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsolePreviewRow";
    inline static constexpr wchar_t field_Depth[] = L"Depth";
    inline static constexpr wchar_t field_Detail[] = L"Detail";
    inline static constexpr wchar_t field_Icon[] = L"Icon";
    inline static constexpr wchar_t field_Label[] = L"Label";
};

struct type_OL_ConsoleRecord
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleRecord";
    inline static constexpr wchar_t field_Command[] = L"Command";
    inline static constexpr wchar_t field_Context[] = L"Context";
    inline static constexpr wchar_t field_ID[] = L"ID";
    inline static constexpr wchar_t field_Output[] = L"Output";
    inline static constexpr wchar_t field_OutputSpans[] = L"OutputSpans";
    inline static constexpr wchar_t field_ResolvedCommand[] = L"ResolvedCommand";
    inline static constexpr wchar_t field_Route[] = L"Route";
    inline static constexpr wchar_t field_Source[] = L"Source";
    inline static constexpr wchar_t field_State[] = L"State";
    inline static constexpr wchar_t field_Time[] = L"Time";
};

struct type_OL_ConsoleRegistry
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleRegistry";
    inline static constexpr wchar_t fn_AbilitySystemAlias[] = L"/Script/OLDeveloperConsole.OL_ConsoleRegistry:AbilitySystemAlias";
    inline static constexpr wchar_t fn_DescribeConsole[] = L"/Script/OLDeveloperConsole.OL_ConsoleRegistry:DescribeConsole";
    inline static constexpr wchar_t fn_ExecByName[] = L"/Script/OLDeveloperConsole.OL_ConsoleRegistry:ExecByName";
    inline static constexpr wchar_t fn_Execute[] = L"/Script/OLDeveloperConsole.OL_ConsoleRegistry:Execute";
    inline static constexpr wchar_t fn_Get[] = L"/Script/OLDeveloperConsole.OL_ConsoleRegistry:Get";
    inline static constexpr wchar_t fn_GetValueTypes[] = L"/Script/OLDeveloperConsole.OL_ConsoleRegistry:GetValueTypes";
    inline static constexpr wchar_t fn_SuggestConsole[] = L"/Script/OLDeveloperConsole.OL_ConsoleRegistry:SuggestConsole";
    inline static constexpr wchar_t fn_ValueType[] = L"/Script/OLDeveloperConsole.OL_ConsoleRegistry:ValueType";
    inline static constexpr wchar_t field_ActiveExecutions[] = L"ActiveExecutions";
    inline static constexpr wchar_t field_Commands[] = L"Commands";
    inline static constexpr wchar_t field_DefiningClass[] = L"DefiningClass";
    inline static constexpr wchar_t field_Providers[] = L"Providers";
};

struct type_OL_ConsoleReorderGrip
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleReorderGrip";
    inline static constexpr wchar_t fn_SetRow[] = L"/Script/OLDeveloperConsole.OL_ConsoleReorderGrip:SetRow";
    inline static constexpr wchar_t fn_TakeDrop[] = L"/Script/OLDeveloperConsole.OL_ConsoleReorderGrip:TakeDrop";
};

struct type_OL_ConsoleResizeGrip
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleResizeGrip";
    inline static constexpr wchar_t fn_BindConsole[] = L"/Script/OLDeveloperConsole.OL_ConsoleResizeGrip:BindConsole";
    inline static constexpr wchar_t field_Console[] = L"Console";
};

struct type_OL_ConsoleRouteIcon
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleRouteIcon";
    inline static constexpr wchar_t fn_SetRoute[] = L"/Script/OLDeveloperConsole.OL_ConsoleRouteIcon:SetRoute";
};

struct type_OL_ConsoleState
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleState";
    inline static constexpr wchar_t fn_Boolean[] = L"/Script/OLDeveloperConsole.OL_ConsoleState:Boolean";
    inline static constexpr wchar_t fn_CVar[] = L"/Script/OLDeveloperConsole.OL_ConsoleState:CVar";
    inline static constexpr wchar_t fn_Number[] = L"/Script/OLDeveloperConsole.OL_ConsoleState:Number";
    inline static constexpr wchar_t fn_Text[] = L"/Script/OLDeveloperConsole.OL_ConsoleState:Text";
};

struct type_OL_ConsoleStateBuilder
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateBuilder";
    inline static constexpr wchar_t fn_Actors[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateBuilder:Actors";
    inline static constexpr wchar_t fn_Category[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateBuilder:Category";
    inline static constexpr wchar_t fn_Default[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateBuilder:Default";
    inline static constexpr wchar_t fn_Label[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateBuilder:Label";
    inline static constexpr wchar_t fn_Local[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateBuilder:Local";
    inline static constexpr wchar_t fn_OnServer[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateBuilder:OnServer";
    inline static constexpr wchar_t fn_ReadByName[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateBuilder:ReadByName";
    inline static constexpr wchar_t fn_StoredArgument[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateBuilder:StoredArgument";
    inline static constexpr wchar_t field_ActorClass[] = L"ActorClass";
    inline static constexpr wchar_t field_Baseline[] = L"Baseline";
    inline static constexpr wchar_t field_DisplayLabel[] = L"DisplayLabel";
    inline static constexpr wchar_t field_ID[] = L"ID";
    inline static constexpr wchar_t field_Kind[] = L"Kind";
    inline static constexpr wchar_t field_NativeReaderClass[] = L"NativeReaderClass";
    inline static constexpr wchar_t field_Reader[] = L"Reader";
    inline static constexpr wchar_t field_ReaderClass[] = L"ReaderClass";
    inline static constexpr wchar_t field_Scope[] = L"Scope";
    inline static constexpr wchar_t field_StateCategory[] = L"StateCategory";
    inline static constexpr wchar_t field_bStoredArgument[] = L"bStoredArgument";
    inline static constexpr wchar_t field_bValid[] = L"bValid";
};

struct type_OL_ConsoleStateCategories
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateCategories";
    inline static constexpr wchar_t field_Audio[] = L"Audio";
    inline static constexpr wchar_t field_DebugTools[] = L"DebugTools";
    inline static constexpr wchar_t field_Gameplay[] = L"Gameplay";
    inline static constexpr wchar_t field_Networking[] = L"Networking";
    inline static constexpr wchar_t field_Other[] = L"Other";
    inline static constexpr wchar_t field_Rendering[] = L"Rendering";
    inline static constexpr wchar_t field_Scalability[] = L"Scalability";
};

struct type_OL_ConsoleStateContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateContext";
    inline static constexpr wchar_t fn_Boolean[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateContext:Boolean";
    inline static constexpr wchar_t fn_DefaultNumber[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateContext:DefaultNumber";
    inline static constexpr wchar_t fn_Number[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateContext:Number";
    inline static constexpr wchar_t fn_Text[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateContext:Text";
    inline static constexpr wchar_t fn_Unavailable[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateContext:Unavailable";
    inline static constexpr wchar_t field_Actor[] = L"Actor";
    inline static constexpr wchar_t field_Player[] = L"Player";
};

struct type_OL_ConsoleStateEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateEntry";
    inline static constexpr wchar_t field_DefaultValue[] = L"DefaultValue";
    inline static constexpr wchar_t field_Detail[] = L"Detail";
    inline static constexpr wchar_t field_ID[] = L"ID";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_Origin[] = L"Origin";
    inline static constexpr wchar_t field_Value[] = L"Value";
    inline static constexpr wchar_t field_bAvailable[] = L"bAvailable";
    inline static constexpr wchar_t field_bServer[] = L"bServer";
};

struct type_OL_ConsoleStateWidget
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateWidget";
    inline static constexpr wchar_t fn_UpdateSummary[] = L"/Script/OLDeveloperConsole.OL_ConsoleStateWidget:UpdateSummary";
};

struct type_OL_ConsoleStringArgumentBuilder
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleStringArgumentBuilder";
    inline static constexpr wchar_t fn_Choice[] = L"/Script/OLDeveloperConsole.OL_ConsoleStringArgumentBuilder:Choice";
    inline static constexpr wchar_t fn_Default[] = L"/Script/OLDeveloperConsole.OL_ConsoleStringArgumentBuilder:Default";
    inline static constexpr wchar_t fn_DependsOn[] = L"/Script/OLDeveloperConsole.OL_ConsoleStringArgumentBuilder:DependsOn";
    inline static constexpr wchar_t fn_Example[] = L"/Script/OLDeveloperConsole.OL_ConsoleStringArgumentBuilder:Example";
    inline static constexpr wchar_t fn_Examples[] = L"/Script/OLDeveloperConsole.OL_ConsoleStringArgumentBuilder:Examples";
    inline static constexpr wchar_t fn_OptionalOmitted[] = L"/Script/OLDeveloperConsole.OL_ConsoleStringArgumentBuilder:OptionalOmitted";
    inline static constexpr wchar_t fn_Range[] = L"/Script/OLDeveloperConsole.OL_ConsoleStringArgumentBuilder:Range";
};

struct type_OL_ConsoleSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem";
    inline static constexpr wchar_t fn_AddGroup[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:AddGroup";
    inline static constexpr wchar_t fn_ApplyPanelPreferences[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:ApplyPanelPreferences";
    inline static constexpr wchar_t fn_Close[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:Close";
    inline static constexpr wchar_t fn_Describe[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:Describe";
    inline static constexpr wchar_t fn_Execute[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:Execute";
    inline static constexpr wchar_t fn_ForPlayer[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:ForPlayer";
    inline static constexpr wchar_t fn_GetCommandIdentity[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:GetCommandIdentity";
    inline static constexpr wchar_t fn_GetCommandOrigin[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:GetCommandOrigin";
    inline static constexpr wchar_t fn_GetContext[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:GetContext";
    inline static constexpr wchar_t fn_GetLog[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:GetLog";
    inline static constexpr wchar_t fn_GetLogMessages[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:GetLogMessages";
    inline static constexpr wchar_t fn_GetLogRevision[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:GetLogRevision";
    inline static constexpr wchar_t fn_GetLogTail[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:GetLogTail";
    inline static constexpr wchar_t fn_GetSuggestion[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:GetSuggestion";
    inline static constexpr wchar_t fn_GetSuggestionCount[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:GetSuggestionCount";
    inline static constexpr wchar_t fn_GetValueContext[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:GetValueContext";
    inline static constexpr wchar_t fn_Insert[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:Insert";
    inline static constexpr wchar_t fn_IsFavourite[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:IsFavourite";
    inline static constexpr wchar_t fn_MoveFavourite[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:MoveFavourite";
    inline static constexpr wchar_t fn_MoveGroup[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:MoveGroup";
    inline static constexpr wchar_t fn_Refresh[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:Refresh";
    inline static constexpr wchar_t fn_RemoveGroup[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:RemoveGroup";
    inline static constexpr wchar_t fn_RenameGroup[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:RenameGroup";
    inline static constexpr wchar_t fn_Save[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:Save";
    inline static constexpr wchar_t fn_Select[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:Select";
    inline static constexpr wchar_t fn_SelectHistory[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:SelectHistory";
    inline static constexpr wchar_t fn_SetAutoCloseOnExecute[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:SetAutoCloseOnExecute";
    inline static constexpr wchar_t fn_SetAutoScrollToLatest[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:SetAutoScrollToLatest";
    inline static constexpr wchar_t fn_SetGroupCommands[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:SetGroupCommands";
    inline static constexpr wchar_t fn_SetMaximized[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:SetMaximized";
    inline static constexpr wchar_t fn_SetPanelVisible[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:SetPanelVisible";
    inline static constexpr wchar_t fn_SetSidePanels[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:SetSidePanels";
    inline static constexpr wchar_t fn_SetStateSummary[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:SetStateSummary";
    inline static constexpr wchar_t fn_SubmitInput[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:SubmitInput";
    inline static constexpr wchar_t fn_TimeAgo[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:TimeAgo";
    inline static constexpr wchar_t fn_Toggle[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:Toggle";
    inline static constexpr wchar_t fn_ToggleFavourite[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:ToggleFavourite";
    inline static constexpr wchar_t fn_UpdateStateSummary[] = L"/Script/OLDeveloperConsole.OL_ConsoleSubsystem:UpdateStateSummary";
    inline static constexpr wchar_t field_ActiveArgument[] = L"ActiveArgument";
    inline static constexpr wchar_t field_ActiveCommand[] = L"ActiveCommand";
    inline static constexpr wchar_t field_BackgroundOpacity[] = L"BackgroundOpacity";
    inline static constexpr wchar_t field_Favourites[] = L"Favourites";
    inline static constexpr wchar_t field_Groups[] = L"Groups";
    inline static constexpr wchar_t field_HelpArguments[] = L"HelpArguments";
    inline static constexpr wchar_t field_HelpCommand[] = L"HelpCommand";
    inline static constexpr wchar_t field_HelpDescription[] = L"HelpDescription";
    inline static constexpr wchar_t field_Hint[] = L"Hint";
    inline static constexpr wchar_t field_History[] = L"History";
    inline static constexpr wchar_t field_HistoryLineCount[] = L"HistoryLineCount";
    inline static constexpr wchar_t field_HistoryOffset[] = L"HistoryOffset";
    inline static constexpr wchar_t field_HistoryPageSize[] = L"HistoryPageSize";
    inline static constexpr wchar_t field_HistoryRevision[] = L"HistoryRevision";
    inline static constexpr wchar_t field_Input[] = L"Input";
    inline static constexpr wchar_t field_InputLayer[] = L"InputLayer";
    inline static constexpr wchar_t field_InputWidget[] = L"InputWidget";
    inline static constexpr wchar_t field_LatestCommandOutput[] = L"LatestCommandOutput";
    inline static constexpr wchar_t field_OutputRevision[] = L"OutputRevision";
    inline static constexpr wchar_t field_PanelHeight[] = L"PanelHeight";
    inline static constexpr wchar_t field_Selected[] = L"Selected";
    inline static constexpr wchar_t field_SelectedHistoryId[] = L"SelectedHistoryId";
    inline static constexpr wchar_t field_StateEntries[] = L"StateEntries";
    inline static constexpr wchar_t field_StateRevision[] = L"StateRevision";
    inline static constexpr wchar_t field_StateStatus[] = L"StateStatus";
    inline static constexpr wchar_t field_SuggestionOffset[] = L"SuggestionOffset";
    inline static constexpr wchar_t field_SuggestionPageSize[] = L"SuggestionPageSize";
    inline static constexpr wchar_t field_SuggestionsRevision[] = L"SuggestionsRevision";
    inline static constexpr wchar_t field_View[] = L"View";
    inline static constexpr wchar_t field_bAutoCloseOnExecute[] = L"bAutoCloseOnExecute";
    inline static constexpr wchar_t field_bAutoScrollToLatest[] = L"bAutoScrollToLatest";
    inline static constexpr wchar_t field_bCommon[] = L"bCommon";
    inline static constexpr wchar_t field_bFavourites[] = L"bFavourites";
    inline static constexpr wchar_t field_bGroups[] = L"bGroups";
    inline static constexpr wchar_t field_bHintError[] = L"bHintError";
    inline static constexpr wchar_t field_bLibrary[] = L"bLibrary";
    inline static constexpr wchar_t field_bLog[] = L"bLog";
    inline static constexpr wchar_t field_bMaximized[] = L"bMaximized";
    inline static constexpr wchar_t field_bOverrideDefaultConsole[] = L"bOverrideDefaultConsole";
    inline static constexpr wchar_t field_bStateSummary[] = L"bStateSummary";
    inline static constexpr wchar_t field_bVisible[] = L"bVisible";
};

struct type_OL_ConsoleSuggestionScroll
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleSuggestionScroll";
    inline static constexpr wchar_t fn_BindConsole[] = L"/Script/OLDeveloperConsole.OL_ConsoleSuggestionScroll:BindConsole";
    inline static constexpr wchar_t field_Console[] = L"Console";
};

struct type_OL_ConsoleThumbnail
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleThumbnail";
    inline static constexpr wchar_t fn_SetOption[] = L"/Script/OLDeveloperConsole.OL_ConsoleThumbnail:SetOption";
    inline static constexpr wchar_t fn_SetPreview[] = L"/Script/OLDeveloperConsole.OL_ConsoleThumbnail:SetPreview";
};

struct type_OL_ConsoleTransport
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleTransport";
    inline static constexpr wchar_t fn_ClientOutput[] = L"/Script/OLDeveloperConsole.OL_ConsoleTransport:ClientOutput";
    inline static constexpr wchar_t fn_ClientState[] = L"/Script/OLDeveloperConsole.OL_ConsoleTransport:ClientState";
    inline static constexpr wchar_t fn_ServerEndState[] = L"/Script/OLDeveloperConsole.OL_ConsoleTransport:ServerEndState";
    inline static constexpr wchar_t fn_ServerRun[] = L"/Script/OLDeveloperConsole.OL_ConsoleTransport:ServerRun";
    inline static constexpr wchar_t fn_ServerState[] = L"/Script/OLDeveloperConsole.OL_ConsoleTransport:ServerState";
};

struct type_OL_ConsoleValueContext
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleValueContext";
    inline static constexpr wchar_t field_DependencyValue[] = L"DependencyValue";
    inline static constexpr wchar_t field_Input[] = L"Input";
    inline static constexpr wchar_t field_ParameterClass[] = L"ParameterClass";
    inline static constexpr wchar_t field_Player[] = L"Player";
    inline static constexpr wchar_t field_bRemoteValues[] = L"bRemoteValues";
};

struct type_OL_ConsoleValueProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleValueProvider";
    inline static constexpr wchar_t fn_Complete[] = L"/Script/OLDeveloperConsole.OL_ConsoleValueProvider:Complete";
    inline static constexpr wchar_t fn_ResolveValue[] = L"/Script/OLDeveloperConsole.OL_ConsoleValueProvider:ResolveValue";
    inline static constexpr wchar_t field_RefreshSeconds[] = L"RefreshSeconds";
    inline static constexpr wchar_t field_TypeID[] = L"TypeID";
    inline static constexpr wchar_t field_bFilterByInput[] = L"bFilterByInput";
};

struct type_OL_ConsoleValueResult
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleValueResult";
    inline static constexpr wchar_t field_Error[] = L"Error";
    inline static constexpr wchar_t field_Value[] = L"Value";
    inline static constexpr wchar_t field_bValid[] = L"bValid";
};

struct type_OL_ConsoleView
{
    inline static constexpr wchar_t path[] = L"/Script/OLDeveloperConsole.OL_ConsoleView";
    inline static constexpr wchar_t fn_BindPreferences[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:BindPreferences";
    inline static constexpr wchar_t fn_CreatePreferencesContent[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:CreatePreferencesContent";
    inline static constexpr wchar_t fn_GetCommonCommands[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:GetCommonCommands";
    inline static constexpr wchar_t fn_GetCommonShortcut[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:GetCommonShortcut";
    inline static constexpr wchar_t fn_GetFavouriteShortcut[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:GetFavouriteShortcut";
    inline static constexpr wchar_t fn_GetOriginBrush[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:GetOriginBrush";
    inline static constexpr wchar_t fn_GetOutputColor[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:GetOutputColor";
    inline static constexpr wchar_t fn_GetRecordOutput[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:GetRecordOutput";
    inline static constexpr wchar_t fn_GetUIToggleLabel[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:GetUIToggleLabel";
    inline static constexpr wchar_t fn_GetUIToggleShortcut[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:GetUIToggleShortcut";
    inline static constexpr wchar_t fn_HandlePreferencesClicked[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:HandlePreferencesClicked";
    inline static constexpr wchar_t fn_LayoutToolbar[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:LayoutToolbar";
    inline static constexpr wchar_t fn_ToggleUI[] = L"/Script/OLDeveloperConsole.OL_ConsoleView:ToggleUI";
    inline static constexpr wchar_t field_Console[] = L"Console";
    inline static constexpr wchar_t field_HistoryRegion[] = L"HistoryRegion";
    inline static constexpr wchar_t field_Preferences[] = L"Preferences";
    inline static constexpr wchar_t field_SuggestionRegion[] = L"SuggestionRegion";
};

}
