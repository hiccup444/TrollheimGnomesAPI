#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLWorldDebug
{
struct type_EOL_WorldDebugCaptureState
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.EOL_WorldDebugCaptureState";
    inline static constexpr auto value_Complete = 0;
    inline static constexpr auto value_Updating = 1;
    inline static constexpr auto value_NotRecorded = 2;
    inline static constexpr auto value_Unavailable = 3;
    inline static constexpr auto value_Unsupported = 4;
    inline static constexpr auto value_InvalidData = 5;
    inline static constexpr auto value_RequiresPIE = 6;
    inline static constexpr auto value_ReportLimit = 7;
    inline static constexpr auto value_EOL_MAX = 8;
};

struct type_EOL_WorldDebugLayer
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.EOL_WorldDebugLayer";
    inline static constexpr auto value_Streaming = 0;
    inline static constexpr auto value_PCG = 1;
    inline static constexpr auto value_Locations = 2;
    inline static constexpr auto value_Construction = 3;
    inline static constexpr auto value_Foliage = 4;
    inline static constexpr auto value_Persistence = 5;
    inline static constexpr auto value_Replication = 6;
    inline static constexpr auto value_Clients = 7;
    inline static constexpr auto value_Biomes = 8;
    inline static constexpr auto value_Population = 9;
    inline static constexpr auto value_Identities = 10;
    inline static constexpr auto value_Spawnpoints = 11;
    inline static constexpr auto value_Campsites = 12;
    inline static constexpr auto value_SpatialSources = 13;
    inline static constexpr auto value_PopulationSources = 14;
    inline static constexpr auto value_LocationSources = 15;
    inline static constexpr auto value_Caves = 16;
    inline static constexpr auto value_Streams = 17;
    inline static constexpr auto value_Paths = 18;
    inline static constexpr auto value_Meshes = 19;
    inline static constexpr auto value_Count = 20;
    inline static constexpr auto value_EOL_MAX = 21;
};

struct type_EOL_WorldDebugNetKind
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.EOL_WorldDebugNetKind";
    inline static constexpr auto value_Other = 0;
    inline static constexpr auto value_Player = 1;
    inline static constexpr auto value_Character = 2;
    inline static constexpr auto value_Mineable = 3;
    inline static constexpr auto value_Harvestable = 4;
    inline static constexpr auto value_Resource = 5;
    inline static constexpr auto value_Item = 6;
    inline static constexpr auto value_Construction = 7;
    inline static constexpr auto value_Vehicle = 8;
    inline static constexpr auto value_Projectile = 9;
    inline static constexpr auto value_Destructible = 10;
    inline static constexpr auto value_Foliage = 11;
    inline static constexpr auto value_WorldState = 12;
    inline static constexpr auto value_Controller = 13;
    inline static constexpr auto value_Effect = 14;
    inline static constexpr auto value_Count = 15;
    inline static constexpr auto value_EOL_MAX = 16;
};

struct type_EOL_WorldDebugPCGScope
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.EOL_WorldDebugPCGScope";
    inline static constexpr auto value_Unknown = 0;
    inline static constexpr auto value_GlobalGrid = 1;
    inline static constexpr auto value_LocalComponent = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_EOL_WorldDebugPCGTrigger
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.EOL_WorldDebugPCGTrigger";
    inline static constexpr auto value_Unknown = 0;
    inline static constexpr auto value_OnLoad = 1;
    inline static constexpr auto value_OnDemand = 2;
    inline static constexpr auto value_Runtime = 3;
    inline static constexpr auto value_EOL_MAX = 4;
};

struct type_EOL_WorldDebugSeverity
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.EOL_WorldDebugSeverity";
    inline static constexpr auto value_Normal = 0;
    inline static constexpr auto value_Warning = 1;
    inline static constexpr auto value_Error = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_EOL_WorldDebugStatValueKind
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.EOL_WorldDebugStatValueKind";
    inline static constexpr auto value_Unavailable = 0;
    inline static constexpr auto value_Count = 1;
    inline static constexpr auto value_Measurement = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_EOL_WorldDebugState
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.EOL_WorldDebugState";
    inline static constexpr auto value_Unknown = 0;
    inline static constexpr auto value_Absent = 1;
    inline static constexpr auto value_Pending = 2;
    inline static constexpr auto value_Present = 3;
    inline static constexpr auto value_Generating = 4;
    inline static constexpr auto value_Different = 5;
    inline static constexpr auto value_EOL_MAX = 6;
};

struct type_OL_WorldDebugActionProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugActionProvider";
};

