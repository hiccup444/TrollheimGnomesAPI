local Settings = require("TrollheimAPI.settings")
local source = debug.getinfo(1, "S").source:sub(2):gsub("\\", "/")
local folder = source:match("^(.*)/")
local Menu = dofile(folder .. "/menu.lua")
local input = {}
for _, name in ipairs({"Open", "Back", "Up", "Down", "Left", "Right", "Confirm"}) do
    local query, reason = package.loadlib(folder .. "/MenuInput.dll", name)
    if not query then
        print("[TrollheimModSettings] Controller input unavailable: " .. tostring(reason) .. "\n")
        input = nil
        break
    end
    input[name] = query
end
local nativePages = {}
local native = require("TrollheimAPI.native")
TrollheimNativeSettingsV1 = native.access
for id, generation in pairs(TrollheimNativePages or {}) do
    local ok, stop = pcall(native.register, id, generation)
    if ok then nativePages[#nativePages+1] = stop
    else print("[TrollheimModSettings] " .. id .. ": " .. tostring(stop) .. "\n") end
end
local screens, owners = {}, {}
local tabId = FName("Mods")
local screenClass = "/Script/Angelscript.GameSettingScreen_AS"
local hookPath = "/Script/UMG.Slider:SetValue"
local function valid(object) return object and object:IsValid() end

local function remember(screen)
    local address = screen:GetAddress()
    if not screens[address] or not valid(screens[address].screen) then
        screens[address] = {screen = screen}
    end
end

local function detach(state)
    if state.menu then
        state.menu:remove()
        state.menu = nil
    end
end

local function update(state)
    local screen = state.screen
    if state.menu and state.menu.dirty then state.menu:flush() end
    if not valid(screen) then detach(state); return false end
    if not screen:IsActivated() then
        if state.menu then state.menu:setActive(false) end
        state.failed = false
        return true
    end
    local tabs = screen.TopSettingsTabs
    if not valid(tabs) or tabs:GetTabCount() == 0 or not valid(screen:GetOwningPlayer()) then return true end
    if state.menu and not state.menu:attached(tabs) then detach(state) end
    local revision = Settings.catalogRevision()
    if state.catalogRevision ~= revision then
        state.catalogRevision, state.hasPages = revision, #Settings.list() > 0
    end
    if not state.hasPages then detach(state); return true end
    if not state.menu and not state.failed then
        local menu = Menu.new(screen, tabs, tabId, Settings, owners)
        state.menu = menu
        menu:attach()
    end
    if state.menu then
        local selected = tabs:GetSelectedTabId()
        local active = selected:GetComparisonIndex() == tabId:GetComparisonIndex()
        if not active then state.menu.previousTab = selected end
        local entered = active and not state.menu.active
        state.menu:setActive(active)
        local now = os.clock()
        if active and (entered or revision ~= state.menu.catalogRevision or now >= (state.nextRefresh or 0)) then
            state.menu:refresh()
            state.nextRefresh = now + 0.25
        end
        if input then state.menu:navigate(input, now) end
    end
    return true
end

local function control(context)
    if not next(owners) then return end
    local binding = owners[context:get():GetAddress()]
    if binding and not binding.entry.programmatic and binding.entry.menu.catalogRevision == Settings.catalogRevision() then
        local entry = binding.entry
        entry.menu:highlight(nil)
        entry.menu.selected = entry.index
        return binding
    end
end

local pre, post = RegisterHook(hookPath, function(context, value)
    local binding = control(context)
    if binding and not (input and (input.Left(true) or input.Right(true))) then
        binding.entry.menu:slide(binding.entry, value:get())
    end
end)
local clickPath = "/Script/CommonUI.CommonButtonBase:StopDoubleClickPropagation"
local clickPre, clickPost = RegisterHook(clickPath, function(context)
    local binding = control(context)
    if not binding or binding.action == nil then return end
    local menu = binding.entry.menu
    if input and (input.Confirm(true) or menu.held == "Confirm") then return end
    menu:adjust(binding.entry, binding.action)
end)
NotifyOnNewObject(screenClass, remember)
for _, screen in ipairs(FindAllOf("GameSettingScreen_AS") or {}) do remember(screen) end

local handle = LoopInGameThreadWithDelay(32, function()
    for address, state in pairs(screens) do
        local ok, keep = pcall(update, state)
        if not ok then
            if state.error ~= tostring(keep) then print("[TrollheimModSettings] " .. tostring(keep) .. "\n") end
            state.error, state.failed = tostring(keep), true
            pcall(detach, state)
        elseif not keep then screens[address] = nil end
    end
end)
ModRef.OnUnload = function()
    CancelDelayedAction(handle)
    for _, state in pairs(screens) do
        if state.menu then pcall(state.menu.flush, state.menu); pcall(detach, state) end
    end
    for _, stop in ipairs(nativePages) do
        local ok, message = pcall(stop)
        if not ok then print("[TrollheimModSettings] " .. tostring(message) .. "\n") end
    end
    TrollheimNativeSettingsV1 = nil
    UnregisterHook(clickPath, clickPre, clickPost)
    UnregisterHook(hookPath, pre, post)
end
