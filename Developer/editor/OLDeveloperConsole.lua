---@meta
do
--- /Script/OLDeveloperConsole.EOL_ConsoleArgumentKind
---@class TG.Script_OLDeveloperConsole_EOL_ConsoleArgumentKind
---@field Inferred integer
---@field String integer
---@field Integer integer
---@field Number integer
---@field Boolean integer
---@field Custom integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.EOL_ConsoleOrigin
---@class TG.Script_OLDeveloperConsole_EOL_ConsoleOrigin
---@field Unreal integer
---@field Project integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.EOL_ConsoleOutputLevel
---@class TG.Script_OLDeveloperConsole_EOL_ConsoleOutputLevel
---@field Log integer
---@field Display integer
---@field Warning integer
---@field Error integer
---@field Fatal integer
---@field Verbose integer
---@field VeryVerbose integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.EOL_ConsoleRoute
---@class TG.Script_OLDeveloperConsole_EOL_ConsoleRoute
---@field Inferred integer
---@field Local integer
---@field Server integer
---@field HandlerManaged integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.EOL_ConsoleStateCategory
---@class TG.Script_OLDeveloperConsole_EOL_ConsoleStateCategory
---@field Gameplay integer
---@field DebugTools integer
---@field Rendering integer
---@field Scalability integer
---@field Audio integer
---@field Networking integer
---@field Other integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.EOL_ConsoleStateKind
---@class TG.Script_OLDeveloperConsole_EOL_ConsoleStateKind
---@field Boolean integer
---@field Number integer
---@field Text integer
---@field CVar integer
---@field Unavailable integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.EOL_ConsoleStateScope
---@class TG.Script_OLDeveloperConsole_EOL_ConsoleStateScope
---@field Inherit integer
---@field Local integer
---@field Server integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.EOL_ConsoleUIToggle
---@class TG.Script_OLDeveloperConsole_EOL_ConsoleUIToggle
---@field None integer
---@field History integer
---@field Log integer
---@field Common integer
---@field Favourites integer
---@field Maximize integer
---@field AutoClose integer
---@field AutoScroll integer
---@field StateSummary integer
---@field OverrideDefaultConsole integer
---@field Groups integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.EOL_ConsoleValueStatus
---@class TG.Script_OLDeveloperConsole_EOL_ConsoleValueStatus
---@field Resolved integer
---@field Unknown integer
---@field Missing integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ClassicConsole
---@class TG.Script_OLDeveloperConsole_OL_ClassicConsole
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleAliasOptions
---@class TG.Script_OLDeveloperConsole_OL_ConsoleAliasOptions
---@field Route integer
---@field Value any
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleArgs
---@class TG.Script_OLDeveloperConsole_OL_ConsoleArgs
---@field Custom fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleArgs, Provider: any): TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder
---@field Inferred fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleArgs): TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder
---@field String fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleArgs): TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder
---@field bool fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleArgs): TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder
---@field float fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleArgs): TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder
---@field int fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleArgs): TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleArgumentBuilder
---@class TG.Script_OLDeveloperConsole_OL_ConsoleArgumentBuilder
---@field Choices any
---@field DefaultValue any
---@field Dependency any
---@field ExampleProvider any
---@field Kind integer
---@field Limits any
---@field ValueProvider any
---@field Values any
---@field bOptionalOmitted boolean
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleArgumentRange
---@class TG.Script_OLDeveloperConsole_OL_ConsoleArgumentRange
---@field Maximum number
---@field Minimum number
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleAssetValues
---@class TG.Script_OLDeveloperConsole_OL_ConsoleAssetValues
---@field Enumerate fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleAssetValues, Type: any): any
---@field LoadedObject fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleAssetValues, Option: TG.Script_OLDeveloperConsole_OL_ConsoleOption): any
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleBoolArgumentBuilder
---@class TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder: TG.Script_OLDeveloperConsole_OL_ConsoleArgumentBuilder
---@field Choice fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder, Value: boolean, Label: string): TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder
---@field Default fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder, Value: boolean): TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder
---@field DependsOn fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder, Argument: any): TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder
---@field Example fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder, Value: boolean, Label: string): TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder
---@field Examples fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder, Provider: any): TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder
---@field OptionalOmitted fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleBoolArgumentBuilder
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleCheat
---@class TG.Script_OLDeveloperConsole_OL_ConsoleCheat
---@field Define fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCheat, Command: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleCommandBuilder
---@class TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field AliasOptions any
---@field Aliases any
---@field ArgumentNames any
---@field Arguments any
---@field CommandName string
---@field CommandOrigin any
---@field DefinitionClass any
---@field ExecClass any
---@field ExecFunction any
---@field HandlerClass any
---@field HandlerFunction any
---@field HelpText string
---@field NativeHandlerClass any
---@field Route integer
---@field States any
---@field SuggestionClass any
---@field SuggestionFunction any
---@field TargetName string
---@field bAbilitySystemAlias boolean
---@field bCompletionOnly boolean
---@field bInvalid boolean
---@field Alias fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder, Value: string, Routing: integer): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field AliasBool fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder, Value: string, Argument: boolean, Routing: integer): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field Arg fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder, Argument: any, Specification: TG.Script_OLDeveloperConsole_OL_ConsoleArgumentBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field ArgProvider fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder, Argument: any, Provider: any): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field ExecuteByName fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder, Function: any): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field HandlerManaged fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field Help fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder, Value: string): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field Local fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field Name fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder, Value: string): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field OnServer fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field Origin fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder, Value: integer): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field State fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder, Specification: TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleCommandGroup
---@class TG.Script_OLDeveloperConsole_OL_ConsoleCommandGroup
---@field Commands any
---@field Name string
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleCommandLabel
---@class TG.Script_OLDeveloperConsole_OL_ConsoleCommandLabel
---@field SetContent fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleCommandLabel, Label: string, Arguments: string, NameColor: any, bWrap: boolean, Description: string)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleCommonCommand
---@class TG.Script_OLDeveloperConsole_OL_ConsoleCommonCommand
---@field Command string
---@field ID any
---@field Label string
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleDefinitions
---@class TG.Script_OLDeveloperConsole_OL_ConsoleDefinitions
---@field Define fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleDefinitions, Registry: TG.Script_OLDeveloperConsole_OL_ConsoleRegistry)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleEditorSettings
---@class TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings
---@field BackgroundOpacity number
---@field CommandFeedbackDuration number
---@field CommandGroups any
---@field ConsoleShortcut any
---@field FavouriteCommands any
---@field OffLeashState TG.Script_OLDeveloperConsole_OL_ConsoleStateCategories
---@field PanelHeight number
---@field UnrealState TG.Script_OLDeveloperConsole_OL_ConsoleStateCategories
---@field bAutoCloseOnExecute boolean
---@field bAutoCloseOnFocusLost boolean
---@field bAutoScrollToLatest boolean
---@field bEnabled boolean
---@field bMaximized boolean
---@field bOverrideDefaultConsole boolean
---@field bShowCommon boolean
---@field bShowFavourites boolean
---@field bShowGroups boolean
---@field bShowHistory boolean
---@field bShowLog boolean
---@field bShowStateSummary boolean
---@field FlushPreferences fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings)
---@field GetBackgroundOpacity fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings): number
---@field GetCommandFeedbackDuration fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings): number
---@field GetConsoleShortcut fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings): any
---@field GetDefaultConsoleShortcut fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings): any
---@field GetMaxCommandFeedbackDuration fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings): number
---@field SetAutoCloseOnFocusLost fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings, bValue: boolean)
---@field SetBackgroundOpacity fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings, Opacity: number)
---@field SetCommandFeedbackDuration fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings, Seconds: number)
---@field SetConsoleShortcut fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings, Chord: any): any
---@field SetToggle fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEditorSettings, Toggle: integer, bValue: boolean)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleEngineStates
---@class TG.Script_OLDeveloperConsole_OL_ConsoleEngineStates: TG.Script_OLDeveloperConsole_OL_ConsoleDefinitions
---@field ReadDebugCamera fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEngineStates, Context: TG.Script_OLDeveloperConsole_OL_ConsoleStateContext)
---@field ReadMovement fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEngineStates, Context: TG.Script_OLDeveloperConsole_OL_ConsoleStateContext)
---@field ReadPlayersOnly fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleEngineStates, Context: TG.Script_OLDeveloperConsole_OL_ConsoleStateContext)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleExecuteButton
---@class TG.Script_OLDeveloperConsole_OL_ConsoleExecuteButton
---@field bKeepOpenOnClick boolean
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleExecution
---@class TG.Script_OLDeveloperConsole_OL_ConsoleExecution
---@field Handler any
---@field Player any
---@field Complete fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleExecution)
---@field Defer fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleExecution)
---@field Fail fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleExecution, Message: string)
---@field IsActive fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleExecution): boolean
---@field Write fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleExecution, Text: string)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleFloatArgumentBuilder
---@class TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder: TG.Script_OLDeveloperConsole_OL_ConsoleArgumentBuilder
---@field Choice fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder, Value: number, Label: string): TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder
---@field Default fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder, Value: number): TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder
---@field DependsOn fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder, Argument: any): TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder
---@field Example fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder, Value: number, Label: string): TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder
---@field Examples fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder, Provider: any): TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder
---@field OptionalOmitted fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder
---@field Range fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder, Min: number, Max: number): TG.Script_OLDeveloperConsole_OL_ConsoleFloatArgumentBuilder
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleGroupRunCheat
---@class TG.Script_OLDeveloperConsole_OL_ConsoleGroupRunCheat: TG.Script_OLDeveloperConsole_OL_ConsoleCheat
---@field Run fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleGroupRunCheat, Context: TG.Script_OLDeveloperConsole_OL_ConsoleExecution, Group: string)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleGroupValueProvider
---@class TG.Script_OLDeveloperConsole_OL_ConsoleGroupValueProvider: TG.Script_OLDeveloperConsole_OL_ConsoleValueProvider
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleInput
---@class TG.Script_OLDeveloperConsole_OL_ConsoleInput
---@field Console TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem
---@field BindConsole fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleInput, InConsole: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleInputLayer
---@class TG.Script_OLDeveloperConsole_OL_ConsoleInputLayer
---@field FocusTarget any
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleIntArgumentBuilder
---@class TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder: TG.Script_OLDeveloperConsole_OL_ConsoleArgumentBuilder
---@field Choice fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder, Value: integer, Label: string): TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder
---@field Default fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder, Value: integer): TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder
---@field DependsOn fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder, Argument: any): TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder
---@field Example fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder, Value: integer, Label: string): TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder
---@field Examples fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder, Provider: any): TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder
---@field OptionalOmitted fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder
---@field Range fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder, Min: number, Max: number): TG.Script_OLDeveloperConsole_OL_ConsoleIntArgumentBuilder
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleMaterialState
---@class TG.Script_OLDeveloperConsole_OL_ConsoleMaterialState
---@field ReadScalar fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleMaterialState, Context: TG.Script_OLDeveloperConsole_OL_ConsoleStateContext, Collection: any, Parameter: any)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleOption
---@class TG.Script_OLDeveloperConsole_OL_ConsoleOption
---@field AssetPath any
---@field ContextRevision integer
---@field Destination integer
---@field Detail string
---@field Icon any
---@field Identity any
---@field Label string
---@field Origin integer
---@field Provider any
---@field Resolution integer
---@field Status string
---@field Value string
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleOutputLabel
---@class TG.Script_OLDeveloperConsole_OL_ConsoleOutputLabel
---@field SetContent fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleOutputLabel, Message: TG.Script_OLDeveloperConsole_OL_ConsoleOutputMessage, bWrap: boolean)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleOutputMessage
---@class TG.Script_OLDeveloperConsole_OL_ConsoleOutputMessage
---@field Category string
---@field Level integer
---@field Text string
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleOutputSpan
---@class TG.Script_OLDeveloperConsole_OL_ConsoleOutputSpan
---@field Category string
---@field Length integer
---@field Level integer
---@field Start integer
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsolePreferences
---@class TG.Script_OLDeveloperConsole_OL_ConsolePreferences
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsolePreviewProvider
---@class TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider: TG.Script_OLDeveloperConsole_OL_ConsoleValueProvider
---@field Rows any
---@field Status string
---@field ThumbnailClass any
---@field Title string
---@field bComplete boolean
---@field bLimited boolean
---@field bUsesAsset boolean
---@field Add fun(self: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider, Label: string, Detail: string, Depth: integer)
---@field BeginPreview fun(self: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider, Context: TG.Script_OLDeveloperConsole_OL_ConsoleValueContext, Option: TG.Script_OLDeveloperConsole_OL_ConsoleOption, Asset: any)
---@field BuildPreview fun(self: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider, Context: TG.Script_OLDeveloperConsole_OL_ConsoleValueContext, Option: TG.Script_OLDeveloperConsole_OL_ConsoleOption, Asset: any)
---@field CompactDetail fun(self: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider, Option: TG.Script_OLDeveloperConsole_OL_ConsoleOption): string
---@field Reset fun(self: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider)
---@field ResetPreview fun(self: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider)
---@field Update fun(self: TG.Script_OLDeveloperConsole_OL_ConsolePreviewProvider, DeltaTime: number)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsolePreviewRow
---@class TG.Script_OLDeveloperConsole_OL_ConsolePreviewRow
---@field Depth integer
---@field Detail string
---@field Icon any
---@field Label string
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleRecord
---@class TG.Script_OLDeveloperConsole_OL_ConsoleRecord
---@field Command string
---@field Context string
---@field ID string
---@field Output string
---@field OutputSpans any
---@field ResolvedCommand string
---@field Route string
---@field Source string
---@field State string
---@field Time string
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleRegistry
---@class TG.Script_OLDeveloperConsole_OL_ConsoleRegistry
---@field ActiveExecutions any
---@field Commands any
---@field DefiningClass any
---@field Providers any
---@field AbilitySystemAlias fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleRegistry, Command: string, Class: any, Function: any): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field DescribeConsole fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleRegistry, Command: string): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field ExecByName fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleRegistry, Class: any, Function: any): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field Execute fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleRegistry, Player: any, Command: string)
---@field Get fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleRegistry): TG.Script_OLDeveloperConsole_OL_ConsoleRegistry
---@field GetValueTypes fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleRegistry): any
---@field SuggestConsole fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleRegistry, Command: string): TG.Script_OLDeveloperConsole_OL_ConsoleCommandBuilder
---@field ValueType fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleRegistry, TypeID: any): any
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleReorderGrip
---@class TG.Script_OLDeveloperConsole_OL_ConsoleReorderGrip
---@field SetRow fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleReorderGrip, InList: any, InIndex: integer, InLabel: string)
---@field TakeDrop fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleReorderGrip, Rows: any): integer
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleResizeGrip
---@class TG.Script_OLDeveloperConsole_OL_ConsoleResizeGrip
---@field Console TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem
---@field BindConsole fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleResizeGrip, InConsole: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleRouteIcon
---@class TG.Script_OLDeveloperConsole_OL_ConsoleRouteIcon
---@field SetRoute fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleRouteIcon, Destination: string, Color: any)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleState
---@class TG.Script_OLDeveloperConsole_OL_ConsoleState
---@field Boolean fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleState, ID: any): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
---@field CVar fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleState): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
---@field Number fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleState, ID: any): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
---@field Text fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleState, ID: any): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleStateBuilder
---@class TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
---@field ActorClass any
---@field Baseline any
---@field DisplayLabel string
---@field ID any
---@field Kind integer
---@field NativeReaderClass any
---@field Reader any
---@field ReaderClass any
---@field Scope integer
---@field StateCategory any
---@field bStoredArgument boolean
---@field bValid boolean
---@field Actors fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder, Class: any): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
---@field Category fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder, Value: integer): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
---@field Default fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder, Value: string): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
---@field Label fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder, Value: string): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
---@field Local fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
---@field OnServer fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
---@field ReadByName fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder, Function: any): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
---@field StoredArgument fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleStateBuilder
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleStateCategories
---@class TG.Script_OLDeveloperConsole_OL_ConsoleStateCategories
---@field Audio boolean
---@field DebugTools boolean
---@field Gameplay boolean
---@field Networking boolean
---@field Other boolean
---@field Rendering boolean
---@field Scalability boolean
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleStateContext
---@class TG.Script_OLDeveloperConsole_OL_ConsoleStateContext
---@field Actor any
---@field Player any
---@field Boolean fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateContext, Value: boolean)
---@field DefaultNumber fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateContext, Value: number)
---@field Number fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateContext, Value: number)
---@field Text fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateContext, Value: string)
---@field Unavailable fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateContext, Reason: string)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleStateEntry
---@class TG.Script_OLDeveloperConsole_OL_ConsoleStateEntry
---@field DefaultValue string
---@field Detail string
---@field ID string
---@field Label string
---@field Origin integer
---@field Value string
---@field bAvailable boolean
---@field bServer boolean
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleStateWidget
---@class TG.Script_OLDeveloperConsole_OL_ConsoleStateWidget
---@field UpdateSummary fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStateWidget, Console: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Width: number, MaximumHeight: number, LayoutScale: number): number
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleStringArgumentBuilder
---@class TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder: TG.Script_OLDeveloperConsole_OL_ConsoleArgumentBuilder
---@field Choice fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder, Value: string, Label: string): TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder
---@field Default fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder, Value: string): TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder
---@field DependsOn fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder, Argument: any): TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder
---@field Example fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder, Value: string, Label: string): TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder
---@field Examples fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder, Provider: any): TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder
---@field OptionalOmitted fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder): TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder
---@field Range fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder, Min: number, Max: number): TG.Script_OLDeveloperConsole_OL_ConsoleStringArgumentBuilder
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleSubsystem
---@class TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem
---@field ActiveArgument string
---@field ActiveCommand string
---@field BackgroundOpacity number
---@field Favourites any
---@field Groups any
---@field HelpArguments string
---@field HelpCommand string
---@field HelpDescription string
---@field Hint string
---@field History any
---@field HistoryLineCount integer
---@field HistoryOffset integer
---@field HistoryPageSize integer
---@field HistoryRevision integer
---@field Input string
---@field InputLayer TG.Script_OLDeveloperConsole_OL_ConsoleInputLayer
---@field InputWidget TG.Script_OLDeveloperConsole_OL_ConsoleInput
---@field LatestCommandOutput any
---@field OutputRevision integer
---@field PanelHeight number
---@field Selected any
---@field SelectedHistoryId any
---@field StateEntries any
---@field StateRevision integer
---@field StateStatus string
---@field SuggestionOffset integer
---@field SuggestionPageSize integer
---@field SuggestionsRevision integer
---@field View TG.Script_OLDeveloperConsole_OL_ConsoleView
---@field bAutoCloseOnExecute boolean
---@field bAutoScrollToLatest boolean
---@field bCommon boolean
---@field bFavourites boolean
---@field bGroups boolean
---@field bHintError boolean
---@field bLibrary boolean
---@field bLog boolean
---@field bMaximized boolean
---@field bOverrideDefaultConsole boolean
---@field bStateSummary boolean
---@field bVisible boolean
---@field AddGroup fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem): integer
---@field ApplyPanelPreferences fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem)
---@field Close fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem)
---@field Describe fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Command: string): string
---@field Execute fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Command: string, Source: string, bKeepOpen: boolean)
---@field ForPlayer fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Player: any): TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem
---@field GetCommandIdentity fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Command: string): string
---@field GetCommandOrigin fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Command: string): integer
---@field GetContext fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem): string
---@field GetLog fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem): string
---@field GetLogMessages fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem): any
---@field GetLogRevision fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem): integer
---@field GetLogTail fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem): string
---@field GetSuggestion fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Index: integer): TG.Script_OLDeveloperConsole_OL_ConsoleOption
---@field GetSuggestionCount fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem): integer
---@field GetValueContext fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem): TG.Script_OLDeveloperConsole_OL_ConsoleValueContext
---@field Insert fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Command: string)
---@field IsFavourite fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Command: string): boolean
---@field MoveFavourite fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, From: integer, To: integer)
---@field MoveGroup fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, From: integer, To: integer)
---@field Refresh fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem)
---@field RemoveGroup fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Index: integer)
---@field RenameGroup fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Index: integer, Name: string): any
---@field Save fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem)
---@field Select fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Index: integer)
---@field SelectHistory fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, ID: string)
---@field SetAutoCloseOnExecute fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, bEnabled: boolean)
---@field SetAutoScrollToLatest fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, bEnabled: boolean)
---@field SetGroupCommands fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Index: integer, Commands: any)
---@field SetMaximized fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, bEnabled: boolean)
---@field SetPanelVisible fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Panel: integer, bEnabled: boolean)
---@field SetSidePanels fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, bShowCommon: boolean, bShowFavourites: boolean)
---@field SetStateSummary fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, bEnabled: boolean)
---@field SubmitInput fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, bKeepOpen: boolean)
---@field TimeAgo fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Timestamp: string): string
---@field Toggle fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem)
---@field ToggleFavourite fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, Command: string)
---@field UpdateStateSummary fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleSuggestionScroll
---@class TG.Script_OLDeveloperConsole_OL_ConsoleSuggestionScroll
---@field Console TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem
---@field BindConsole fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleSuggestionScroll, InConsole: TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem, bForHistory: boolean)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleThumbnail
---@class TG.Script_OLDeveloperConsole_OL_ConsoleThumbnail
---@field SetOption fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleThumbnail, Option: TG.Script_OLDeveloperConsole_OL_ConsoleOption)
---@field SetPreview fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleThumbnail, Texture: any)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleTransport
---@class TG.Script_OLDeveloperConsole_OL_ConsoleTransport
---@field ClientOutput fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleTransport, ID: string, Output: any, State: string)
---@field ClientState fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleTransport, Request: any, Entries: any, Omitted: integer, bAvailable: boolean, bUnchanged: boolean)
---@field ServerEndState fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleTransport, Request: any)
---@field ServerRun fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleTransport, ID: string, Command: string)
---@field ServerState fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleTransport, Request: any, Categories: integer)
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleValueContext
---@class TG.Script_OLDeveloperConsole_OL_ConsoleValueContext
---@field DependencyValue any
---@field Input string
---@field ParameterClass any
---@field Player any
---@field bRemoteValues boolean
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleValueProvider
---@class TG.Script_OLDeveloperConsole_OL_ConsoleValueProvider
---@field RefreshSeconds any
---@field TypeID any
---@field bFilterByInput boolean
---@field Complete fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleValueProvider, Query: TG.Script_OLDeveloperConsole_OL_ConsoleValueContext): any
---@field ResolveValue fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleValueProvider, Query: TG.Script_OLDeveloperConsole_OL_ConsoleValueContext, Value: string): TG.Script_OLDeveloperConsole_OL_ConsoleValueResult
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleValueResult
---@class TG.Script_OLDeveloperConsole_OL_ConsoleValueResult
---@field Error string
---@field Value string
---@field bValid boolean
local declaration = {}
end