struct type_OL_WorldDebugCaptureIssue
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugCaptureIssue";
    inline static constexpr wchar_t field_Count[] = L"Count";
    inline static constexpr wchar_t field_Reason[] = L"Reason";
    inline static constexpr wchar_t field_Sources[] = L"Sources";
    inline static constexpr wchar_t field_State[] = L"State";
    inline static constexpr wchar_t field_Unit[] = L"Unit";
};

struct type_OL_WorldDebugCaptureSource
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugCaptureSource";
    inline static constexpr wchar_t field_Context[] = L"Context";
    inline static constexpr wchar_t field_Path[] = L"Path";
    inline static constexpr wchar_t field_Type[] = L"Type";
};

struct type_OL_WorldDebugContextMenu
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugContextMenu";
    inline static constexpr wchar_t field_Window[] = L"Window";
};

struct type_OL_WorldDebugEmmsExtension
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugEmmsExtension";
};

struct type_OL_WorldDebugEmmsView
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugEmmsView";
};

struct type_OL_WorldDebugEmmsWidget
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugEmmsWidget";
};

struct type_OL_WorldDebugEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugEntry";
    inline static constexpr wchar_t field_Arguments[] = L"Arguments";
    inline static constexpr wchar_t field_Command[] = L"Command";
    inline static constexpr wchar_t field_ContentSummary[] = L"ContentSummary";
    inline static constexpr wchar_t field_ContextName[] = L"ContextName";
    inline static constexpr wchar_t field_Extent[] = L"Extent";
    inline static constexpr wchar_t field_Facts[] = L"Facts";
    inline static constexpr wchar_t field_FeaturePath[] = L"FeaturePath";
    inline static constexpr wchar_t field_Grid[] = L"Grid";
    inline static constexpr wchar_t field_Indicators[] = L"Indicators";
    inline static constexpr wchar_t field_Key[] = L"Key";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_Layer[] = L"Layer";
    inline static constexpr wchar_t field_Location[] = L"Location";
    inline static constexpr wchar_t field_Mesh[] = L"Mesh";
    inline static constexpr wchar_t field_OuterRadius[] = L"OuterRadius";
    inline static constexpr wchar_t field_PCG[] = L"PCG";
    inline static constexpr wchar_t field_Parent[] = L"Parent";
    inline static constexpr wchar_t field_Population[] = L"Population";
    inline static constexpr wchar_t field_Position[] = L"Position";
    inline static constexpr wchar_t field_Radius[] = L"Radius";
    inline static constexpr wchar_t field_ReceiptKey[] = L"ReceiptKey";
    inline static constexpr wchar_t field_Replication[] = L"Replication";
    inline static constexpr wchar_t field_Requesters[] = L"Requesters";
    inline static constexpr wchar_t field_Spatial[] = L"Spatial";
    inline static constexpr wchar_t field_State[] = L"State";
    inline static constexpr wchar_t field_Yaw[] = L"Yaw";
    inline static constexpr wchar_t field_bActive[] = L"bActive";
    inline static constexpr wchar_t field_bCampDetail[] = L"bCampDetail";
    inline static constexpr wchar_t field_bCell[] = L"bCell";
    inline static constexpr wchar_t field_bDemanded[] = L"bDemanded";
    inline static constexpr wchar_t field_bDetailsAvailable[] = L"bDetailsAvailable";
    inline static constexpr wchar_t field_bHasPosition[] = L"bHasPosition";
    inline static constexpr wchar_t field_bStatsSummary[] = L"bStatsSummary";
    inline static constexpr wchar_t field_bTerrainSpline[] = L"bTerrainSpline";
};

struct type_OL_WorldDebugFact
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugFact";
    inline static constexpr wchar_t field_ID[] = L"ID";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_Severity[] = L"Severity";
    inline static constexpr wchar_t field_Value[] = L"Value";
    inline static constexpr wchar_t field_bRetainInSummary[] = L"bRetainInSummary";
    inline static constexpr wchar_t field_bShowInInspector[] = L"bShowInInspector";
};

struct type_OL_WorldDebugFrame
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugFrame";
    inline static constexpr wchar_t field_Availability[] = L"Availability";
    inline static constexpr wchar_t field_CapturedAt[] = L"CapturedAt";
    inline static constexpr wchar_t field_CoverageCenter[] = L"CoverageCenter";
    inline static constexpr wchar_t field_CoverageExtent[] = L"CoverageExtent";
    inline static constexpr wchar_t field_Entries[] = L"Entries";
    inline static constexpr wchar_t field_LayerOmissions[] = L"LayerOmissions";
    inline static constexpr wchar_t field_Observer[] = L"Observer";
    inline static constexpr wchar_t field_Omitted[] = L"Omitted";
    inline static constexpr wchar_t field_Query[] = L"Query";
    inline static constexpr wchar_t field_Stats[] = L"Stats";
    inline static constexpr wchar_t field_StatsCapturedAt[] = L"StatsCapturedAt";
    inline static constexpr wchar_t field_WorldSize[] = L"WorldSize";
};

