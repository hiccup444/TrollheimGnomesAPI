"""Optional integration check: python -m pip install lupa, then run this script."""
from pathlib import Path
import shutil
import tempfile
from lupa.lua54 import LuaRuntime

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "Binaries/Win64/ue4ss/Mods/shared/TrollheimAPI/settings.lua"


def main():
    with tempfile.TemporaryDirectory() as temp:
        mods = Path(temp) / "Mods"
        source = mods / "shared/TrollheimAPI/settings.lua"
        source.parent.mkdir(parents=True)
        shutil.copyfile(SOURCE, source)
        directory = mods / "Demo"
        directory.mkdir()
        shared = {}

        def vm():
            lua = LuaRuntime(unpack_returned_tuples=True)
            lua.globals().put = shared.__setitem__
            lua.globals().get = shared.get
            lua.execute("""
                ModRef = {SetSharedVariable = function(_, k, v) put(k, v) end,
                          GetSharedVariable = function(_, k) return get(k) end}
                function RegisterConsoleCommandHandler(command, callback)
                    assert(command == "tg.Demo")
                    cmd = callback
                end
            """)
            lua.globals().settings = lua.eval("dofile")(source.as_posix())
            return lua

        register = """
            h = settings.register("Demo", {
                Visible = {kind="boolean",default=true},
                Size = {kind="integer",min=10,max=20,default=15},
                Mode = {kind="choice",options={"near","far"},default="near"},
                Scale = {kind="float",min=-0.5,max=1.1,step=0.25,default=1}
            })
        """
        owner, consumer = vm(), vm()
        assert consumer.eval('settings.describe("Demo")') is None
        owner.execute('''
            local ok, err = pcall(settings.register, "Demo", {
                Mode={kind="choice",default="Near",options={"Near","Near","Far"}}
            })
            assert(not ok and err:find("duplicate choice ID") and #settings.list()==0)
        ''')
        owner.execute(register)
        owner.execute("""
            assert(math.type(h:get("Scale"))=="float")
            for _, bad in ipairs({0/0,math.huge,-math.huge,-0.51,1.11,"abc"}) do
                assert(not h:set("Scale",bad))
            end
            for _, def in ipairs({
                {min=0,max=1}, {min=0,max=1,step=0}, {min=0,max=1,step=-1},
                {min=1,max=0,step=1}, {min=0,max=math.huge,step=1},
                {min=0,max=1,step=0/0}, {min=0,max=1,step=1,default=2}
            }) do
                def.kind, def.default = "float", def.default or 0
                assert(not pcall(settings.register,"Invalid",{scale=def}))
            end
            assert(h:set("Scale",0.12345678901234567))
            assert(not h:setMany({Scale=.25, Size=9}))
            assert(h:get("Visible") and not h:set("Size", 500))
            assert(not h:set("Mode", "other") and not h:set("Size", 12.5))
            assert(h:set("Size", 18) and h:set("Mode", "far"))
            assert(cmd("", {"Visible","false"}, {Log=function(_,msg) assert(msg=="Visible = false") end}))
        """)
        consumer.execute("""
            assert(settings.read("Demo","Visible") == false)
            assert(settings.read("Demo","Size") == 18)
            assert(#settings.describe("Demo") == 4)
            local r=settings.describe("Demo")[2]
            assert(r.key=="Scale" and r.kind=="float" and r.min==-.5 and r.max==1.1 and r.step==.25)
            assert(settings.read("Demo","Scale")==0.12345678901234567)
        """)
        blocked = directory / "TrollheimSettings.ini.tmp"
        blocked.mkdir()
        owner.execute('assert(not h:set("Size", 11) and h:get("Size") == 18)')
        consumer.execute('assert(settings.read("Demo","Size") == 18)')
        blocked.rmdir()
        fresh = vm()
        fresh.execute(register)
        fresh.execute('assert(h:get("Scale")==0.12345678901234567)')
        fresh.execute('assert(not h:get("Visible") and h:get("Mode")=="far" and h:get("Size")==18)')
        (directory / "TrollheimSettings.ini").unlink()
        restored = vm()
        restored.execute(register)
        restored.execute('assert(h:get("Visible") and h:get("Mode")=="far" and h:get("Size")==18)')
        revision = consumer.eval('settings.catalogRevision()')
        value_revision = consumer.eval('settings.revision("Demo")')
        reloaded = vm()
        reloaded.execute('h=settings.register("Demo", {Size={kind="integer", min=0, max=12, default=7}}, {label="Reloaded"})')
        assert consumer.eval('settings.catalogRevision()') == revision + 1
        assert consumer.eval('settings.revision("Demo")') == value_revision + 1
        consumer.execute('''
            assert(#settings.list()==1 and settings.list()[1].label=="Reloaded")
            assert(#settings.describe("Demo")==1 and settings.read("Demo","Size")==7)
            assert(settings.read("Demo","Mode")==nil and not settings.write("Demo",{Mode="near"}))
        ''')
        restored.execute('''
            assert(not h:isRegistered() and h:get("Size")==nil and not h:set("Size",11))
            assert(not cmd("",{"Size","11"},{Log=function() error("retired command") end}))
            h:unregister();h:unregister()
        ''')
        reloaded.execute('''
            assert(h:isRegistered() and h:get("Size")==7)
            h:unregister();h:unregister()
            assert(not h:isRegistered() and #settings.list()==0 and settings.describe("Demo")==nil)
            assert(settings.read("Demo","Size")==nil and not settings.write("Demo",{Size=9}))
            local nextPage=settings.register("Demo",{NewFlag={kind="boolean",default=false}})
            assert(nextPage:isRegistered() and nextPage:get("NewFlag")==false)
            assert(cmd("",{"NewFlag","true"},{Log=function(_,msg) assert(msg=="NewFlag = true") end}))
            assert(not h:isRegistered() and nextPage:get("NewFlag"))
        ''')
    print("Independent mod states, bounds, console edits, restart, write failure and backup recovery passed.")


if __name__ == "__main__":
    main()