do
--- /Script/OLDeveloperConsole.OL_ConsoleView
---@class TG.Script_OLDeveloperConsole_OL_ConsoleView
---@field Console TG.Script_OLDeveloperConsole_OL_ConsoleSubsystem
---@field HistoryRegion any
---@field Preferences any
---@field SuggestionRegion any
---@field BindPreferences fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView, Anchor: any, Button: any)
---@field CreatePreferencesContent fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView): any
---@field GetCommonCommands fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView): any
---@field GetCommonShortcut fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView, ID: any): string
---@field GetFavouriteShortcut fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView, SlotIndex: integer): string
---@field GetOriginBrush fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView, Origin: integer): any
---@field GetOutputColor fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView, Level: integer): any
---@field GetRecordOutput fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView, Record: TG.Script_OLDeveloperConsole_OL_ConsoleRecord, Offset: integer, Length: integer): TG.Script_OLDeveloperConsole_OL_ConsoleOutputMessage
---@field GetUIToggleLabel fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView, Toggle: integer): string
---@field GetUIToggleShortcut fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView, Toggle: integer): string
---@field HandlePreferencesClicked fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView)
---@field LayoutToolbar fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView, ToolBar: any, AlignmentGap: any, Width: number): number
---@field ToggleUI fun(self: TG.Script_OLDeveloperConsole_OL_ConsoleView, Toggle: integer)
local declaration = {}
end