struct type_OL_WorldDebugGlyph
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugGlyph";
    inline static constexpr wchar_t field_AuthoredIcon[] = L"AuthoredIcon";
};

struct type_OL_WorldDebugHealthIcon
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugHealthIcon";
};

struct type_OL_WorldDebugInputLayer
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugInputLayer";
    inline static constexpr wchar_t field_FocusTarget[] = L"FocusTarget";
};

struct type_OL_WorldDebugLocationData
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugLocationData";
    inline static constexpr wchar_t field_LocationContext[] = L"LocationContext";
    inline static constexpr wchar_t field_LocationDistance[] = L"LocationDistance";
    inline static constexpr wchar_t field_LocationNearestSource[] = L"LocationNearestSource";
    inline static constexpr wchar_t field_LocationRuleSummary[] = L"LocationRuleSummary";
    inline static constexpr wchar_t field_LocationRules[] = L"LocationRules";
    inline static constexpr wchar_t field_LocationRulesOmitted[] = L"LocationRulesOmitted";
    inline static constexpr wchar_t field_LocationSourcesInRange[] = L"LocationSourcesInRange";
    inline static constexpr wchar_t field_LocationType[] = L"LocationType";
    inline static constexpr wchar_t field_bHasDistance[] = L"bHasDistance";
    inline static constexpr wchar_t field_bHasNearestSource[] = L"bHasNearestSource";
    inline static constexpr wchar_t field_bLocationAlwaysLoaded[] = L"bLocationAlwaysLoaded";
    inline static constexpr wchar_t field_bLocationOwned[] = L"bLocationOwned";
    inline static constexpr wchar_t field_bSourcesObserved[] = L"bSourcesObserved";
};

struct type_OL_WorldDebugLocationObservation
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugLocationObservation";
};

struct type_OL_WorldDebugLocationRule
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugLocationRule";
    inline static constexpr wchar_t field_Extent[] = L"Extent";
    inline static constexpr wchar_t field_Kind[] = L"Kind";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_Position[] = L"Position";
    inline static constexpr wchar_t field_Radius[] = L"Radius";
};

struct type_OL_WorldDebugMap
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugMap";
    inline static constexpr wchar_t field_PlacementInset[] = L"PlacementInset";
    inline static constexpr wchar_t field_Window[] = L"Window";
};

struct type_OL_WorldDebugMenu
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugMenu";
    inline static constexpr wchar_t field_Window[] = L"Window";
};

struct type_OL_WorldDebugMenuAnchor
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugMenuAnchor";
};

struct type_OL_WorldDebugMeshData
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugMeshData";
    inline static constexpr wchar_t field_Asset[] = L"Asset";
    inline static constexpr wchar_t field_Component[] = L"Component";
    inline static constexpr wchar_t field_FailedReads[] = L"FailedReads";
    inline static constexpr wchar_t field_InView[] = L"InView";
    inline static constexpr wchar_t field_Inspected[] = L"Inspected";
    inline static constexpr wchar_t field_InstanceIndex[] = L"InstanceIndex";
    inline static constexpr wchar_t field_Prepared[] = L"Prepared";
    inline static constexpr wchar_t field_TotalInstances[] = L"TotalInstances";
    inline static constexpr wchar_t field_bExpanded[] = L"bExpanded";
};

struct type_OL_WorldDebugNetwork
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugNetwork";
    inline static constexpr wchar_t fn_WorldDebugConnect[] = L"/Script/OLWorldDebug.OL_WorldDebugNetwork:WorldDebugConnect";
};

struct type_OL_WorldDebugObserver
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugObserver";
};

struct type_OL_WorldDebugPCGActivity
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugPCGActivity";
};

