#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLPCGPaint
{
struct type_EOL_PCGPaintPlacementMode
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.EOL_PCGPaintPlacementMode";
    inline static constexpr auto value_SavedPlacement = 0;
    inline static constexpr auto value_ReprojectOnSpawn = 1;
    inline static constexpr auto value_EOL_MAX = 2;
};

struct type_EOL_PCGPaintSurfaces
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.EOL_PCGPaintSurfaces";
    inline static constexpr auto value_VoxelOnly = 0;
    inline static constexpr auto value_StaticMeshesOnly = 1;
    inline static constexpr auto value_Both = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_OL_PCGPaintDab
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.OL_PCGPaintDab";
    inline static constexpr wchar_t field_Depth[] = L"Depth";
    inline static constexpr wchar_t field_Falloff[] = L"Falloff";
    inline static constexpr wchar_t field_Normal[] = L"Normal";
    inline static constexpr wchar_t field_Position[] = L"Position";
    inline static constexpr wchar_t field_Radius[] = L"Radius";
    inline static constexpr wchar_t field_bErase[] = L"bErase";
    inline static constexpr wchar_t field_bStaticMeshSurface[] = L"bStaticMeshSurface";
};

struct type_OL_PCGPaintField
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.OL_PCGPaintField";
    inline static constexpr wchar_t fn_GetPaintResources[] = L"/Script/OLPCGPaint.OL_PCGPaintField:GetPaintResources";
    inline static constexpr wchar_t fn_OnRuntimeGenerated[] = L"/Script/OLPCGPaint.OL_PCGPaintField:OnRuntimeGenerated";
    inline static constexpr wchar_t fn_ReprojectAtRuntime[] = L"/Script/OLPCGPaint.OL_PCGPaintField:ReprojectAtRuntime";
    inline static constexpr wchar_t field_BrushDepth[] = L"BrushDepth";
    inline static constexpr wchar_t field_BrushFalloff[] = L"BrushFalloff";
    inline static constexpr wchar_t field_BrushRadius[] = L"BrushRadius";
    inline static constexpr wchar_t field_FieldBounds[] = L"FieldBounds";
    inline static constexpr wchar_t field_GraphSpawnerTemplate[] = L"GraphSpawnerTemplate";
    inline static constexpr wchar_t field_KeepPercentage[] = L"KeepPercentage";
    inline static constexpr wchar_t field_MaxReprojectionDistance[] = L"MaxReprojectionDistance";
    inline static constexpr wchar_t field_OffsetMax[] = L"OffsetMax";
    inline static constexpr wchar_t field_OffsetMin[] = L"OffsetMin";
    inline static constexpr wchar_t field_PCGComponent[] = L"PCGComponent";
    inline static constexpr wchar_t field_PaintGraph[] = L"PaintGraph";
    inline static constexpr wchar_t field_PaintSurfaces[] = L"PaintSurfaces";
    inline static constexpr wchar_t field_PlacementMode[] = L"PlacementMode";
    inline static constexpr wchar_t field_RandomSeed[] = L"RandomSeed";
    inline static constexpr wchar_t field_RotationMax[] = L"RotationMax";
    inline static constexpr wchar_t field_RotationMin[] = L"RotationMin";
    inline static constexpr wchar_t field_RuntimeGraph[] = L"RuntimeGraph";
    inline static constexpr wchar_t field_RuntimeLayer[] = L"RuntimeLayer";
    inline static constexpr wchar_t field_RuntimeLayerStack[] = L"RuntimeLayerStack";
    inline static constexpr wchar_t field_RuntimeTimeoutSeconds[] = L"RuntimeTimeoutSeconds";
    inline static constexpr wchar_t field_SavedPlacements[] = L"SavedPlacements";
    inline static constexpr wchar_t field_ScaleMax[] = L"ScaleMax";
    inline static constexpr wchar_t field_ScaleMin[] = L"ScaleMin";
    inline static constexpr wchar_t field_SpawnerTemplate[] = L"SpawnerTemplate";
    inline static constexpr wchar_t field_Status[] = L"Status";
    inline static constexpr wchar_t field_VoxelWorld[] = L"VoxelWorld";
    inline static constexpr wchar_t field_bAlignToSurface[] = L"bAlignToSurface";
    inline static constexpr wchar_t field_bAutoReprojectOnBeginPlay[] = L"bAutoReprojectOnBeginPlay";
    inline static constexpr wchar_t field_bHasSavedPlacements[] = L"bHasSavedPlacements";
    inline static constexpr wchar_t field_bUniformScale[] = L"bUniformScale";
};

struct type_OL_PCGPaintMask
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.OL_PCGPaintMask";
    inline static constexpr wchar_t field_CellSize[] = L"CellSize";
    inline static constexpr wchar_t field_SampleCount[] = L"SampleCount";
    inline static constexpr wchar_t field_Tiles[] = L"Tiles";
};

struct type_OL_PCGPaintMaskSample
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.OL_PCGPaintMaskSample";
    inline static constexpr wchar_t field_Coverage[] = L"Coverage";
    inline static constexpr wchar_t field_Depth[] = L"Depth";
    inline static constexpr wchar_t field_Normal[] = L"Normal";
    inline static constexpr wchar_t field_Position[] = L"Position";
};

struct type_OL_PCGPaintMaskTile
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.OL_PCGPaintMaskTile";
    inline static constexpr wchar_t field_Samples[] = L"Samples";
};

struct type_OL_PCGPaintPlacement
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.OL_PCGPaintPlacement";
    inline static constexpr wchar_t field_LocalNormal[] = L"LocalNormal";
    inline static constexpr wchar_t field_LocalTransform[] = L"LocalTransform";
    inline static constexpr wchar_t field_Mesh[] = L"Mesh";
    inline static constexpr wchar_t field_Seed[] = L"Seed";
    inline static constexpr wchar_t field_bStaticMeshSurface[] = L"bStaticMeshSurface";
};

struct type_OL_PCGPaintProjectionFilter
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.OL_PCGPaintProjectionFilter";
};

struct type_OL_PCGPaintResource
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.OL_PCGPaintResource";
    inline static constexpr wchar_t field_Mesh[] = L"Mesh";
    inline static constexpr wchar_t field_Weight[] = L"Weight";
    inline static constexpr wchar_t field_bAlignToSurface[] = L"bAlignToSurface";
};

struct type_OL_PCGPaintResources
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.OL_PCGPaintResources";
    inline static constexpr wchar_t field_Entries[] = L"Entries";
    inline static constexpr wchar_t field_Spacing[] = L"Spacing";
    inline static constexpr wchar_t field_bUsePerResourceAlignment[] = L"bUsePerResourceAlignment";
};

struct type_OL_PCGPaintSampler
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.OL_PCGPaintSampler";
};

struct type_OL_PCGPaintSavedPoints
{
    inline static constexpr wchar_t path[] = L"/Script/OLPCGPaint.OL_PCGPaintSavedPoints";
};

}
