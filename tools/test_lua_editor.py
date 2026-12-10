"""Check the kit's public completions with a local Lua Language Server executable."""
import argparse
import json
from pathlib import Path
from queue import Empty, Queue
import subprocess
import tempfile
import threading
import time
from zipfile import ZipFile


class LuaEditor:
    def __init__(self, binary, root, scratch):
        self.root = root
        self.process = subprocess.Popen(
            [str(binary), "--logpath=" + str(scratch / "log"), "--metapath=" + str(scratch / "meta")],
            cwd=root, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL,
        )
        self.messages = Queue()
        self.sequence = 0
        threading.Thread(target=self.receive, daemon=True).start()

    def receive(self):
        stream = self.process.stdout
        for line in stream:
            if line.lower().startswith(b"content-length:"):
                length = int(line.split(b":")[1])
                while stream.readline().strip():
                    pass
                self.messages.put(json.loads(stream.read(length)))
        self.messages.put(None)

    def send(self, message):
        raw = json.dumps({"jsonrpc": "2.0", **message}).encode()
        self.process.stdin.write(f"Content-Length: {len(raw)}\r\n\r\n".encode() + raw)
        self.process.stdin.flush()

    def request(self, method, params):
        self.sequence += 1
        self.send({"id": self.sequence, "method": method, "params": params})
        deadline = time.monotonic() + 20
        while time.monotonic() < deadline:
            try:
                reply = self.messages.get(timeout=max(.01, deadline - time.monotonic()))
            except Empty:
                break
            if reply is None:
                raise RuntimeError("Lua Language Server exited")
            if "id" not in reply:
                continue
            if "method" in reply:
                items = reply.get("params", {}).get("items", [])
                self.send({"id": reply["id"], "result": [None] * len(items) if reply["method"] == "workspace/configuration" else None})
            elif reply["id"] == self.sequence:
                if "error" in reply:
                    raise RuntimeError(reply["error"])
                return reply.get("result")
        raise TimeoutError(method)

    def start(self):
        self.uri = (self.root / "EditorSmoke.lua").as_uri()
        self.request("initialize", {"rootUri": self.root.as_uri(), "capabilities": {},
                     "workspaceFolders": [{"uri": self.root.as_uri(), "name": self.root.name}]})
        self.send({"method": "initialized", "params": {}})
        self.send({"method": "textDocument/didOpen", "params": {"textDocument": {
            "uri": self.uri, "languageId": "lua", "version": 0, "text": ""}}})

    def probe(self, fragment, method="completion"):
        before, after = ('local api = require("TrollheimAPI")\n' + fragment).split("|")
        lines = before.split("\n")
        self.send({"method": "textDocument/didChange", "params": {"textDocument": {
            "uri": self.uri, "version": self.sequence}, "contentChanges": [{"text": before + after}]}})
        result = self.request("textDocument/" + method, {"textDocument": {"uri": self.uri},
            "position": {"line": len(lines) - 1, "character": len(lines[-1])}})
        if method != "completion":
            return result
        items = result.get("items", []) if isinstance(result, dict) else result or []
        return {item["label"].split("(")[0].removesuffix("?") for item in items}

    def close(self):
        if self.process.poll() is None:
            try:
                self.request("shutdown", None)
                self.send({"method": "exit"})
                self.process.wait(timeout=3)
            except (BrokenPipeError, OSError, RuntimeError, subprocess.TimeoutExpired):
                self.process.kill()
                self.process.wait()