struct type_OL_WorldDebugPCGData
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugPCGData";
    inline static constexpr wchar_t field_PCGBrushCenter[] = L"PCGBrushCenter";
    inline static constexpr wchar_t field_PCGBrushExtent[] = L"PCGBrushExtent";
    inline static constexpr wchar_t field_PCGCellCoordinates[] = L"PCGCellCoordinates";
    inline static constexpr wchar_t field_PCGCompletions[] = L"PCGCompletions";
    inline static constexpr wchar_t field_PCGContent[] = L"PCGContent";
    inline static constexpr wchar_t field_PCGContentOmitted[] = L"PCGContentOmitted";
    inline static constexpr wchar_t field_PCGContentUnresolved[] = L"PCGContentUnresolved";
    inline static constexpr wchar_t field_PCGEventAge[] = L"PCGEventAge";
    inline static constexpr wchar_t field_PCGGridSize[] = L"PCGGridSize";
    inline static constexpr wchar_t field_PCGIdentity[] = L"PCGIdentity";
    inline static constexpr wchar_t field_PCGLastEvent[] = L"PCGLastEvent";
    inline static constexpr wchar_t field_PCGOriginal[] = L"PCGOriginal";
    inline static constexpr wchar_t field_PCGOriginalLabel[] = L"PCGOriginalLabel";
    inline static constexpr wchar_t field_PCGOutputs[] = L"PCGOutputs";
    inline static constexpr wchar_t field_PCGPlacementIssue[] = L"PCGPlacementIssue";
    inline static constexpr wchar_t field_PCGPreviewGrids[] = L"PCGPreviewGrids";
    inline static constexpr wchar_t field_PCGPreviewOmitted[] = L"PCGPreviewOmitted";
    inline static constexpr wchar_t field_PCGProfile[] = L"PCGProfile";
    inline static constexpr wchar_t field_PCGResources[] = L"PCGResources";
    inline static constexpr wchar_t field_PCGScope[] = L"PCGScope";
    inline static constexpr wchar_t field_PCGTrigger[] = L"PCGTrigger";
    inline static constexpr wchar_t field_bHasEventAge[] = L"bHasEventAge";
    inline static constexpr wchar_t field_bPCGBrushBounds[] = L"bPCGBrushBounds";
    inline static constexpr wchar_t field_bPCGCell[] = L"bPCGCell";
    inline static constexpr wchar_t field_bPCGContentSampled[] = L"bPCGContentSampled";
    inline static constexpr wchar_t field_bPCGDomain[] = L"bPCGDomain";
    inline static constexpr wchar_t field_bPCGGenerated[] = L"bPCGGenerated";
    inline static constexpr wchar_t field_bPCGPartitionBoundsOnly[] = L"bPCGPartitionBoundsOnly";
    inline static constexpr wchar_t field_bResourcesAvailable[] = L"bResourcesAvailable";
};

struct type_OL_WorldDebugPCGGridPreview
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugPCGGridPreview";
    inline static constexpr wchar_t field_DomainProfile[] = L"DomainProfile";
    inline static constexpr wchar_t field_GridSize[] = L"GridSize";
    inline static constexpr wchar_t field_Max[] = L"Max";
    inline static constexpr wchar_t field_Min[] = L"Min";
    inline static constexpr wchar_t field_Original[] = L"Original";
    inline static constexpr wchar_t field_Profile[] = L"Profile";
};

struct type_OL_WorldDebugPCGOutput
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugPCGOutput";
    inline static constexpr wchar_t field_Key[] = L"Key";
    inline static constexpr wchar_t field_Kind[] = L"Kind";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_Position[] = L"Position";
    inline static constexpr wchar_t field_Resource[] = L"Resource";
};

struct type_OL_WorldDebugPacket
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugPacket";
    inline static constexpr wchar_t field_Bytes[] = L"Bytes";
    inline static constexpr wchar_t field_Offset[] = L"Offset";
    inline static constexpr wchar_t field_Request[] = L"Request";
    inline static constexpr wchar_t field_Total[] = L"Total";
    inline static constexpr wchar_t field_Transfer[] = L"Transfer";
    inline static constexpr wchar_t field_bAuthority[] = L"bAuthority";
};

struct type_OL_WorldDebugPlacementInset
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugPlacementInset";
};

struct type_OL_WorldDebugPopulationData
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugPopulationData";
    inline static constexpr wchar_t field_PopulationRequests[] = L"PopulationRequests";
    inline static constexpr wchar_t field_PopulationSampleAge[] = L"PopulationSampleAge";
    inline static constexpr wchar_t field_PopulationType[] = L"PopulationType";
    inline static constexpr wchar_t field_bHasSampleAge[] = L"bHasSampleAge";
    inline static constexpr wchar_t field_bPopulationCell[] = L"bPopulationCell";
    inline static constexpr wchar_t field_bPopulationSource[] = L"bPopulationSource";
};

struct type_OL_WorldDebugPopulationObservation
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugPopulationObservation";
};

