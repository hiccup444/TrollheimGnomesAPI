---@meta
do
--- /Script/OLWorldDebug.EOL_WorldDebugCaptureState
---@class TG.Script_OLWorldDebug_EOL_WorldDebugCaptureState
---@field Complete integer
---@field Updating integer
---@field NotRecorded integer
---@field Unavailable integer
---@field Unsupported integer
---@field InvalidData integer
---@field RequiresPIE integer
---@field ReportLimit integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLWorldDebug.EOL_WorldDebugLayer
---@class TG.Script_OLWorldDebug_EOL_WorldDebugLayer
---@field Streaming integer
---@field PCG integer
---@field Locations integer
---@field Construction integer
---@field Foliage integer
---@field Persistence integer
---@field Replication integer
---@field Clients integer
---@field Biomes integer
---@field Population integer
---@field Identities integer
---@field Spawnpoints integer
---@field Campsites integer
---@field SpatialSources integer
---@field PopulationSources integer
---@field LocationSources integer
---@field Caves integer
---@field Streams integer
---@field Paths integer
---@field Meshes integer
---@field Count integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLWorldDebug.EOL_WorldDebugNetKind
---@class TG.Script_OLWorldDebug_EOL_WorldDebugNetKind
---@field Other integer
---@field Player integer
---@field Character integer
---@field Mineable integer
---@field Harvestable integer
---@field Resource integer
---@field Item integer
---@field Construction integer
---@field Vehicle integer
---@field Projectile integer
---@field Destructible integer
---@field Foliage integer
---@field WorldState integer
---@field Controller integer
---@field Effect integer
---@field Count integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLWorldDebug.EOL_WorldDebugPCGScope
---@class TG.Script_OLWorldDebug_EOL_WorldDebugPCGScope
---@field Unknown integer
---@field GlobalGrid integer
---@field LocalComponent integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLWorldDebug.EOL_WorldDebugPCGTrigger
---@class TG.Script_OLWorldDebug_EOL_WorldDebugPCGTrigger
---@field Unknown integer
---@field OnLoad integer
---@field OnDemand integer
---@field Runtime integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLWorldDebug.EOL_WorldDebugSeverity
---@class TG.Script_OLWorldDebug_EOL_WorldDebugSeverity
---@field Normal integer
---@field Warning integer
---@field Error integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLWorldDebug.EOL_WorldDebugStatValueKind
---@class TG.Script_OLWorldDebug_EOL_WorldDebugStatValueKind
---@field Unavailable integer
---@field Count integer
---@field Measurement integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLWorldDebug.EOL_WorldDebugState
---@class TG.Script_OLWorldDebug_EOL_WorldDebugState
---@field Unknown integer
---@field Absent integer
---@field Pending integer
---@field Present integer
---@field Generating integer
---@field Different integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugActionProvider
---@class TG.Script_OLWorldDebug_OL_WorldDebugActionProvider: TG.Script_OLWorldDebug_OL_WorldDebugService
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugCaptureIssue
---@class TG.Script_OLWorldDebug_OL_WorldDebugCaptureIssue
---@field Count integer
---@field Reason string
---@field Sources any
---@field State integer
---@field Unit string
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugCaptureSource
---@class TG.Script_OLWorldDebug_OL_WorldDebugCaptureSource
---@field Context string
---@field Path string
---@field Type string
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugContextMenu
---@class TG.Script_OLWorldDebug_OL_WorldDebugContextMenu: TG.Script_OLWorldDebug_OL_WorldDebugEmmsWidget
---@field Window TG.Script_OLWorldDebug_OL_WorldDebugWindow
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugEmmsExtension
---@class TG.Script_OLWorldDebug_OL_WorldDebugEmmsExtension
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugEmmsView
---@class TG.Script_OLWorldDebug_OL_WorldDebugEmmsView: TG.Script_OLWorldDebug_OL_WorldDebugEmmsWidget
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugEmmsWidget
---@class TG.Script_OLWorldDebug_OL_WorldDebugEmmsWidget
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugEntry
---@class TG.Script_OLWorldDebug_OL_WorldDebugEntry
---@field Arguments any
---@field Command string
---@field ContentSummary string
---@field ContextName string
---@field Extent any
---@field Facts any
---@field FeaturePath any
---@field Grid string
---@field Indicators any
---@field Key string
---@field Label string
---@field Layer integer
---@field Location TG.Script_OLWorldDebug_OL_WorldDebugLocationData
---@field Mesh TG.Script_OLWorldDebug_OL_WorldDebugMeshData
---@field OuterRadius number
---@field PCG TG.Script_OLWorldDebug_OL_WorldDebugPCGData
---@field Parent string
---@field Population TG.Script_OLWorldDebug_OL_WorldDebugPopulationData
---@field Position any
---@field Radius number
---@field ReceiptKey string
---@field Replication TG.Script_OLWorldDebug_OL_WorldDebugReplicationData
---@field Requesters any
---@field Spatial TG.Script_OLWorldDebug_OL_WorldDebugSpatialData
---@field State integer
---@field Yaw number
---@field bActive boolean
---@field bCampDetail boolean
---@field bCell boolean
---@field bDemanded boolean
---@field bDetailsAvailable boolean
---@field bHasPosition boolean
---@field bStatsSummary boolean
---@field bTerrainSpline boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugFact
---@class TG.Script_OLWorldDebug_OL_WorldDebugFact
---@field ID any
---@field Label string
---@field Severity integer
---@field Value string
---@field bRetainInSummary boolean
---@field bShowInInspector boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugFrame
---@class TG.Script_OLWorldDebug_OL_WorldDebugFrame
---@field Availability any
---@field CapturedAt number
---@field CoverageCenter any
---@field CoverageExtent any
---@field Entries any
---@field LayerOmissions any
---@field Observer string
---@field Omitted integer
---@field Query TG.Script_OLWorldDebug_OL_WorldDebugQuery
---@field Stats any
---@field StatsCapturedAt number
---@field WorldSize number
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugGlyph
---@class TG.Script_OLWorldDebug_OL_WorldDebugGlyph
---@field AuthoredIcon any
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugHealthIcon
---@class TG.Script_OLWorldDebug_OL_WorldDebugHealthIcon
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugInputLayer
---@class TG.Script_OLWorldDebug_OL_WorldDebugInputLayer
---@field FocusTarget TG.Script_OLWorldDebug_OL_WorldDebugWindow
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugLocationData
---@class TG.Script_OLWorldDebug_OL_WorldDebugLocationData
---@field LocationContext string
---@field LocationDistance integer
---@field LocationNearestSource number
---@field LocationRuleSummary any
---@field LocationRules any
---@field LocationRulesOmitted integer
---@field LocationSourcesInRange integer
---@field LocationType string
---@field bHasDistance boolean
---@field bHasNearestSource boolean
---@field bLocationAlwaysLoaded boolean
---@field bLocationOwned boolean
---@field bSourcesObserved boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugLocationObservation
---@class TG.Script_OLWorldDebug_OL_WorldDebugLocationObservation: TG.Script_OLWorldDebug_OL_WorldDebugObserver
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugLocationRule
---@class TG.Script_OLWorldDebug_OL_WorldDebugLocationRule
---@field Extent any
---@field Kind integer
---@field Label string
---@field Position any
---@field Radius number
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugMap
---@class TG.Script_OLWorldDebug_OL_WorldDebugMap
---@field PlacementInset TG.Script_OLWorldDebug_OL_WorldDebugPlacementInset
---@field Window TG.Script_OLWorldDebug_OL_WorldDebugWindow
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugMenu
---@class TG.Script_OLWorldDebug_OL_WorldDebugMenu: TG.Script_OLWorldDebug_OL_WorldDebugEmmsWidget
---@field Window TG.Script_OLWorldDebug_OL_WorldDebugWindow
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugMenuAnchor
---@class TG.Script_OLWorldDebug_OL_WorldDebugMenuAnchor
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugMeshData
---@class TG.Script_OLWorldDebug_OL_WorldDebugMeshData
---@field Asset string
---@field Component string
---@field FailedReads integer
---@field InView integer
---@field Inspected integer
---@field InstanceIndex integer
---@field Prepared integer
---@field TotalInstances integer
---@field bExpanded boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugNetwork
---@class TG.Script_OLWorldDebug_OL_WorldDebugNetwork
---@field WorldDebugConnect fun(self: TG.Script_OLWorldDebug_OL_WorldDebugNetwork)
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugObserver
---@class TG.Script_OLWorldDebug_OL_WorldDebugObserver: TG.Script_OLWorldDebug_OL_WorldDebugService
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugPCGActivity
---@class TG.Script_OLWorldDebug_OL_WorldDebugPCGActivity: TG.Script_OLWorldDebug_OL_WorldDebugProvider
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugPCGData
---@class TG.Script_OLWorldDebug_OL_WorldDebugPCGData
---@field PCGBrushCenter any
---@field PCGBrushExtent any
---@field PCGCellCoordinates string
---@field PCGCompletions integer
---@field PCGContent any
---@field PCGContentOmitted integer
---@field PCGContentUnresolved integer
---@field PCGEventAge number
---@field PCGGridSize integer
---@field PCGIdentity string
---@field PCGLastEvent string
---@field PCGOriginal string
---@field PCGOriginalLabel string
---@field PCGOutputs integer
---@field PCGPlacementIssue string
---@field PCGPreviewGrids any
---@field PCGPreviewOmitted integer
---@field PCGProfile string
---@field PCGResources integer
---@field PCGScope integer
---@field PCGTrigger integer
---@field bHasEventAge boolean
---@field bPCGBrushBounds boolean
---@field bPCGCell boolean
---@field bPCGContentSampled boolean
---@field bPCGDomain boolean
---@field bPCGGenerated boolean
---@field bPCGPartitionBoundsOnly boolean
---@field bResourcesAvailable boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugPCGGridPreview
---@class TG.Script_OLWorldDebug_OL_WorldDebugPCGGridPreview
---@field DomainProfile string
---@field GridSize integer
---@field Max any
---@field Min any
---@field Original string
---@field Profile string
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugPCGOutput
---@class TG.Script_OLWorldDebug_OL_WorldDebugPCGOutput
---@field Key string
---@field Kind string
---@field Label string
---@field Position any
---@field Resource string
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugPacket
---@class TG.Script_OLWorldDebug_OL_WorldDebugPacket
---@field Bytes any
---@field Offset integer
---@field Request any
---@field Total integer
---@field Transfer any
---@field bAuthority boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugPlacementInset
---@class TG.Script_OLWorldDebug_OL_WorldDebugPlacementInset: TG.Script_OLWorldDebug_OL_WorldDebugEmmsWidget
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugPopulationData
---@class TG.Script_OLWorldDebug_OL_WorldDebugPopulationData
---@field PopulationRequests integer
---@field PopulationSampleAge number
---@field PopulationType string
---@field bHasSampleAge boolean
---@field bPopulationCell boolean
---@field bPopulationSource boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugPopulationObservation
---@class TG.Script_OLWorldDebug_OL_WorldDebugPopulationObservation: TG.Script_OLWorldDebug_OL_WorldDebugObserver
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugPreferences
---@class TG.Script_OLWorldDebug_OL_WorldDebugPreferences: TG.Script_OLWorldDebug_OL_WorldDebugViewState
---@field CaptureInterval number
---@field ConstructionDetailVersion integer
---@field CustomLayers any
---@field InspectorWidth number
---@field LegendWidth number
---@field ObservationLimit integer
---@field SearchWidth number
---@field StatsWidth number
---@field bInspector boolean
---@field bLegend boolean
---@field bMaximized boolean
---@field bPlacementRulesExpanded boolean
---@field bSearch boolean
---@field bServerObservations boolean
---@field bSkipTeleportLoading boolean
---@field bStats boolean
---@field bWarnBeforeGeneration boolean
---@field bWarnBeforeReplacingPCGOutput boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugProvider
---@class TG.Script_OLWorldDebug_OL_WorldDebugProvider: TG.Script_OLWorldDebug_OL_WorldDebugService
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugQuery
---@class TG.Script_OLWorldDebug_OL_WorldDebugQuery
---@field ClientId integer
---@field Grid string
---@field LayerMask integer
---@field MeshCenter any
---@field MeshExtent any
---@field MeshGroup string
---@field MeshReadLimit integer
---@field ObservationLimit integer
---@field SearchText string
---@field SelectedKey string
---@field SelectedKeys any
---@field SelectedLocation string
---@field bHasClient boolean
---@field bMeshOverview boolean
---@field bStats boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugQuickSelect
---@class TG.Script_OLWorldDebug_OL_WorldDebugQuickSelect
---@field Glyphs any
---@field Session TG.Script_OLWorldDebug_OL_WorldDebugSession
---@field SelectOption fun(self: TG.Script_OLWorldDebug_OL_WorldDebugQuickSelect, Key: string, Type: integer)
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugReplicationData
---@class TG.Script_OLWorldDebug_OL_WorldDebugReplicationData
---@field NetActorClass string
---@field NetClient string
---@field NetConnectionState string
---@field NetCullDistance number
---@field NetKind integer
---@field NetRelevancyPolicy string
---@field bNetActor boolean
---@field bNetClientObserved boolean
---@field bNetDistanceRelevancy boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugResizeHandle
---@class TG.Script_OLWorldDebug_OL_WorldDebugResizeHandle
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugResourceProvider
---@class TG.Script_OLWorldDebug_OL_WorldDebugResourceProvider: TG.Script_OLWorldDebug_OL_WorldDebugService
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugSearch
---@class TG.Script_OLWorldDebug_OL_WorldDebugSearch: TG.Script_OLWorldDebug_OL_WorldDebugEmmsWidget
---@field Items any
---@field List any
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugSearchEntry
---@class TG.Script_OLWorldDebug_OL_WorldDebugSearchEntry
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugSearchItem
---@class TG.Script_OLWorldDebug_OL_WorldDebugSearchItem
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugService
---@class TG.Script_OLWorldDebug_OL_WorldDebugService
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugSession
---@class TG.Script_OLWorldDebug_OL_WorldDebugSession
---@field BackgroundMapMaterial any
---@field LocationIcons any
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugSpatialData
---@class TG.Script_OLWorldDebug_OL_WorldDebugSpatialData
---@field NativeDemandAge number
---@field NativeLoaded integer
---@field NativeSources any
---@field NativeTargets integer
---@field bDemandObserved boolean
---@field bNativeSource boolean
---@field bNativeTarget boolean
---@field bTargetsObserved boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugSpatialObservation
---@class TG.Script_OLWorldDebug_OL_WorldDebugSpatialObservation: TG.Script_OLWorldDebug_OL_WorldDebugObserver
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStatColumn
---@class TG.Script_OLWorldDebug_OL_WorldDebugStatColumn
---@field Decimals integer
---@field EquivalentSummary any
---@field HelpText string
---@field ID any
---@field Label string
---@field bInitiallyAvailable boolean
---@field bSummary boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStatEntry
---@class TG.Script_OLWorldDebug_OL_WorldDebugStatEntry
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStatFinding
---@class TG.Script_OLWorldDebug_OL_WorldDebugStatFinding
---@field Columns any
---@field Denominator integer
---@field Message string
---@field Numerator integer
---@field RuleId any
---@field Severity integer
---@field bHasRatio boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStatGroup
---@class TG.Script_OLWorldDebug_OL_WorldDebugStatGroup
---@field CaptureIssues any
---@field Columns any
---@field ID string
---@field Label string
---@field Layer integer
---@field Rows any
---@field Scope string
---@field bComplete boolean
---@field bFollowSelection boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStatItem
---@class TG.Script_OLWorldDebug_OL_WorldDebugStatItem
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStatRow
---@class TG.Script_OLWorldDebug_OL_WorldDebugStatRow
---@field Findings any
---@field Key string
---@field Label string
---@field Note string
---@field ObjectPath string
---@field Position any
---@field SelectionKey string
---@field Severity integer
---@field Values any
---@field bHasPosition boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStatValue
---@class TG.Script_OLWorldDebug_OL_WorldDebugStatValue
---@field Count integer
---@field Kind integer
---@field Measurement number
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStatsCapture
---@class TG.Script_OLWorldDebug_OL_WorldDebugStatsCapture
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStatsPanel
---@class TG.Script_OLWorldDebug_OL_WorldDebugStatsPanel: TG.Script_OLWorldDebug_OL_WorldDebugEmmsWidget
---@field State TG.Script_OLWorldDebug_OL_WorldDebugStatsState
---@field Table any
---@field MakeMenu fun(self: TG.Script_OLWorldDebug_OL_WorldDebugStatsPanel): any
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStatsState
---@class TG.Script_OLWorldDebug_OL_WorldDebugStatsState
---@field Items any
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStatsTotals
---@class TG.Script_OLWorldDebug_OL_WorldDebugStatsTotals: TG.Script_OLWorldDebug_OL_WorldDebugEmmsWidget
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugStreamingActorObservation
---@class TG.Script_OLWorldDebug_OL_WorldDebugStreamingActorObservation: TG.Script_OLWorldDebug_OL_WorldDebugObserver
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugSubsystem
---@class TG.Script_OLWorldDebug_OL_WorldDebugSubsystem
---@field InputLayer TG.Script_OLWorldDebug_OL_WorldDebugInputLayer
---@field Window TG.Script_OLWorldDebug_OL_WorldDebugWindow
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugTransport
---@class TG.Script_OLWorldDebug_OL_WorldDebugTransport
---@field ClientAck fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, Transfer: any, EndOffset: integer, bCancelled: boolean)
---@field ClientCapture fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, RequestID: any, Center: any, Extent: any, Query: TG.Script_OLWorldDebug_OL_WorldDebugQuery)
---@field ClientFeedback fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, Message: string)
---@field ClientObserve fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport)
---@field ClientPacket fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, Packet: TG.Script_OLWorldDebug_OL_WorldDebugPacket)
---@field ClientReportFailed fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, RequestID: any, bAuthority: boolean, Message: string)
---@field ClientTravelFeedback fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, Message: string)
---@field ServerAck fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, Transfer: any, EndOffset: integer, bCancelled: boolean)
---@field ServerObserve fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, bHasClient: boolean, ClientId: integer)
---@field ServerPacket fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, Packet: TG.Script_OLWorldDebug_OL_WorldDebugPacket)
---@field ServerReportFailed fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, RequestID: any)
---@field ServerRequest fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, RequestID: any, Center: any, Extent: any, Query: TG.Script_OLWorldDebug_OL_WorldDebugQuery)
---@field ServerTeleport fun(self: TG.Script_OLWorldDebug_OL_WorldDebugTransport, Position: any, bAll: boolean, bSkipLoading: boolean)
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugViewSelector
---@class TG.Script_OLWorldDebug_OL_WorldDebugViewSelector: TG.Script_OLWorldDebug_OL_WorldDebugMenuAnchor
---@field CreateMenu fun(self: TG.Script_OLWorldDebug_OL_WorldDebugViewSelector): any
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugViewState
---@class TG.Script_OLWorldDebug_OL_WorldDebugViewState
---@field AreaOpacity number
---@field BiomeDarkening number
---@field BorderWidth number
---@field CampDetailMaxMetersPerPixel number
---@field CavePathOpacity number
---@field CellMinPixels number
---@field ConstructionDotMetersPerPixel number
---@field DemandOpacity number
---@field EmptyCellOpacity number
---@field Grid string
---@field GridDarkening number
---@field IndicatorMinCellPixels number
---@field IndicatorOpacity number
---@field MapBackgroundBrightness number
---@field MapBackgroundOpacity number
---@field MarkerSize number
---@field PCGCompletionSeconds number
---@field PCGCornerMinPixels number
---@field PCGDomainOpacity number
---@field PCGGeneratedSaturation number
---@field PCGIdleOpacity number
---@field PCGIdleSaturation number
---@field PCGLocalFillOpacity number
---@field PCGOverlapOpacity number
---@field PCGProfile string
---@field PCGRangeOpacity number
---@field PCGRangeWidth number
---@field PCGUnfocusedOpacity number
---@field PopulationRangeOpacity number
---@field PopulationRangeWidth number
---@field SimplifyAboveMetersPerPixel number
---@field StreamPathOpacity number
---@field TerrainLineWidth number
---@field UnloadedCellOpacity number
---@field View string
---@field WildlifePathOpacity number
---@field bCamera boolean
---@field bCampMarkersAtAllZooms boolean
---@field bCampRanges boolean
---@field bDemand boolean
---@field bLabels boolean
---@field bMapBackground boolean
---@field bMapBackgroundReveal boolean
---@field bMeshInstances boolean
---@field bPCGActivity boolean
---@field bPCGCleanupRanges boolean
---@field bPCGFocusCells boolean
---@field bPCGOverlapPreview boolean
---@field bPCGRanges boolean
---@field bPopulationCells boolean
---@field bPopulationRanges boolean
---@field bPopulationRetention boolean
---@field bRanges boolean
---@field bRelationships boolean
---@field bReplicationRanges boolean
---@field bShowEmptyCells boolean
---@field bTerrainDirections boolean
---@field bTerrainSamples boolean
---@field bWorldBounds boolean
local declaration = {}
end

do
--- /Script/OLWorldDebug.OL_WorldDebugWindow
---@class TG.Script_OLWorldDebug_OL_WorldDebugWindow: TG.Script_OLWorldDebug_OL_WorldDebugEmmsWidget
---@field ContextMenu any
---@field Session TG.Script_OLWorldDebug_OL_WorldDebugSession
---@field CreateCanvasMenu fun(self: TG.Script_OLWorldDebug_OL_WorldDebugWindow): any
---@field CreateLayersMenu fun(self: TG.Script_OLWorldDebug_OL_WorldDebugWindow): any
---@field CreateQuickSelectMenu fun(self: TG.Script_OLWorldDebug_OL_WorldDebugWindow): any
local declaration = {}
end
