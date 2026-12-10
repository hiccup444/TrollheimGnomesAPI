local Settings = require("TrollheimAPI.settings")
local core = require("TrollheimAPI.core")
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
local closed = false
local function registerPage(id, generation)
    if closed then return nil, "Settings service has stopped" end
    local key = type(id) == "string" and id:lower()
    local previous = key and nativePages[key]
    if previous and previous.generation == generation then return true end
    local ok, stop = pcall(native.register, id, generation)
    if not ok then return nil, tostring(stop) end
    nativePages[key] = {generation=generation, stop=stop}
    return true
end
TrollheimRegisterSettingsV1 = registerPage
local pending = TrollheimNativePages
TrollheimNativePages = nil
for id, generation in pairs(pending or {}) do
    local ok, reason = registerPage(id, generation)
    if not ok then print("[TrollheimModSettings] " .. id .. ": " .. reason .. "\n") end
end
local screens, owners = {}, {}
local tabId = FName("Mods")
local screenClass = "/Script/Angelscript.GameSettingScreen_AS"
local hookPath = "/Script/UMG.Slider:SetValue"
local function valid(object) return object and object:IsValid() end

local function resolve(ref)
    return ref and core.live(ref:Get())
end

local function detach(state, screen)
    local menu = state.menu
    if not menu then return end
    state.menu = nil
    menu:forgetControls()
    if menu.dirty then menu:flush(false) end
    if screen then menu:remove() end
end

local function update(state, screen)
    if not screen:IsActivated() then
        if state.menu and (state.menu.dirty or state.menu.active) then
            if state.menu.dirty then state.menu:flush(false) end
            if resolve(state.menu.tabsRef) and resolve(state.menu.pageRef) then state.menu:setActive(false) end
        end
        state.failed = false
        return false
    end
    local tabs = screen.TopSettingsTabs
    if state.menu and (not core.weakMatches(state.menu.tabsRef, tabs) or not resolve(state.menu.pageRef) or
        not state.menu:attached(tabs)) then detach(state, screen) end
    if not valid(tabs) or tabs:GetTabCount() == 0 or not valid(screen:GetOwningPlayer()) then return true end
    if state.menu and state.menu.dirty then state.menu:flush() end
    local revision = Settings.catalogRevision()
    if state.catalogRevision ~= revision then
        state.catalogRevision, state.hasPages = revision, #Settings.list() > 0
    end
    if not state.hasPages then detach(state, screen); return true end
    if not state.menu and not state.failed then
        local menu = Menu.new(screen, tabs, tabId, Settings, owners)
        menu.screenRef, menu.tabsRef = state.ref, assert(core.weakObject(tabs), "could not track settings tabs")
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
    local widget = context:get()
    if not valid(widget) then return end
    local binding = owners[widget:GetAddress()]
    if binding and not binding.entry.programmatic and core.weakMatches(binding.widget, widget) then
        local entry = binding.entry
        local menu = entry.menu
        local screen = resolve(menu.screenRef)
        if not screen or not screen:IsActivated() or not core.weakMatches(menu.tabsRef, screen.TopSettingsTabs)
            or not resolve(menu.pageRef) or menu.catalogRevision ~= Settings.catalogRevision() then return end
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
local activeDelay, idleDelay = 32, 250
local timer, unload, scans = nil, false, 0
local schedule

local function discover()
    local retry = false
    for _, screen in ipairs(FindAllOf("GameSettingScreen_AS") or {}) do
        if valid(screen) then
            local address = screen:GetAddress()
            local old = screens[address]
            if not old or not core.weakMatches(old.ref, screen) then
                if old then detach(old); screens[address] = nil end
                local ref = core.weakObject(screen)
                if ref then screens[address] = {ref=ref} else retry = true end
            end
        end
    end
    return retry
end

local function tick()
    if scans > 0 then
        local remaining = scans - 1
        scans = 0
        if discover() then scans = math.max(scans, remaining) end
    end
    local anyActive = false
    for address, state in pairs(screens) do
        local screen = resolve(state.ref)
        if screen then
            local ok, active = pcall(update, state, screen)
            if ok then anyActive = active or anyActive
            else
                if state.error ~= tostring(active) then print("[TrollheimModSettings] " .. tostring(active) .. "\n") end
                state.error, state.failed = tostring(active), true
                pcall(detach, state, screen)
            end
        else
            detach(state)
            screens[address] = nil
        end
    end
    schedule(anyActive and activeDelay or (next(screens) or scans > 0) and idleDelay or nil)
end

schedule = function(delay)
    if timer and timer.delay == delay then return end
    if timer then CancelDelayedAction(timer.handle); timer = nil end
    if not delay or unload then return end
    local current = {delay=delay}
    timer = current
    current.handle = LoopInGameThreadWithDelay(delay, function()
        if timer == current then tick() end
    end)
end

-- Discover completed widgets on the game thread. A hidden, pooled settings
-- screen can reactivate without another object creation notification.
local function requestScan()
    if unload then return end
    scans = 2
    schedule(activeDelay)
end
NotifyOnNewObject(screenClass, requestScan)
requestScan()

ModRef.OnUnload = function()
    closed = true
    unload = true
    schedule(nil)
    for _, state in pairs(screens) do
        pcall(detach, state, resolve(state.ref))
    end
    for _, entry in pairs(nativePages) do
        local ok, message = pcall(entry.stop)
        if not ok then print("[TrollheimModSettings] " .. tostring(message) .. "\n") end
    end
    if TrollheimRegisterSettingsV1 == registerPage then
        TrollheimRegisterSettingsV1, TrollheimNativeSettingsV1 = nil, nil
    end
    UnregisterHook(clickPath, clickPre, clickPost)
    UnregisterHook(hookPath, pre, post)
end
