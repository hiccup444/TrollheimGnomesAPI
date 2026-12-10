import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]


class ReferenceTests(unittest.TestCase):
    def test_capture_format(self):
        fixture = """[01] Class /Script/VallhundGame.VallhundGameState [sps: 00]
[02] ASClass /Script/Angelscript.Inventory [or: AA]
[03] ASFunction_ReferenceArg_JIT /Script/Angelscript.Inventory:GetItems [or: 02]
[04] IntProperty /Script/Angelscript.Inventory:GetItems:Count [owr: 03]
[05] ArrayProperty /Script/Angelscript.Inventory:GetItems:ReturnValue [owr: 03] [ai: 06]
[06] ObjectProperty ReturnValue./Script/Angelscript.Inventory:GetItems:ReturnValue_Inner [owr: 05] [pc: 02]
[07] Enum /Script/VallhundGame.Mode [or: AA]
[0000000000000000] Mode::Running [n: F] [v: 10]
[08] BlueprintGeneratedClass /Game/BP_Test.BP_Test_C [sps: 02]
[09] Function /Game/BP_Test.BP_Test_C:Test [or: 08]
[10] BoolProperty /Game/BP_Test.BP_Test_C:Test:CallFunc_Test [owr: 09]
"""
        with tempfile.TemporaryDirectory() as temp:
            folder = Path(temp)
            dump = folder / "dump.txt"
            dump.write_text(fixture, encoding="utf-8")
            args = [sys.executable, str(ROOT / "tools/build_reference.py"), str(dump), "--build", "123", "--out", str(folder)]
            subprocess.run(args, check=True, capture_output=True)
            data = json.loads((folder / "reference.json").read_text())
            types = {t["path"]: t for t in data["types"]}
            inv = types["/Script/Angelscript.Inventory"]
            fn, = inv["functions"]
            self.assertEqual(fn["params"], [["Count", "Int"]])
            self.assertEqual(fn["returns"], "Array<Object</Script/Angelscript.Inventory>>")
            self.assertEqual(inv["fields"], [])
            self.assertEqual(types["/Script/VallhundGame.Mode"]["values"], [["Mode::Running", 10]])
            blueprint = types["/Game/BP_Test.BP_Test_C"]
            self.assertEqual(blueprint["base"], inv["path"])
            self.assertNotIn("params", blueprint["functions"][0])
            self.assertEqual(blueprint["functions"][0]["frameFields"], [["CallFunc_Test", "Bool"]])

            # An address in one capture can represent a different class after travel.
            other = folder / "frontend.txt"
            other.write_text("[01] Class /Script/VallhundGame.VallhundGameState [sps: 00]\n"
                             "[08] BlueprintGeneratedClass /Game/BP_Menu.BP_Menu_C [sps: 01]\n")
            args.insert(3, str(other))
            subprocess.run(args, check=True, capture_output=True)
            merged = json.loads((folder / "reference.json").read_text())["types"]
            self.assertEqual(len(merged), len(types) + 1)
            self.assertIn("/Game/BP_Menu.BP_Menu_C", [t["path"] for t in merged])
            output = (folder / "reference.json").read_bytes()
            other.write_text(other.read_text().replace("BP_Menu", "BP_Test"))
            result = subprocess.run(args, capture_output=True, text=True)
            self.assertNotEqual(result.returncode, 0)
            self.assertIn("Conflicting declaration", result.stderr)
            self.assertEqual((folder / "reference.json").read_bytes(), output)


if __name__ == "__main__":
    unittest.main()