struct type_OL_WorldDebugPreferences
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugPreferences";
    inline static constexpr wchar_t field_CaptureInterval[] = L"CaptureInterval";
    inline static constexpr wchar_t field_ConstructionDetailVersion[] = L"ConstructionDetailVersion";
    inline static constexpr wchar_t field_CustomLayers[] = L"CustomLayers";
    inline static constexpr wchar_t field_InspectorWidth[] = L"InspectorWidth";
    inline static constexpr wchar_t field_LegendWidth[] = L"LegendWidth";
    inline static constexpr wchar_t field_ObservationLimit[] = L"ObservationLimit";
    inline static constexpr wchar_t field_SearchWidth[] = L"SearchWidth";
    inline static constexpr wchar_t field_StatsWidth[] = L"StatsWidth";
    inline static constexpr wchar_t field_bInspector[] = L"bInspector";
    inline static constexpr wchar_t field_bLegend[] = L"bLegend";
    inline static constexpr wchar_t field_bMaximized[] = L"bMaximized";
    inline static constexpr wchar_t field_bPlacementRulesExpanded[] = L"bPlacementRulesExpanded";
    inline static constexpr wchar_t field_bSearch[] = L"bSearch";
    inline static constexpr wchar_t field_bServerObservations[] = L"bServerObservations";
    inline static constexpr wchar_t field_bSkipTeleportLoading[] = L"bSkipTeleportLoading";
    inline static constexpr wchar_t field_bStats[] = L"bStats";
    inline static constexpr wchar_t field_bWarnBeforeGeneration[] = L"bWarnBeforeGeneration";
    inline static constexpr wchar_t field_bWarnBeforeReplacingPCGOutput[] = L"bWarnBeforeReplacingPCGOutput";
};

struct type_OL_WorldDebugProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugProvider";
};

struct type_OL_WorldDebugQuery
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugQuery";
    inline static constexpr wchar_t field_ClientId[] = L"ClientId";
    inline static constexpr wchar_t field_Grid[] = L"Grid";
    inline static constexpr wchar_t field_LayerMask[] = L"LayerMask";
    inline static constexpr wchar_t field_MeshCenter[] = L"MeshCenter";
    inline static constexpr wchar_t field_MeshExtent[] = L"MeshExtent";
    inline static constexpr wchar_t field_MeshGroup[] = L"MeshGroup";
    inline static constexpr wchar_t field_MeshReadLimit[] = L"MeshReadLimit";
    inline static constexpr wchar_t field_ObservationLimit[] = L"ObservationLimit";
    inline static constexpr wchar_t field_SearchText[] = L"SearchText";
    inline static constexpr wchar_t field_SelectedKey[] = L"SelectedKey";
    inline static constexpr wchar_t field_SelectedKeys[] = L"SelectedKeys";
    inline static constexpr wchar_t field_SelectedLocation[] = L"SelectedLocation";
    inline static constexpr wchar_t field_bHasClient[] = L"bHasClient";
    inline static constexpr wchar_t field_bMeshOverview[] = L"bMeshOverview";
    inline static constexpr wchar_t field_bStats[] = L"bStats";
};

struct type_OL_WorldDebugQuickSelect
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugQuickSelect";
    inline static constexpr wchar_t fn_SelectOption[] = L"/Script/OLWorldDebug.OL_WorldDebugQuickSelect:SelectOption";
    inline static constexpr wchar_t field_Glyphs[] = L"Glyphs";
    inline static constexpr wchar_t field_Session[] = L"Session";
};

struct type_OL_WorldDebugReplicationData
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugReplicationData";
    inline static constexpr wchar_t field_NetActorClass[] = L"NetActorClass";
    inline static constexpr wchar_t field_NetClient[] = L"NetClient";
    inline static constexpr wchar_t field_NetConnectionState[] = L"NetConnectionState";
    inline static constexpr wchar_t field_NetCullDistance[] = L"NetCullDistance";
    inline static constexpr wchar_t field_NetKind[] = L"NetKind";
    inline static constexpr wchar_t field_NetRelevancyPolicy[] = L"NetRelevancyPolicy";
    inline static constexpr wchar_t field_bNetActor[] = L"bNetActor";
    inline static constexpr wchar_t field_bNetClientObserved[] = L"bNetClientObserved";
    inline static constexpr wchar_t field_bNetDistanceRelevancy[] = L"bNetDistanceRelevancy";
};

struct type_OL_WorldDebugResizeHandle
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugResizeHandle";
};

struct type_OL_WorldDebugResourceProvider
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugResourceProvider";
};

