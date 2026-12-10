#pragma once

// Captured from Trollheim Steam build 27233514.
namespace trollheim::OLTasks
{
struct type_OL_RunGarbageCollection_Task
{
    inline static constexpr wchar_t path[] = L"/Script/OLTasks.OL_RunGarbageCollection_Task";
    inline static constexpr wchar_t field_PerformFullPurge[] = L"PerformFullPurge";
};

struct type_OL_RunTaskCollection_Task
{
    inline static constexpr wchar_t path[] = L"/Script/OLTasks.OL_RunTaskCollection_Task";
    inline static constexpr wchar_t field_TaskCollection[] = L"TaskCollection";
};

struct type_OL_Task
{
    inline static constexpr wchar_t path[] = L"/Script/OLTasks.OL_Task";
    inline static constexpr wchar_t field_IsInUse[] = L"IsInUse";
    inline static constexpr wchar_t field_OptionalTaskName[] = L"OptionalTaskName";
};

struct type_OL_TaskHandle
{
    inline static constexpr wchar_t path[] = L"/Script/OLTasks.OL_TaskHandle";
};

struct type_OL_TasksCollection
{
    inline static constexpr wchar_t path[] = L"/Script/OLTasks.OL_TasksCollection";
    inline static constexpr wchar_t field_Tasks[] = L"Tasks";
};

struct type_OL_TasksRecord
{
    inline static constexpr wchar_t path[] = L"/Script/OLTasks.OL_TasksRecord";
    inline static constexpr wchar_t field_Tasks[] = L"Tasks";
};

struct type_OL_TasksSubsystem
{
    inline static constexpr wchar_t path[] = L"/Script/OLTasks.OL_TasksSubsystem";
    inline static constexpr wchar_t fn_AreTasksCompleted[] = L"/Script/OLTasks.OL_TasksSubsystem:AreTasksCompleted";
    inline static constexpr wchar_t fn_GetOnAllTasksFinished[] = L"/Script/OLTasks.OL_TasksSubsystem:GetOnAllTasksFinished";
    inline static constexpr wchar_t fn_GetRemainingTaskCount[] = L"/Script/OLTasks.OL_TasksSubsystem:GetRemainingTaskCount";
    inline static constexpr wchar_t fn_GetRunningTaskNames[] = L"/Script/OLTasks.OL_TasksSubsystem:GetRunningTaskNames";
    inline static constexpr wchar_t field_RegisteredTasks[] = L"RegisteredTasks";
};

}
