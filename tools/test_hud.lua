-- Run from the Developer Kit root with Lua 5.4.
local file = "Binaries/Win64/ue4ss/Mods/shared/TrollheimAPI/hud.lua"
local session, owner, text, widgets, shown = {}, nil, {}, 0, 0
local controller, otherController, layout, stack, panel, queue, list = {}, {}, {}, {}, {}, {}, {}
local factory, library, definitions = {}, {}, {}
local inputThread, sessionReads = true, 0
function IsInGameThread() return inputThread end
function FText(value) return {value=value} end
function library:GetPrimaryGameLayoutForPlayerController(pc) assert(pc==controller); return layout end
function stack:GetActiveWidget() return panel end
function panel:GetOwningPlayer() return owner end
local function label()
    return {SetText=function(self,v) self.value=v.value end}
end
function factory:Create(worldContext,class,pc)
    assert(worldContext==controller and pc==controller and class=="class")
    widgets = widgets + 1
    return {EventTitle=label(), EventMessage=label()}
end
function queue:OnPublishToasterEventWidget(widget)
    shown = shown+1
    text={widget.EventTitle.value,widget.EventMessage.value}
end
definitions["/Script/VallhundGame.Default__VallhundUIFunctionLibrary"]=library
definitions["/Script/UMG.Default__WidgetBlueprintLibrary"]=factory
layout.GameLayer_Stack, panel.AllToasters, queue.EntryList = stack, queue, list
local class = "class"
package.loaded["TrollheimAPI.gameplay"] = {
    session=function() sessionReads=sessionReads+1;return session end,
    isA=function(obj,path) return obj==panel and path=="/Script/Angelscript.LocalPlayerHUDWidget" end,
    assets={blueprintClass=function(path)
        assert(path=="/Game/Blueprints/Widgets/Toaster/WBP_GenericEventWidget.WBP_GenericEventWidget")
        return class
    end}
}
package.loaded["TrollheimAPI.core"] = {
    definition=function(path) return definitions[path] end,
    sameObject=function(a,b) return a==b end,
    live=function(o) if o and not o.expired then return o end end
}
local hud = dofile(file)
local function fails(why,title,body)
    local before=shown
    local accepted,reason=hud.notify(title,body)
    assert(not accepted and reason:find(why,1,true) and shown==before, tostring(reason))
end
inputThread=false; fails("game thread","Mod","Message");inputThread=true
fails("title and a message",nil,"Message")
fails("nonempty","  ","Message");fails("nonempty","Mod","\0");fails("nonempty","Mod",string.char(255))
fails("4096","Large",string.rep("a",4096))
assert(sessionReads==0)
session.phase="awaiting_player"; fails("unavailable","Mod","Message")
session={phase="ready",controller=controller}
owner=otherController; fails("unavailable","Mod","Message")
owner=controller; list.expired=true; fails("queue","Mod","Message");list.expired=nil
class=nil; fails("widget","Mod","Message");class="class"
assert(widgets==0)
assert(hud.notify("Camp Journal","Birch Hollow was saved."))
assert(shown==1 and widgets==1 and text[1]=="Camp Journal" and text[2]=="Birch Hollow was saved.")
assert(hud.notify("Two","Birch \195\164") and shown==2 and text[2]=="Birch \195\164")
panel.expired=true; fails("unavailable","Mod","Message");panel.expired=nil
local create=factory.Create
factory.Create=function() return {} end
fails("text","Mod","Message")
factory.Create=create
queue.OnPublishToasterEventWidget=function() error("native widget update") end
fails("native widget update","Mod","Message")
print("Local HUD ownership, Unicode, unavailable screens and widget failure handling passed")