struct type_OL_WorldDebugSearch
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugSearch";
    inline static constexpr wchar_t field_Items[] = L"Items";
    inline static constexpr wchar_t field_List[] = L"List";
};

struct type_OL_WorldDebugSearchEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugSearchEntry";
};

struct type_OL_WorldDebugSearchItem
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugSearchItem";
};

struct type_OL_WorldDebugService
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugService";
};

struct type_OL_WorldDebugSession
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugSession";
    inline static constexpr wchar_t field_BackgroundMapMaterial[] = L"BackgroundMapMaterial";
    inline static constexpr wchar_t field_LocationIcons[] = L"LocationIcons";
};

struct type_OL_WorldDebugSpatialData
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugSpatialData";
    inline static constexpr wchar_t field_NativeDemandAge[] = L"NativeDemandAge";
    inline static constexpr wchar_t field_NativeLoaded[] = L"NativeLoaded";
    inline static constexpr wchar_t field_NativeSources[] = L"NativeSources";
    inline static constexpr wchar_t field_NativeTargets[] = L"NativeTargets";
    inline static constexpr wchar_t field_bDemandObserved[] = L"bDemandObserved";
    inline static constexpr wchar_t field_bNativeSource[] = L"bNativeSource";
    inline static constexpr wchar_t field_bNativeTarget[] = L"bNativeTarget";
    inline static constexpr wchar_t field_bTargetsObserved[] = L"bTargetsObserved";
};

struct type_OL_WorldDebugSpatialObservation
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugSpatialObservation";
};

struct type_OL_WorldDebugStatColumn
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStatColumn";
    inline static constexpr wchar_t field_Decimals[] = L"Decimals";
    inline static constexpr wchar_t field_EquivalentSummary[] = L"EquivalentSummary";
    inline static constexpr wchar_t field_HelpText[] = L"HelpText";
    inline static constexpr wchar_t field_ID[] = L"ID";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_bInitiallyAvailable[] = L"bInitiallyAvailable";
    inline static constexpr wchar_t field_bSummary[] = L"bSummary";
};

struct type_OL_WorldDebugStatEntry
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStatEntry";
};

struct type_OL_WorldDebugStatFinding
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStatFinding";
    inline static constexpr wchar_t field_Columns[] = L"Columns";
    inline static constexpr wchar_t field_Denominator[] = L"Denominator";
    inline static constexpr wchar_t field_Message[] = L"Message";
    inline static constexpr wchar_t field_Numerator[] = L"Numerator";
    inline static constexpr wchar_t field_RuleId[] = L"RuleId";
    inline static constexpr wchar_t field_Severity[] = L"Severity";
    inline static constexpr wchar_t field_bHasRatio[] = L"bHasRatio";
};

struct type_OL_WorldDebugStatGroup
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStatGroup";
    inline static constexpr wchar_t field_CaptureIssues[] = L"CaptureIssues";
    inline static constexpr wchar_t field_Columns[] = L"Columns";
    inline static constexpr wchar_t field_ID[] = L"ID";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_Layer[] = L"Layer";
    inline static constexpr wchar_t field_Rows[] = L"Rows";
    inline static constexpr wchar_t field_Scope[] = L"Scope";
    inline static constexpr wchar_t field_bComplete[] = L"bComplete";
    inline static constexpr wchar_t field_bFollowSelection[] = L"bFollowSelection";
};

struct type_OL_WorldDebugStatItem
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStatItem";
};

struct type_OL_WorldDebugStatRow
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStatRow";
    inline static constexpr wchar_t field_Findings[] = L"Findings";
    inline static constexpr wchar_t field_Key[] = L"Key";
    inline static constexpr wchar_t field_Label[] = L"Label";
    inline static constexpr wchar_t field_Note[] = L"Note";
    inline static constexpr wchar_t field_ObjectPath[] = L"ObjectPath";
    inline static constexpr wchar_t field_Position[] = L"Position";
    inline static constexpr wchar_t field_SelectionKey[] = L"SelectionKey";
    inline static constexpr wchar_t field_Severity[] = L"Severity";
    inline static constexpr wchar_t field_Values[] = L"Values";
    inline static constexpr wchar_t field_bHasPosition[] = L"bHasPosition";
};

struct type_OL_WorldDebugStatValue
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStatValue";
    inline static constexpr wchar_t field_Count[] = L"Count";
    inline static constexpr wchar_t field_Kind[] = L"Kind";
    inline static constexpr wchar_t field_Measurement[] = L"Measurement";
};

struct type_OL_WorldDebugStatsCapture
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStatsCapture";
};

