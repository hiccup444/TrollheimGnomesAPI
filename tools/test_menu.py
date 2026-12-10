"""Run the native menu adapter and optional Minimap integration in independent Lua 5.4 VMs."""
import argparse
from pathlib import Path
import shutil
import tempfile

from lupa.lua54 import LuaRuntime

ROOT = Path(__file__).resolve().parents[1]
RUNTIME = ROOT / "Binaries/Win64/ue4ss/Mods"


def verify(minimap):
    with tempfile.TemporaryDirectory() as temp:
        mods = Path(temp) / "Mods"
        shutil.copytree(RUNTIME, mods)
        shared = {}

        def vm():
            lua = LuaRuntime(unpack_returned_tuples=True)
            g = lua.globals()
            g.put, g.get = shared.__setitem__, shared.get
            g.libs = (mods / "shared").as_posix()
            lua.execute("""
                package.path = libs.."/?.lua;"..libs.."/?/?.lua;"..package.path
                ModRef = {SetSharedVariable=function(_,k,v) put(k,v) end,
                          GetSharedVariable=function(_,k) return get(k) end}
                function RegisterConsoleCommandHandler() end
                settings = require("TrollheimAPI.settings")
            """)
            return lua

        ui, owner = vm(), vm()
        ui.eval("dofile")((ROOT / "tools/menu_fixture.lua").as_posix())
        ui.eval("dofile")((mods / "TrollheimModSettings/Scripts/main.lua").as_posix())
        ui.execute("openScreen(false); tick(); assert(not tabs.button)")
        if minimap:
            directory = mods / "TrollheimMinimap"
            directory.mkdir()
            config = directory / "settings.ini"
            config.write_text("size=90\nzoom=2\nx=85\ny=10\n")
            owner.globals().prefs = owner.eval("dofile")(minimap.resolve().as_posix())
            owner.globals().config = config.as_posix()
            owner.execute("""
                assert(not prefs.connect(nil) and not prefs.connect({settings={}}))
                handle = prefs.connect({settings=settings})
                original = prefs.load(config)
                assert(handle:get("size")==90 and handle:get("x")==85)
            """)
            ui.execute("""
                tick()
                assert(tabs.page:GetVisibility()==1 and vanilla:GetVisibility()==4)
                tabs.selected="Mods"; tick()
                local rows=tabs.page.WidgetTree.RootWidget.children
                assert(#rows==#settings.describe("TrollheimMinimap")+1 and rows[1].Text_SettingName.text=="Trollheim Minimap (TrollheimMinimap)")
                assert(rows[2].Text_SettingName.text=="Map size" and rows[2].Text_SettingValue.text=="90%")
                assert(vanilla:GetVisibility()==1 and pc.focus==rows[2].Slider_SettingValue)
                pc.focus.change(.75)
                pc.focus=assert(pc.focus.nav[3])
                pc.focus.change(pc.focus.position + pc.focus.step)
                assert(pc.focus.nav[2]==rows[2].Slider_SettingValue)
                local colors=rows[6]
                assert(colors.Text_SettingName.text=="Day and night colors" and colors.CheckBox_Button.style==colors.CheckedStyle)
                colors.CheckBox_Button:click(); tick()
                assert(colors.CheckBox_Button.style==colors.UncheckedStyle)
                tabs.selected="Video"; tick()
                assert(vanilla:GetVisibility()==4 and tabs.page:GetVisibility()==1)
            """)
            owner.execute("""
                assert(handle:get("size")==125 and handle:get("zoom")==3)
                local draft=prefs.load(config)
                draft.size=original.size
                draft.zoom=original.zoom
                draft.y=25
                assert(prefs.apply(handle,config,draft,original))
                prefs.sync(handle,draft)
                assert(draft.size==125 and draft.zoom==3 and draft.y==25)
                local disk=prefs.load(config)
                assert(disk.size==125 and disk.zoom==3 and disk.y==25 and disk.x==85 and disk.dynamicColors==false)
            """)
            ui.execute("""
                tabs.selected="Mods"; tick()
                assert(tabs.page.WidgetTree.RootWidget.children[5].Text_SettingValue.text=="25%")
                local old=tabs
                screen.dead=true; tick(); assert(not old.button)
            """)
            separate = vm()
            separate.globals().prefs = separate.eval("dofile")(minimap.resolve().as_posix())
            separate.execute('assert(prefs.connect({settings=settings}):get("size")==125)')
        else:
            ui.execute("screen.dead=true; tick()")

        (mods / "Demo").mkdir()
        owner.execute("""
            demo=settings.register("Demo",{
                mode={kind="choice", options={"near","far"},default="near",order=1},
                show={kind="boolean",default=true,order=2},
                depth={kind="integer",min=0,max=10,step=3,default=1,order=3},
                scale={kind="float",min=-0.5,max=1.1,step=.25,default=.2,order=4}
            })
        """)
        ui.execute("""
            openScreen(true); tick(); tabs.selected="Mods"; tick()
            local rows=tabs.page.WidgetTree.RootWidget.children
            assert(tabs.switcher.children[1]==tabs.page and rows[1].Text_SettingName.text=="Demo (Demo)")
            function tap(key)
                pressController(key); tick()
                pressController(nil); tick()
            end
            local mode, show, depth, scale = rows[2], rows[3], rows[4], rows[5]
            assert(mode.Rotator_SettingValue.value=="near" and show.CheckBox_Button.style==show.CheckedStyle)
            mode.Button_Increase:click(); tick()
            assert(mode.Rotator_SettingValue.value=="far")
            mode.Button_Decrease:click(); mode.Button_Increase:click(); tick()
            show.CheckBox_Button:click(); tick()
            assert(show.CheckBox_Button.style==show.UncheckedStyle)
            tap("Confirm")
            assert(show.CheckBox_Button.style==show.CheckedStyle)
            tap("Left")
            assert(settings.read("Demo","show")==false)
            depth.Slider_SettingValue.change(1); tick()
            tap("Down"); tap("Right")
            assert(settings.read("Demo","scale")==.25)
            scale.Slider_SettingValue.change(1); tick()
            assert(scale.Text_SettingValue.text=="1.1")
            tap("Left"); assert(settings.read("Demo","scale")==1)
            scale.Slider_SettingValue.change(0); tick()
            assert(settings.read("Demo","scale")==-.5)
            pressController("Open"); tick()
            pressController(nil); tick()
            assert(tabs.selected=="Video")
        """)
        owner.execute('assert(demo:get("mode")=="far" and demo:get("show")==false and demo:get("depth")==10)')
        ui.execute('''
            tabs.selected="Mods"; tick()
            local rows=tabs.page.WidgetTree.RootWidget.children
            staleButton=rows[3].CheckBox_Button
            staleButton:click()
        ''')
        reloaded = vm()
        reloaded.execute('replacement=settings.register("Demo",{color={kind="choice",options={"red","blue"},default="blue"},show={kind="boolean",default=false}},{label="Reloaded"})')
        ui.execute("""
            staleButton:click(); tick()
            local rows=tabs.page.WidgetTree.RootWidget.children
            assert(rows[1].Text_SettingName.text=="Reloaded (Demo)" and rows[2].Rotator_SettingValue.value=="blue")
            assert(settings.read("Demo","mode")==nil and pc.focus==rows[3].CheckBox_Button)
            assert(settings.read("Demo","show")==false)
        """)
        owner.execute('demo:unregister()')
        reloaded.execute('assert(replacement:isRegistered()); replacement:unregister()')
        ui.execute('tick()')
        if minimap:
            ui.execute('assert(tabs.button and tabs.page.WidgetTree.RootWidget.children[1].Text_SettingName.text=="Trollheim Minimap (TrollheimMinimap)")')
        else:
            ui.execute('assert(not tabs.button and #tabs.switcher.children==0)')
        ui.execute('ModRef.OnUnload(); assert(not tabs.button and #tabs.switcher.children==0)')
    print("Native tab adapter, input callback, focus navigation, persistence and teardown passed.")
    if minimap:
        print("Minimap legacy INI, native sliders and checkbox, F6 merge and fresh mod state passed.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--minimap", type=Path, help="Path to TrollheimMinimap/Scripts/preferences.lua")
    verify(parser.parse_args().minimap)
