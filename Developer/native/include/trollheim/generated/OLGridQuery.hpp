#pragma once

// Captured from Trollheim Steam build 27200368.
namespace trollheim::OLGridQuery
{
struct type_IntArray
{
    inline static constexpr wchar_t path[] = L"/Script/OLGridQuery.IntArray";
    inline static constexpr wchar_t field_Array[] = L"Array";
};

struct type_OL_GridInstanceComponent
{
    inline static constexpr wchar_t path[] = L"/Script/OLGridQuery.OL_GridInstanceComponent";
    inline static constexpr wchar_t fn_GetBoundingBox[] = L"/Script/OLGridQuery.OL_GridInstanceComponent:GetBoundingBox";
    inline static constexpr wchar_t fn_GetInstanceTransform[] = L"/Script/OLGridQuery.OL_GridInstanceComponent:GetInstanceTransform";
    inline static constexpr wchar_t fn_MoveInstance[] = L"/Script/OLGridQuery.OL_GridInstanceComponent:MoveInstance";
    inline static constexpr wchar_t fn_RegisterInstance[] = L"/Script/OLGridQuery.OL_GridInstanceComponent:RegisterInstance";
    inline static constexpr wchar_t fn_SetOverrideComponentAndReregister[] = L"/Script/OLGridQuery.OL_GridInstanceComponent:SetOverrideComponentAndReregister";
    inline static constexpr wchar_t fn_UnregisterInstance[] = L"/Script/OLGridQuery.OL_GridInstanceComponent:UnregisterInstance";
    inline static constexpr wchar_t field_AutoMove[] = L"AutoMove";
    inline static constexpr wchar_t field_AutoRegisterInstance[] = L"AutoRegisterInstance";
    inline static constexpr wchar_t field_GridQueryManager[] = L"GridQueryManager";
    inline static constexpr wchar_t field_GridQuerySubsystem[] = L"GridQuerySubsystem";
    inline static constexpr wchar_t field_GridTag[] = L"GridTag";
    inline static constexpr wchar_t field_MoveUpdateThreshold[] = L"MoveUpdateThreshold";
    inline static constexpr wchar_t field_OverrideComponent[] = L"OverrideComponent";
    inline static constexpr wchar_t field_OverrideSocketName[] = L"OverrideSocketName";
    inline static constexpr wchar_t field_PredefinedExtents[] = L"PredefinedExtents";
};

struct type_OL_GridQueryDebugFunctionLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLGridQuery.OL_GridQueryDebugFunctionLibrary";
};

struct type_OL_GridQueryFunctionLibrary
{
    inline static constexpr wchar_t path[] = L"/Script/OLGridQuery.OL_GridQueryFunctionLibrary";
    inline static constexpr wchar_t fn_ConvertToActorArray[] = L"/Script/OLGridQuery.OL_GridQueryFunctionLibrary:ConvertToActorArray";
};

struct type_OL_GridQueryItem
{
    inline static constexpr wchar_t path[] = L"/Script/OLGridQuery.OL_GridQueryItem";
    inline static constexpr wchar_t field_BoundingBox[] = L"BoundingBox";
    inline static constexpr wchar_t field_ClassType[] = L"ClassType";
    inline static constexpr wchar_t field_InstanceIndex[] = L"InstanceIndex";
    inline static constexpr wchar_t field_ManagerID[] = L"ManagerID";
};

struct type_OL_GridQueryManager
{
    inline static constexpr wchar_t path[] = L"/Script/OLGridQuery.OL_GridQueryManager";
    inline static constexpr wchar_t fn_AddInstance[] = L"/Script/OLGridQuery.OL_GridQueryManager:AddInstance";
    inline static constexpr wchar_t fn_GetManagerID[] = L"/Script/OLGridQuery.OL_GridQueryManager:GetManagerID";
    inline static constexpr wchar_t fn_GetOwner[] = L"/Script/OLGridQuery.OL_GridQueryManager:GetOwner";
    inline static constexpr wchar_t fn_IsOfType[] = L"/Script/OLGridQuery.OL_GridQueryManager:IsOfType";
    inline static constexpr wchar_t fn_Move[] = L"/Script/OLGridQuery.OL_GridQueryManager:Move";
    inline static constexpr wchar_t fn_RemoveInstance[] = L"/Script/OLGridQuery.OL_GridQueryManager:RemoveInstance";
    inline static constexpr wchar_t field_Owner[] = L"Owner";
};

struct type_OL_GridQuerySubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem";
    inline static constexpr wchar_t fn_AddNewManager[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:AddNewManager";
    inline static constexpr wchar_t fn_FilterByAABBDistance[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:FilterByAABBDistance";
    inline static constexpr wchar_t fn_FilterByAnisotropicAngle[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:FilterByAnisotropicAngle";
    inline static constexpr wchar_t fn_FilterByClassType[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:FilterByClassType";
    inline static constexpr wchar_t fn_FilterByDistance[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:FilterByDistance";
    inline static constexpr wchar_t fn_GetManager[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:GetManager";
    inline static constexpr wchar_t fn_QueryAll[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:QueryAll";
    inline static constexpr wchar_t fn_QueryAllGetActors[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:QueryAllGetActors";
    inline static constexpr wchar_t fn_QueryByClassGetActors[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:QueryByClassGetActors";
    inline static constexpr wchar_t fn_QueryByTag[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:QueryByTag";
    inline static constexpr wchar_t fn_QueryByTagGetActors[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:QueryByTagGetActors";
    inline static constexpr wchar_t fn_QueryByTagGetStaticMeshComponent[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:QueryByTagGetStaticMeshComponent";
    inline static constexpr wchar_t fn_QueryByTags[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:QueryByTags";
    inline static constexpr wchar_t fn_RemoveManager[] = L"/Script/OLGridQuery.OL_GridQuerySubsystem:RemoveManager";
    inline static constexpr wchar_t field_Managers[] = L"Managers";
};

}
