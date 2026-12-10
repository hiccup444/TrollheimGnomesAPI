---@meta
do
--- /Script/OLTasks.OL_RunGarbageCollection_Task
---@class TG.Script_OLTasks_OL_RunGarbageCollection_Task: TG.Script_OLTasks_OL_Task
---@field PerformFullPurge boolean
local declaration = {}
end

do
--- /Script/OLTasks.OL_RunTaskCollection_Task
---@class TG.Script_OLTasks_OL_RunTaskCollection_Task: TG.Script_OLTasks_OL_Task
---@field TaskCollection TG.Script_OLTasks_OL_TasksCollection
local declaration = {}
end

do
--- /Script/OLTasks.OL_Task
---@class TG.Script_OLTasks_OL_Task
---@field IsInUse boolean
---@field OptionalTaskName any
local declaration = {}
end

do
--- /Script/OLTasks.OL_TaskHandle
---@class TG.Script_OLTasks_OL_TaskHandle
local declaration = {}
end

do
--- /Script/OLTasks.OL_TasksCollection
---@class TG.Script_OLTasks_OL_TasksCollection
---@field Tasks any
local declaration = {}
end

do
--- /Script/OLTasks.OL_TasksRecord
---@class TG.Script_OLTasks_OL_TasksRecord
---@field Tasks any
local declaration = {}
end

do
--- /Script/OLTasks.OL_TasksSubsystem
---@class TG.Script_OLTasks_OL_TasksSubsystem
---@field RegisteredTasks any
---@field AreTasksCompleted fun(self: TG.Script_OLTasks_OL_TasksSubsystem, TaskHandle: TG.Script_OLTasks_OL_TaskHandle): boolean
---@field GetOnAllTasksFinished fun(self: TG.Script_OLTasks_OL_TasksSubsystem): any
---@field GetRemainingTaskCount fun(self: TG.Script_OLTasks_OL_TasksSubsystem, TaskHandle: TG.Script_OLTasks_OL_TaskHandle): integer
---@field GetRunningTaskNames fun(self: TG.Script_OLTasks_OL_TasksSubsystem, OutTaskNames: any)
local declaration = {}
end
