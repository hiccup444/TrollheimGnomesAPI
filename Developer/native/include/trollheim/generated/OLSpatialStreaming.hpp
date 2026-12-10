#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLSpatialStreaming
{
struct type_EOL_SpatialStreamingGridType
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.EOL_SpatialStreamingGridType";
    inline static constexpr auto value_SpatialGrid2D = 0;
    inline static constexpr auto value_Grid2D = 1;
    inline static constexpr auto value_SpatialGrid3D = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_EOL_StreamingType
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.EOL_StreamingType";
    inline static constexpr auto value_Streaming = 0;
    inline static constexpr auto value_Hidden = 1;
    inline static constexpr auto value_EOL_MAX = 2;
};

struct type_OL_CellInfo
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_CellInfo";
};

struct type_OL_CellKey
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_CellKey";
};

struct type_OL_ObjectGridSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_ObjectGridSettings";
    inline static constexpr wchar_t field_GridNames[] = L"GridNames";
    inline static constexpr wchar_t field_GridObject[] = L"GridObject";
};

struct type_OL_PartitionedGridSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_PartitionedGridSettings";
    inline static constexpr wchar_t field_CellSize[] = L"CellSize";
    inline static constexpr wchar_t field_DebuggingColor[] = L"DebuggingColor";
    inline static constexpr wchar_t field_GridMode[] = L"GridMode";
    inline static constexpr wchar_t field_GridName[] = L"GridName";
    inline static constexpr wchar_t field_MaxRange[] = L"MaxRange";
};

struct type_OL_SpatialLoadingSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_SpatialLoadingSubsystem";
    inline static constexpr wchar_t field_RegisteredElements[] = L"RegisteredElements";
    inline static constexpr wchar_t field_Settings[] = L"Settings";
    inline static constexpr wchar_t field_StreamingSources[] = L"StreamingSources";
};

struct type_OL_SpatialStreamingComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_SpatialStreamingComponent";
    inline static constexpr wchar_t fn_OnStreamedEvent[] = L"/Script/OLSpatialStreaming.OL_SpatialStreamingComponent:OnStreamedEvent";
    inline static constexpr wchar_t fn_OnUnloadedEvent[] = L"/Script/OLSpatialStreaming.OL_SpatialStreamingComponent:OnUnloadedEvent";
    inline static constexpr wchar_t field_GridName[] = L"GridName";
    inline static constexpr wchar_t field_OnStreamedDelegate[] = L"OnStreamedDelegate";
    inline static constexpr wchar_t field_OnUnloadedDelegate[] = L"OnUnloadedDelegate";
    inline static constexpr wchar_t field_StreamingType[] = L"StreamingType";
};

struct type_OL_SpatialStreamingSettings
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_SpatialStreamingSettings";
    inline static constexpr wchar_t field_GridSettings[] = L"GridSettings";
    inline static constexpr wchar_t field_LevelInstanceGrids[] = L"LevelInstanceGrids";
    inline static constexpr wchar_t field_ObjectGrids[] = L"ObjectGrids";
    inline static constexpr wchar_t field_StartStreamingOnBeginPlay[] = L"StartStreamingOnBeginPlay";
    inline static constexpr wchar_t field_UpdateDistance[] = L"UpdateDistance";
    inline static constexpr wchar_t field_UpdateRate[] = L"UpdateRate";
};

struct type_OL_SpatialStreamingSourceComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_SpatialStreamingSourceComponent";
};

struct type_OL_SpatialStreamingTestActor
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_SpatialStreamingTestActor";
    inline static constexpr wchar_t field_StreamingComponent[] = L"StreamingComponent";
    inline static constexpr wchar_t field_TestMesh[] = L"TestMesh";
};

struct type_OL_StreamingActorData
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_StreamingActorData";
};

struct type_OL_StreamingData
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_StreamingData";
};

struct type_OL_StreamingHandle
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_StreamingHandle";
};

struct type_OL_VisibilityActorData
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialStreaming.OL_VisibilityActorData";
};

}
