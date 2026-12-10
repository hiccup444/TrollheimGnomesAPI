#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLDataCoordinator
{
struct type_EOL_DataCoordinatorEventType
{
    inline static constexpr wchar_t path[] = L"/Script/OLDataCoordinator.EOL_DataCoordinatorEventType";
    inline static constexpr auto value_Added = 0;
    inline static constexpr auto value_Updated = 1;
    inline static constexpr auto value_Removed = 2;
    inline static constexpr auto value_EOL_MAX = 3;
};

struct type_OL_DataCoordinatorActor
{
    inline static constexpr wchar_t path[] = L"/Script/OLDataCoordinator.OL_DataCoordinatorActor";
    inline static constexpr wchar_t field_Data[] = L"Data";
    inline static constexpr wchar_t field_DataType[] = L"DataType";
    inline static constexpr wchar_t field_DataTypeStruct[] = L"DataTypeStruct";
};

struct type_OL_DataCoordinatorDataArray
{
    inline static constexpr wchar_t path[] = L"/Script/OLDataCoordinator.OL_DataCoordinatorDataArray";
    inline static constexpr wchar_t field_CoordinatorActor[] = L"CoordinatorActor";
    inline static constexpr wchar_t field_Items[] = L"Items";
};

struct type_OL_DataCoordinatorEntityData
{
    inline static constexpr wchar_t path[] = L"/Script/OLDataCoordinator.OL_DataCoordinatorEntityData";
    inline static constexpr wchar_t field_Data[] = L"Data";
    inline static constexpr wchar_t field_ID[] = L"ID";
};

struct type_OL_DataCoordinatorEntityEvents
{
    inline static constexpr wchar_t path[] = L"/Script/OLDataCoordinator.OL_DataCoordinatorEntityEvents";
    inline static constexpr wchar_t field_DynamicCallback[] = L"DynamicCallback";
    inline static constexpr wchar_t field_ID[] = L"ID";
};

struct type_OL_DataCoordinatorSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLDataCoordinator.OL_DataCoordinatorSubsystem";
    inline static constexpr wchar_t fn_GetEntityData[] = L"/Script/OLDataCoordinator.OL_DataCoordinatorSubsystem:GetEntityData";
    inline static constexpr wchar_t fn_RegisterEntityEvent[] = L"/Script/OLDataCoordinator.OL_DataCoordinatorSubsystem:RegisterEntityEvent";
    inline static constexpr wchar_t fn_RemoveEntity[] = L"/Script/OLDataCoordinator.OL_DataCoordinatorSubsystem:RemoveEntity";
    inline static constexpr wchar_t fn_SetEntityData[] = L"/Script/OLDataCoordinator.OL_DataCoordinatorSubsystem:SetEntityData";
    inline static constexpr wchar_t fn_UnregisterEntityEvent[] = L"/Script/OLDataCoordinator.OL_DataCoordinatorSubsystem:UnregisterEntityEvent";
    inline static constexpr wchar_t field_DataCoordinators[] = L"DataCoordinators";
};

}
