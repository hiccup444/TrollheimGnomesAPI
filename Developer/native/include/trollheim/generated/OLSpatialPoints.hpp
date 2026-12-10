#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLSpatialPoints
{
struct type_OL_SpatialPoint
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialPoints.OL_SpatialPoint";
};

struct type_OL_SpatialPointActor
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialPoints.OL_SpatialPointActor";
    inline static constexpr wchar_t field_BoxComponent[] = L"BoxComponent";
    inline static constexpr wchar_t field_PointTags[] = L"PointTags";
};

struct type_OL_SpatialPointHandle
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialPoints.OL_SpatialPointHandle";
};

struct type_OL_SpatialPointsWorldSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLSpatialPoints.OL_SpatialPointsWorldSubsystem";
    inline static constexpr wchar_t fn_AddSpatialPoint[] = L"/Script/OLSpatialPoints.OL_SpatialPointsWorldSubsystem:AddSpatialPoint";
    inline static constexpr wchar_t fn_QuerySpatialPointWithTags[] = L"/Script/OLSpatialPoints.OL_SpatialPointsWorldSubsystem:QuerySpatialPointWithTags";
    inline static constexpr wchar_t fn_QuerySpatialPoints[] = L"/Script/OLSpatialPoints.OL_SpatialPointsWorldSubsystem:QuerySpatialPoints";
    inline static constexpr wchar_t fn_RemoveSpatialPoint[] = L"/Script/OLSpatialPoints.OL_SpatialPointsWorldSubsystem:RemoveSpatialPoint";
};

}