def check(binary, root, scratch):
    editor = LuaEditor(binary, root, scratch)
    try:
        editor.start()
        deadline = time.monotonic() + 30
        while "observe" not in editor.probe("api.|"):
            if time.monotonic() >= deadline:
                raise AssertionError(f"TrollheimAPI did not resolve in {root}")
            time.sleep(.25)

        cases = (
            ("api.|", "try checkRequirements"),
            ("---@type TrollheimFunctionRequirement\nlocal signature = {}\nsignature.|", "path parameters returns flags withoutFlags"),
            ("---@type TrollheimPropertyRequirement\nlocal prop = {}\nprop.|", "path type flags withoutFlags arrayDim"),
            ("api.events.|", "onCrafted onInventoryChanged onTrackedQuestChanged onLifeChanged"),
            ("api.events.onLifeChanged(function(p, wasAlive, isAlive) p:| end)", "GetIsDead"),
            ("api.events.onTrackedQuestChanged(function(old, new) new.tracked.| end)", "tag title readyForTurnIn"),
            ("api.events.onCrafted(function(s, c) c:| end)", "OnItemCrafted"),
            ("api.crafting.onCrafted(function(s, c) c:| end)", "OnItemCrafted"),
            ("api.events.onInventoryChanged(function(p, bag) bag:| end)", "GetItemCount GetTotalWeight"),
            ("local bag = api.components.backpack(nil)\nif bag then bag:| end", "GetTotalWeight GetItemCountById"),
            ("api.onPlayerReady(function(s) s.| end)", "phase world controller pawn"),
            ("api.onPlayerReady(function(s) s.pawn:| end)", "OnIdentityNameChanged"),
            ("api.observe({|}, function() end)", "quests party partyDeltas components timeOfDay"),
            ("local p = api.players.list(api.world())[1]\nif p then p.| end", "name id isLocal position"),
            ("api.observe({}, function(f) f.| end)", "session components inventory players partyChanged partyDeltas quests timeOfDay"),
            ("api.observe({partyDeltas=true}, function(f) if f.partyDeltas then f.partyDeltas.left[1].| end end)", "name id isLocal"),
            ("api.observe({quests=true}, function(f) if f.quests and f.quests.tracked then f.quests.tracked.| end end)", "tag title active completed readyForTurnIn"),
            ("api.hud.|", "notify"),
        )
        for fragment, names in cases:
            missing = set(names.split()) - editor.probe(fragment)
            assert not missing, (fragment, sorted(missing))
        assert editor.probe("api.worldData.|") == {"open", "onReady", "array", "null"}
        assert editor.probe("api.players.|") == {"list"}
        assert editor.probe("api.quests.|") == {"snapshot", "wouldTalkProgress"}
        assert editor.probe('api.worldData.onReady("Camp", function(store) store:| end)') == {
            "read", "readMany", "readJson", "write", "writeJson", "update", "remove", "buffer"}
        definition = editor.probe("local f = api.inventory.sum|mary", "definition")
        assert any(hit.get("uri", hit.get("targetUri", "")).endswith("/gameplay.lua") for hit in definition or [])
        reflected = editor.probe("local bag = api.components.backpack(nil)\nif bag then bag:GetTotalWei|ght() end", "definition")
        assert any(hit.get("uri", hit.get("targetUri", "")).endswith("/VallhundGame.lua") for hit in reflected or [])
        hover = editor.probe("local notify = api.hud.not|ify", "hover")
        assert hover and all(word in str(hover["contents"]) for word in ("title", "message", "string"))
    finally:
        editor.close()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("server", type=Path, help="Path to lua-language-server or its Windows .exe")
    parser.add_argument("--kit", type=Path, help="Extract and test a Developer Kit ZIP instead of the source tree")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as directory:
        temp = Path(directory)
        kit = Path(__file__).resolve().parents[1]
        if args.kit:
            kit = temp / "Kit"
            with ZipFile(args.kit) as archive:
                archive.extractall(kit)
        mod = temp / "FernMod"
        mod.mkdir()
        (mod / ".luarc.json").write_text(json.dumps({
            "runtime.version": "Lua 5.4", "runtime.path": ["?.lua", "?/init.lua", "?/?.lua"],
            "workspace.library": [str(kit / "Developer/editor"), str(kit / "Binaries/Win64/ue4ss/Mods/shared")],
        }), encoding="utf-8")
        for name, root in (("Kit", kit), ("Separate mod", mod)):
            scratch = temp / (name + " server")
            scratch.mkdir()
            check(args.server.resolve(), root, scratch)
            print(name + " completion, definition and hover checks passed.")
