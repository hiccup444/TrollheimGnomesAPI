local api = require("TrollheimAPI.gameplay")
local core = require("TrollheimAPI.core")
local hud = {}
local toastAsset = "/Game/Blueprints/Widgets/Toaster/WBP_GenericEventWidget.WBP_GenericEventWidget"

local function validText(text)
    return type(text) == "string" and text:find("%S") and not text:find("%z") and utf8.len(text)
end

local function publish(title, message)
    if not IsInGameThread() then return nil, "HUD notifications require the game thread" end
    if type(title) ~= "string" or type(message) ~= "string" then return nil, "Expected a title and a message" end
    if #title + #message > 4096 then return nil, "HUD notification exceeds 4096 UTF-8 bytes" end
    if not validText(title) or not validText(message) then return nil, "Expected nonempty UTF-8 notification text" end

    local s = api.session()
    if s.phase ~= "ready" then return nil, "Local gameplay HUD is unavailable" end
    local library = core.definition("/Script/VallhundGame.Default__VallhundUIFunctionLibrary")
    local layout = library and core.live(library:GetPrimaryGameLayoutForPlayerController(s.controller))
    local stack = layout and core.live(layout.GameLayer_Stack)
    local panel = stack and core.live(stack:GetActiveWidget())
    if not api.isA(panel, "/Script/Angelscript.LocalPlayerHUDWidget") or
        not core.sameObject(panel:GetOwningPlayer(), s.controller) then return nil, "Local gameplay HUD is unavailable" end
    local queue = core.live(panel.AllToasters)
    if not queue or not core.live(queue.EntryList) then return nil, "HUD notification queue is unavailable" end

    local factory = core.definition("/Script/UMG.Default__WidgetBlueprintLibrary")
    local class = api.assets.blueprintClass(toastAsset)
    if not factory or not class then return nil, "Generic HUD notification widget is unavailable" end
    local widget = core.live(factory:Create(s.controller, class, s.controller))
    if not widget or not core.live(widget.EventTitle) or not core.live(widget.EventMessage) then
        return nil, "Generic HUD notification text is unavailable"
    end
    widget.EventTitle:SetText(FText(title))
    widget.EventMessage:SetText(FText(message))
    queue:OnPublishToasterEventWidget(widget)
    return true
end

---@param title string
---@param message string
---@return boolean? accepted
---@return string? error
function hud.notify(title, message)
    local ok, accepted, reason = pcall(publish, title, message)
    if not ok then return nil, tostring(accepted) end
    return accepted, reason
end

return hud