struct type_OL_WorldDebugStatsPanel
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStatsPanel";
    inline static constexpr wchar_t fn_MakeMenu[] = L"/Script/OLWorldDebug.OL_WorldDebugStatsPanel:MakeMenu";
    inline static constexpr wchar_t field_State[] = L"State";
    inline static constexpr wchar_t field_Table[] = L"Table";
};

struct type_OL_WorldDebugStatsState
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStatsState";
    inline static constexpr wchar_t field_Items[] = L"Items";
};

struct type_OL_WorldDebugStatsTotals
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStatsTotals";
};

struct type_OL_WorldDebugStreamingActorObservation
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugStreamingActorObservation";
};

struct type_OL_WorldDebugSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugSubsystem";
    inline static constexpr wchar_t field_InputLayer[] = L"InputLayer";
    inline static constexpr wchar_t field_Window[] = L"Window";
};

struct type_OL_WorldDebugTransport
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport";
    inline static constexpr wchar_t fn_ClientAck[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ClientAck";
    inline static constexpr wchar_t fn_ClientCapture[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ClientCapture";
    inline static constexpr wchar_t fn_ClientFeedback[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ClientFeedback";
    inline static constexpr wchar_t fn_ClientObserve[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ClientObserve";
    inline static constexpr wchar_t fn_ClientPacket[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ClientPacket";
    inline static constexpr wchar_t fn_ClientReportFailed[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ClientReportFailed";
    inline static constexpr wchar_t fn_ClientTravelFeedback[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ClientTravelFeedback";
    inline static constexpr wchar_t fn_ServerAck[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ServerAck";
    inline static constexpr wchar_t fn_ServerObserve[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ServerObserve";
    inline static constexpr wchar_t fn_ServerPacket[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ServerPacket";
    inline static constexpr wchar_t fn_ServerReportFailed[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ServerReportFailed";
    inline static constexpr wchar_t fn_ServerRequest[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ServerRequest";
    inline static constexpr wchar_t fn_ServerTeleport[] = L"/Script/OLWorldDebug.OL_WorldDebugTransport:ServerTeleport";
};

struct type_OL_WorldDebugViewSelector
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugViewSelector";
    inline static constexpr wchar_t fn_CreateMenu[] = L"/Script/OLWorldDebug.OL_WorldDebugViewSelector:CreateMenu";
};

struct type_OL_WorldDebugViewState
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugViewState";
    inline static constexpr wchar_t field_AreaOpacity[] = L"AreaOpacity";
    inline static constexpr wchar_t field_BiomeDarkening[] = L"BiomeDarkening";
    inline static constexpr wchar_t field_BorderWidth[] = L"BorderWidth";
    inline static constexpr wchar_t field_CampDetailMaxMetersPerPixel[] = L"CampDetailMaxMetersPerPixel";
    inline static constexpr wchar_t field_CavePathOpacity[] = L"CavePathOpacity";
    inline static constexpr wchar_t field_CellMinPixels[] = L"CellMinPixels";
    inline static constexpr wchar_t field_ConstructionDotMetersPerPixel[] = L"ConstructionDotMetersPerPixel";
    inline static constexpr wchar_t field_DemandOpacity[] = L"DemandOpacity";
    inline static constexpr wchar_t field_EmptyCellOpacity[] = L"EmptyCellOpacity";
    inline static constexpr wchar_t field_Grid[] = L"Grid";
    inline static constexpr wchar_t field_GridDarkening[] = L"GridDarkening";
    inline static constexpr wchar_t field_IndicatorMinCellPixels[] = L"IndicatorMinCellPixels";
    inline static constexpr wchar_t field_IndicatorOpacity[] = L"IndicatorOpacity";
    inline static constexpr wchar_t field_MapBackgroundBrightness[] = L"MapBackgroundBrightness";
    inline static constexpr wchar_t field_MapBackgroundOpacity[] = L"MapBackgroundOpacity";
    inline static constexpr wchar_t field_MarkerSize[] = L"MarkerSize";
    inline static constexpr wchar_t field_PCGCompletionSeconds[] = L"PCGCompletionSeconds";
    inline static constexpr wchar_t field_PCGCornerMinPixels[] = L"PCGCornerMinPixels";
    inline static constexpr wchar_t field_PCGDomainOpacity[] = L"PCGDomainOpacity";
    inline static constexpr wchar_t field_PCGGeneratedSaturation[] = L"PCGGeneratedSaturation";
    inline static constexpr wchar_t field_PCGIdleOpacity[] = L"PCGIdleOpacity";
    inline static constexpr wchar_t field_PCGIdleSaturation[] = L"PCGIdleSaturation";
    inline static constexpr wchar_t field_PCGLocalFillOpacity[] = L"PCGLocalFillOpacity";
    inline static constexpr wchar_t field_PCGOverlapOpacity[] = L"PCGOverlapOpacity";
    inline static constexpr wchar_t field_PCGProfile[] = L"PCGProfile";
    inline static constexpr wchar_t field_PCGRangeOpacity[] = L"PCGRangeOpacity";
    inline static constexpr wchar_t field_PCGRangeWidth[] = L"PCGRangeWidth";
    inline static constexpr wchar_t field_PCGUnfocusedOpacity[] = L"PCGUnfocusedOpacity";
    inline static constexpr wchar_t field_PopulationRangeOpacity[] = L"PopulationRangeOpacity";
    inline static constexpr wchar_t field_PopulationRangeWidth[] = L"PopulationRangeWidth";
    inline static constexpr wchar_t field_SimplifyAboveMetersPerPixel[] = L"SimplifyAboveMetersPerPixel";
    inline static constexpr wchar_t field_StreamPathOpacity[] = L"StreamPathOpacity";
    inline static constexpr wchar_t field_TerrainLineWidth[] = L"TerrainLineWidth";
    inline static constexpr wchar_t field_UnloadedCellOpacity[] = L"UnloadedCellOpacity";
    inline static constexpr wchar_t field_View[] = L"View";
    inline static constexpr wchar_t field_WildlifePathOpacity[] = L"WildlifePathOpacity";
    inline static constexpr wchar_t field_bCamera[] = L"bCamera";
    inline static constexpr wchar_t field_bCampMarkersAtAllZooms[] = L"bCampMarkersAtAllZooms";
    inline static constexpr wchar_t field_bCampRanges[] = L"bCampRanges";
    inline static constexpr wchar_t field_bDemand[] = L"bDemand";
    inline static constexpr wchar_t field_bLabels[] = L"bLabels";
    inline static constexpr wchar_t field_bMapBackground[] = L"bMapBackground";
    inline static constexpr wchar_t field_bMapBackgroundReveal[] = L"bMapBackgroundReveal";
    inline static constexpr wchar_t field_bMeshInstances[] = L"bMeshInstances";
    inline static constexpr wchar_t field_bPCGActivity[] = L"bPCGActivity";
    inline static constexpr wchar_t field_bPCGCleanupRanges[] = L"bPCGCleanupRanges";
    inline static constexpr wchar_t field_bPCGFocusCells[] = L"bPCGFocusCells";
    inline static constexpr wchar_t field_bPCGOverlapPreview[] = L"bPCGOverlapPreview";
    inline static constexpr wchar_t field_bPCGRanges[] = L"bPCGRanges";
    inline static constexpr wchar_t field_bPopulationCells[] = L"bPopulationCells";
    inline static constexpr wchar_t field_bPopulationRanges[] = L"bPopulationRanges";
    inline static constexpr wchar_t field_bPopulationRetention[] = L"bPopulationRetention";
    inline static constexpr wchar_t field_bRanges[] = L"bRanges";
    inline static constexpr wchar_t field_bRelationships[] = L"bRelationships";
    inline static constexpr wchar_t field_bReplicationRanges[] = L"bReplicationRanges";
    inline static constexpr wchar_t field_bShowEmptyCells[] = L"bShowEmptyCells";
    inline static constexpr wchar_t field_bTerrainDirections[] = L"bTerrainDirections";
    inline static constexpr wchar_t field_bTerrainSamples[] = L"bTerrainSamples";
    inline static constexpr wchar_t field_bWorldBounds[] = L"bWorldBounds";
};

struct type_OL_WorldDebugWindow
{
    inline static constexpr wchar_t path[] = L"/Script/OLWorldDebug.OL_WorldDebugWindow";
    inline static constexpr wchar_t fn_CreateCanvasMenu[] = L"/Script/OLWorldDebug.OL_WorldDebugWindow:CreateCanvasMenu";
    inline static constexpr wchar_t fn_CreateLayersMenu[] = L"/Script/OLWorldDebug.OL_WorldDebugWindow:CreateLayersMenu";
    inline static constexpr wchar_t fn_CreateQuickSelectMenu[] = L"/Script/OLWorldDebug.OL_WorldDebugWindow:CreateQuickSelectMenu";
    inline static constexpr wchar_t field_ContextMenu[] = L"ContextMenu";
    inline static constexpr wchar_t field_Session[] = L"Session";
};

}
