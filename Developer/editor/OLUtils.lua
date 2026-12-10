---@meta
do
--- /Script/OLUtils.EOL_CompilationState
---@class TG.Script_OLUtils_EOL_CompilationState
---@field Uncompiled integer
---@field Compiled integer
---@field Warning integer
---@field Error integer
---@field EOL_MAX integer
local declaration = {}
end

do
--- /Script/OLUtils.OL_ValidationContext
---@class TG.Script_OLUtils_OL_ValidationContext
---@field Errors any
---@field Warnings any
local declaration = {}
end

do
--- /Script/OLUtils.OL_ValidationFunctionLibrary
---@class TG.Script_OLUtils_OL_ValidationFunctionLibrary
---@field AddError fun(self: TG.Script_OLUtils_OL_ValidationFunctionLibrary, Context: TG.Script_OLUtils_OL_ValidationContext, ErrorMessage: string)
---@field AddWarning fun(self: TG.Script_OLUtils_OL_ValidationFunctionLibrary, Context: TG.Script_OLUtils_OL_ValidationContext, WarningMessage: string)
local declaration = {}
end
