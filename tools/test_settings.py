"""Optional integration check: python -m pip install lupa, then run this script."""
from pathlib import Path
import shutil
from lupa.lua54 import LuaRuntime
from lua_fixture import mod_workspace

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "Binaries/Win64/ue4ss/Mods/shared/TrollheimAPI/settings.lua"


def main():
    with mod_workspace() as mods:
        source = mods / "shared/TrollheimAPI/settings.lua"
        source.parent.mkdir(parents=True)
        shutil.copyfile(SOURCE, source)
        directory = mods / "Demo"
        directory.mkdir()
        old_slot = "TrollheimAPI/settings/Kinds/Pick"
        shared = {old_slot: True}

        def put(key, value):
            assert key.startswith("TrollheimAPI/1/settings/")
            assert isinstance(value, str) and "\x00" not in value
            shared[key] = value

        def vm(mod_id="Demo"):
            lua = LuaRuntime(unpack_returned_tuples=True)
            lua.globals().shared_lib = SOURCE.parents[1].as_posix()
            lua.execute('package.path=shared_lib.."/?.lua;"..package.path')
            lua.globals().expected_command = "tg." + mod_id
            lua.globals().put = put
            lua.globals().get = shared.get
            lua.execute("""
                ModRef = {SetSharedVariable = function(_, k, v) put(k, v) end,
                          GetSharedVariable = function(_, k) return get(k) end}
                function RegisterConsoleCommandHandler(command, callback)
                    assert(command == expected_command)
                    cmd = callback
                end
            """)
            lua.globals().settings = lua.eval("dofile")(source.as_posix())
            return lua

        register = """
            h = settings.register("Demo", {
                Visible = {kind="boolean",default=true},
                Size = {kind="integer",min=10,max=20,default=15},
                Mode = {kind="choice",options={"near","far"},labels={far="  Café = 50% | éloigné  "},default="near"},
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
            for _, options in ipairs({{"Near","Bad Id"}, {"Near", [3]="Far"}, {Near="Far"}}) do
                assert(not pcall(settings.register,"Demo",{Mode={kind="choice",default="Near",options=options}}))
            end
            for _, labels in ipairs({true, {Other="Missing ID"}, {Near=false}, {Near=""}, {Near="  "},
                    {Near=string.char(255)}, {Near="Bad"..string.char(0).."label"},
                    {Near="Two"..string.char(10).."lines"}, {Near=utf8.char(0x2028)}}) do
                assert(not pcall(settings.register,"Demo",{Mode={kind="choice",default="Near",options={"Near"},labels=labels}}))
            end
            assert(not pcall(settings.register,"Demo",{Enabled={kind="boolean",default=true,labels={}}}))
            assert(#settings.list()==0)
        ''')
        owner.execute(register)
        consumer.execute('assert(settings.read("dEMo","Visible") and #settings.list()==1)')
        owner.execute('assert(not pcall(settings.register,"demo",{X={kind="boolean",default=true}}))')
        owner.execute('assert(not pcall(settings.register,string.rep("a",65),{X={kind="boolean",default=true}}))')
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
            assert(not h:set("Mode", "  Café = 50% | éloigné  "))
            assert(cmd("", {"Mode"}, {Log=function(_,msg) assert(msg=="Mode = far") end}))
            assert(cmd("", {"Visible","false"}, {Log=function(_,msg) assert(msg=="Visible = false") end}))
        """)
        consumer.execute("""
            assert(settings.read("Demo","Visible") == false)
            assert(settings.read("Demo","Size") == 18)
            assert(#settings.describe("Demo") == 4)
            local r=settings.describe("Demo")[2]
            assert(r.key=="Scale" and r.kind=="float" and r.min==-.5 and r.max==1.1 and r.step==.25)
            assert(settings.read("Demo","Scale")==0.12345678901234567)
            local mode=settings.describe("Demo")[1]
            assert(mode.options[1]=="near" and mode.options[2]=="far")
            assert(mode.labels.near==nil and mode.labels.far=="  Café = 50% | éloigné  " and mode.allowed=="near | far")
        """)
        data = (directory / "TrollheimSettings.ini").read_bytes()
        assert b"Mode=far" in data and b"50%" not in data
        blocked = directory / "TrollheimSettings.ini.tmp"
        blocked.mkdir()
        owner.execute('assert(not h:set("Size", 11) and h:get("Size") == 18)')
        consumer.execute('assert(settings.read("Demo","Size") == 18)')
        blocked.rmdir()
        fresh = vm()
        fresh.execute(register.replace('labels={far="  Café = 50% | éloigné  "}', 'labels={near="Close range"}'))
        consumer.execute('assert(settings.describe("Demo")[1].labels.near=="Close range" and settings.describe("Demo")[1].labels.far==nil)')
        fresh.execute('assert(h:get("Scale")==0.12345678901234567)')
        fresh.execute('assert(not h:get("Visible") and h:get("Mode")=="far" and h:get("Size")==18)')
        (directory / "TrollheimSettings.ini").unlink()
        restored = vm()
        restored.execute(register)
        restored.execute('assert(h:get("Visible") and h:get("Mode")=="far" and h:get("Size")==18)')
        unlabelled = vm()
        unlabelled.execute(register.replace('labels={far="  Café = 50% | éloigné  "},', ''))
        consumer.execute('assert(next(settings.describe("Demo")[1].labels)==nil and settings.read("Demo","Mode")=="far")')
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
            local before = settings.revision("Demo")
            assert(settings.revision("NeverRegistered")==0)
            local save = ModRef.SetSharedVariable
            ModRef.SetSharedVariable=function(self,k,v)
                if k:find("/registry/pages",1,true) then error("catalog unavailable") end
                return save(self,k,v)
            end
            assert(not pcall(h.unregister,h))
            assert(h:isRegistered() and settings.revision("Demo")==before)
            ModRef.SetSharedVariable=save
            h:unregister();h:unregister()
            assert(settings.revision("DEMO")==before+1)
            assert(not h:isRegistered() and #settings.list()==0 and settings.describe("Demo")==nil)
            assert(settings.read("Demo","Size")==nil and not settings.write("Demo",{Size=9}))
            local nextPage=settings.register("Demo",{NewFlag={kind="boolean",default=false}})
            assert(nextPage:isRegistered() and nextPage:get("NewFlag")==false)
            assert(settings.revision("demo")==before+2)
            assert(cmd("",{"NewFlag","true"},{Log=function(_,msg) assert(msg=="NewFlag = true") end}))
            assert(not h:isRegistered() and nextPage:get("NewFlag"))
        ''')

        # Reuse a setting ID across owners and schemas. The shared-variable mock
        # accepts only strings, including for unregistration and numeric metadata.
        (mods / "Kinds").mkdir()
        flag, choice, integer, decimal, final = (vm("Kinds") for _ in range(5))
        flag.execute('h=settings.register("Kinds",{Pick={kind="boolean",default=false}})')
        consumer.execute('assert(settings.read("Kinds","Pick")==false)')
        choice.execute('''
            h=settings.register("Kinds",{Pick={kind="choice",default="A",options={"A","B"}}})
            assert(h:set("Pick","B"))
        ''')
        flag.execute('assert(not h:isRegistered() and not h:set("Pick",true)); h:unregister()')
        consumer.execute('assert(settings.read("Kinds","Pick")=="B" and settings.describe("Kinds")[1].default=="A")')
        integer.execute('''
            h=settings.register("Kinds",{Pick={kind="integer",min=math.mininteger,max=math.maxinteger,default=math.maxinteger}})
            local row=settings.describe("Kinds")[1]
            assert(row.min==math.mininteger and row.max==math.maxinteger and row.step==1)
            assert(h:get("Pick")==math.maxinteger and row.default==math.maxinteger)
            assert(h:set("Pick",math.mininteger))
        ''')
        consumer.execute('assert(math.type(settings.read("Kinds","Pick"))=="integer" and settings.read("Kinds","Pick")==math.mininteger)')
        decimal.execute('''
            local previousLocale=os.setlocale(nil,"numeric")
            os.setlocale("fr-FR","numeric")
            h=settings.register("Kinds", {Pick={kind="float",min=-0.0,max=1.0,step=0.125,
                default=0x1.0000000000001p-1, label="~0"..string.char(0).."~between",suffix="~"}})
            os.setlocale("C","numeric")
            local row=settings.describe("Kinds")[1]
            assert(row.label=="~0"..string.char(0).."~between" and row.suffix=="~")
            assert(1/row.min==-math.huge and math.type(row.max)=="float" and row.step==.125)
            assert(string.pack("d",row.default)==string.pack("d",0x1.0000000000001p-1))
            assert(h:get("Pick")==row.default and select("#",h:get("Pick"))==1)
            assert(h:set("Pick",0x1p-1074))
            os.setlocale(previousLocale,"numeric")
        ''')
        consumer.execute('assert(string.pack("d",settings.read("Kinds","Pick"))==string.pack("d",0x1p-1074))')
        decimal.execute('h:unregister()')
        consumer.execute('assert(settings.read("Kinds","Pick")==nil and settings.describe("Kinds")==nil)')
        final.execute('''
            h=settings.register("Kinds",{Pick={kind="boolean",default=false}})
            assert(h:get("Pick")==false and settings.describe("Kinds")[1].default==false)
            h:unregister()
        ''')
        assert shared[old_slot] is True
        assert consumer.eval('settings.read("Kinds","Pick")') is None

        native = source.with_name("native.lua")
        shutil.copyfile(SOURCE.with_name("native.lua"), native)
        native_dir = mods / "NativeLocal"
        native_dir.mkdir()

        def native_vm(generation):
            state = vm("NativeLocal")
            state.globals().gen = generation
            state.execute("""
                package.loaded["TrollheimAPI.settings"] = settings
                local schema = {
                    {"Enabled","Enabled","","boolean",false},
                    {"Count","Count","","integer",0,0,10,1},
                    {"Scale","Scale","","float",0.0,0.0,2.0,0.25},
                    {"Style","Style","","choice","One","One Two",{Two="Deux / two"}},
                }
                alive, depth, applies, stopped = true, 0, 0, 0
                function LoopInGameThreadWithDelay(_, fn) poll=fn; return 17 end
                function CancelDelayedAction(id) assert(id==17); stopped=stopped+1 end
                package.loadlib=function(path, export)
                    assert(path:find("/NativeLocal/dlls/main.dll",1,true))
                    if export=="TrollheimDescribeV1" then return function(i, g)
                        assert(g == gen)
                        if i==0 then return "Native Local","local.ini",#schema end
                        return table.unpack(schema[i])
                    end end
                    if export=="TrollheimSettingsAliveV1" then return function(g) return g==gen and alive end end
                    assert(export=="TrollheimApplyV1")
                    return function(key,value,g)
                        assert(g==gen and depth==0)
                        depth, applies = 1, applies+1
                        assert(native.access("NativeLocal",gen,"get",key)==value)
                        if key=="Enabled" and value==true then
                            assert(native.access("NativeLocal",gen,"set",{Count=3,Enabled=false}))
                        end
                        depth=0
                        return true
                    end
                end
            """)
            state.globals().native = state.eval("dofile")(native.as_posix())
            state.execute('stop = native.register("NativeLocal",gen)')
            return state

        first = native_vm(21)
        first.execute("""
            assert(native.access("NativeLocal",gen,"get","Enabled")==false)
            assert(math.type(native.access("NativeLocal",gen,"get","Count"))=="integer")
            assert(math.type(native.access("NativeLocal",gen,"get","Scale"))=="float")
            poll(); assert(applies==4)
            assert(native.access("NativeLocal",gen,"set",{Enabled=true,Style="Two",Scale=1.25}))
            poll(); poll()
            assert(native.access("NativeLocal",gen,"get","Enabled")==false)
            assert(native.access("NativeLocal",gen,"get","Count")==3)
            assert(native.access("NativeLocal",gen,"get","Scale")==1.25)
            assert(native.access("NativeLocal",gen,"get","Style")=="Two" and applies==9)
            before = settings.revision("NativeLocal")
            for _,bad in ipairs({{Count=11,Style="One"},{Scale=2.25},{Scale=1},{Count=0.0},
                                  {Count="3"},{Style=false},{Style="Missing"},{enabled=false},{Enabled="false"}}) do
                local ok,err=native.access("NativeLocal",gen,"set",bad)
                assert(not ok and err)
            end
            local ok,err = native.access("NativeLocal",gen+1,"set",{Count=9}); assert(not ok and err)
            ok,err = native.access("NativeLocal",gen,"get","Unknown"); assert(not ok and err)
            assert(settings.revision("NativeLocal")==before and native.access("NativeLocal",gen,"get","Count")==3)
        """)
        first.execute("""
            local originalGen, committedPoll = gen, poll
            local schedule = LoopInGameThreadWithDelay
            local revision = settings.revision("NativeLocal")
            local function preserved()
                gen = originalGen
                assert(native.access("NativeLocal",gen,"get","Count")==3)
                assert(settings.revision("NativeLocal")==revision)
                assert(not native.access("NativeLocal",gen+1,"get","Count"))
                committedPoll()
            end
            gen=originalGen+1
            LoopInGameThreadWithDelay=function() return nil end
            assert(not pcall(native.register,"NativeLocal",gen))
            LoopInGameThreadWithDelay=schedule
            preserved()
            gen=originalGen+1
            local save=ModRef.SetSharedVariable
            local fault=false
            ModRef.SetSharedVariable=function(self,k,v)
                if fault or k:match("/schema/nativelocal/[01]/Scale/default$") then
                    fault=true
                    error("fixture publish error")
                end
                return save(self,k,v)
            end
            assert(not pcall(native.register,"NativeLocal",gen) and fault)
            preserved()
            ModRef.SetSharedVariable=save
            local library=package.loadlib
            gen=originalGen+2
            package.loadlib=function(path,name)
                if name=="TrollheimDescribeV1" then return function(i)
                    if i==0 then return "Uncommitted title","local.ini",1 end
                    return "Added","Added","","boolean",true
                end end
                return library(path,name)
            end
            local failed=false
            ModRef.SetSharedVariable=function(self,k,v)
                if failed or k:find("/registry/pages",1,true) then
                    failed=true
                    error("persistent catalog failure")
                end
                return save(self,k,v)
            end
            assert(not pcall(native.register,"NativeLocal",gen) and failed)
            preserved()
            assert(settings.read("NativeLocal","Added")==nil and #settings.describe("NativeLocal")==4)
            for _,row in ipairs(settings.list()) do
                if row.id=="NativeLocal" then assert(row.label=="Native Local") end
            end
            ModRef.SetSharedVariable,package.loadlib=save,library
            gen=originalGen+3
            local oldStop=stop
            stop=native.register("NativeLocal",gen)
            oldStop(); committedPoll()
            assert(settings.read("NativeLocal","Added")==nil)
            assert(native.access("NativeLocal",gen,"get","Count")==3)
            assert(not native.access("NativeLocal",originalGen,"get","Count"))
        """)
        ini = native_dir / "local.ini"
        original = ini.read_bytes()
        assert b"Count=3" in original and b"Enabled=false" in original and b"Style=Two" in original
        assert b"Deux" not in original
        blocked = native_dir / "local.ini.tmp"
        blocked.mkdir()
        first.execute('assert(not native.access("NativeLocal",gen,"set",{Count=4,Style="One"}))')
        assert ini.read_bytes() == original
        blocked.rmdir()
        second = native_vm(22)
        second.execute('assert(native.access("NativeLocal",gen,"get","Count")==3)')
        first.execute('assert(not native.access("NativeLocal",gen,"set",{Count=4})); stop()')
        second.execute("""
            poll(); alive=false
            for _=1,10 do poll() end
            assert(stopped==1 and not native.access("NativeLocal",gen,"get","Style"))
        """)
    print("Independent mod states, bounds, console edits, restart, write failure and backup recovery passed.")


if __name__ == "__main__":
    main()

