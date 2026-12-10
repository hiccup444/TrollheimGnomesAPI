-- Minimal CommonUI adapter for exercising the shipped menu entry point in Lua 5.4.
local serial = 0
local slots, screenObjects = {}, {}
local keyDown
local function live(obj) return obj and obj:IsValid() and obj or nil end
package.loaded["TrollheimAPI.core"] = {
    live=live,
    weakObject=function(obj)
        local address = obj.address
        if slots[address] ~= obj or not live(obj) then return end
        return {Get=function() return slots[address] == obj and live(obj) or nil end}
    end,
    weakMatches=function(ref, obj) return obj ~= nil and ref and ref:Get() == obj end,
}
function pressController(key) keyDown = key end
package.loadlib = function(_, key) return function() return key == keyDown end end
local function object(kind)
    serial = serial + 1
    local obj = {kind=kind, address=serial, visibility=0, children={}}
    slots[serial] = obj
    function obj:IsValid() return not self.dead end
    function obj:GetAddress() return self.address end
    function obj:IsA(k) return self.kind == k.kind or k.kind == "PanelWidget" and self.kind == "Overlay" end
    function obj:GetVisibility() return self.visibility end
    function obj:SetVisibility(v) self.visibility = v end
    function obj:GetChildAt(i) return self.children[i+1] end
    function obj:GetChildrenCount() return #self.children end
    function obj:AddChild(item)
        self.children[#self.children+1] = item
        item.parent = self
        return {IsValid=function() return true end, SetHorizontalAlignment=function() end,
            SetVerticalAlignment=function() end}
    end
    function obj:RemoveFromParent()
        if not self.parent then return end
        for i, item in ipairs(self.parent.children) do
            if item == self then table.remove(self.parent.children, i); break end
        end
        self.parent = nil
    end
    function obj:ClearChildren() self.children = {} end
    function obj:SetTextTransformPolicy(v) assert(v==0) end
    function obj:SetText(s) self.text = s end
    obj.nav = {}
    function obj:SetNavigationRuleExplicit(direction, target) self.nav[direction] = target end
    function obj:SetUserFocus(pc) pc.focus = self end
    function obj:SetIsFocusable(v) self.focusable = v end
    return obj
end

function FName(s) return {ToString=function() return s end, GetComparisonIndex=function() return s:lower() end} end
function FText(s) return s end
local factory = object("Factory")
local function slider()
    local s = object("AnalogSlider")
    s.nav = {}
    function s:SetNavigationRuleExplicit(direction, target) self.nav[direction] = target end
    function s:SetUserFocus(pc) pc.focus = self end
    function s:SetValue(value)
        hook({get=function() return self end}, {get=function() return value end})
        self.position = value
    end
    function s:SetStepSize(value) self.step = value end
    function s:SetMinValue(v) assert(v == 0) end
    function s:SetMaxValue(v) assert(v == 1) end
    function s:SetLocked(v) self.locked = v end
    s.OnValueChanged = {
        Remove=function(_, row, name) assert(row.Slider_SettingValue == s and name == "HandleSliderValueChanged") end,
        Add=function(_, target, name) assert(target == s); s.change = function(v) target[name](target,v) end end
    }
    return s
end
local function button()
    local b = object("CommonButtonBase")
    function b:SetStyle(style) self.style = style end
    b.WidgetTree = {RootWidget = {OnClicked = {
        Remove = function(_, target, name) assert(target == b and name == "HandleButtonClicked") end,
        Add = function(_, target, name)
            assert(target == b and name == "StopDoubleClickPropagation")
            function b:click() clickHook({get=function() return self end}) end
        end
    }}}
    return b
end
function factory:Create(pc, class)
    local obj = object(class.kind)
    if class.kind == "UserWidget" then obj.WidgetTree = object("Tree")
    else
        obj.Text_SettingName = object("Text")
        obj.WidgetTree = {RootWidget=object("Background")}
        if class.kind:find("_Bool") then
            obj.CheckedStyle, obj.UncheckedStyle = object("Checked"), object("Unchecked")
            obj.CheckBox_Button = button()
        elseif class.kind:find("_Discrete") then
            obj.Button_Decrease, obj.Button_Increase = button(), button()
            local rotator = object("Rotator")
            function rotator:PopulateTextLabels(labels) self.labels = labels end
            function rotator:SetSelectedItem(index) self.value = assert(self.labels[index+1]) end
            obj.Rotator_SettingValue = rotator
        elseif class.kind:find("Scalar") then
            obj.Slider_SettingValue, obj.Text_SettingValue = slider(), object("Text")
            obj.ValueProgressBar = {IsValid=function() return true end, SetPercent=function() end}
        end
    end
    return obj
end
function StaticFindObject(path)
    if path:find("Default__WidgetBlueprintLibrary") then return factory end
    return object(path:match("([^%.]+)$"))
end
function StaticConstructObject(class)
    local obj = object(class.kind)
    function obj:ScrollWidgetIntoView() end
    function obj:SetScrollWhenFocusChanges() end
    return obj
end
function RegisterHook(path, fn)
    if path == "/Script/UMG.Slider:SetValue" then hook = fn
    else assert(path == "/Script/CommonUI.CommonButtonBase:StopDoubleClickPropagation"); clickHook = fn end
    return 15,16
end
function UnregisterHook(_, pre, post) assert(pre == 15 and post == 16) end
scans, timerCount = 0, 0
function FindAllOf(class)
    assert(class == "GameSettingScreen_AS")
    scans = scans + 1
    local found = {}
    for _, screen in ipairs(screenObjects) do
        if live(screen) and slots[screen.address] == screen then found[#found + 1] = screen end
    end
    return found
end
function NotifyOnNewObject(_, callback) created = callback end
function LoopInGameThreadWithDelay(delay, callback)
    assert(not timerDelay)
    timerCount = timerCount + 1
    timerDelay, tick = delay, callback
    return timerCount
end
function CancelDelayedAction(handle)
    assert(handle == timerCount and timerDelay)
    timerDelay, tick = nil, nil
end

function openScreen(linked, reuseAddress)
    pc = object("PC")
    tabs = object("Tabs")
    tabs.selected = "Video"
    tabs.switcher = linked and object("Switcher")
    function tabs:GetLinkedSwitcher() return self.switcher end
    function tabs:GetTabCount() return self.button and 2 or 1 end
    function tabs:GetTabIdAtIndex() return FName("Video") end
    function tabs:GetTabButtonBaseByID() return self.button end
    function tabs:RegisterDynamicTab(desc)
        assert(desc.TabId:ToString() == "Mods" and desc.TabText == "Mods" and desc.TabButtonType.kind == "StockButton")
        assert(not self.button)
        self.button, self.page = object("StockButton"), desc.CreatedTabContentWidget
        return true
    end
    function tabs:SelectTabByID(id) self.selected = id:ToString() end
    function tabs:GetSelectedTabId() return FName(self.selected) end
    function tabs:RemoveTab() self.button = nil end
    panel = object("Overlay")
    vanilla = object("NativeSettings")
    vanilla:SetVisibility(4)
    panel:AddChild(vanilla)
    screen = object("Screen")
    if reuseAddress then
        slots[screen.address] = nil
        screen.address = reuseAddress
        slots[reuseAddress] = screen
    end
    screenObjects[#screenObjects+1] = screen
    screen.on = true
    screen.Settings_Panel = {IsValid=function() return true end, WidgetTree={RootWidget=panel}}
    screen.TopSettingsTabs, screen.TabButtonType = tabs, object("StockButton")
    function screen:GetOwningPlayer() return pc end
    function screen:IsActivated() return self.on end
    created(screen)
end
