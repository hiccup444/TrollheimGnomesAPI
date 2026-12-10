"""Index declarations in a UE4SS 4.0 object dump. Never retain process addresses."""
import argparse
import collections
import hashlib
import json
from pathlib import Path
import re
from cpp_reference import write_cpp

ROOT = Path(__file__).resolve().parents[1]
ROW = re.compile(r"^\[([0-9A-Fa-f]+)\] (\S+) (.+?) \[")
TAG = re.compile(r"\[(\w+): ([^]]+)\]")
ENUM_VALUE = re.compile(r"^\[0+\] (.*?) \[n: [^]]+\] \[v: (-?\d+)\]")
STRUCT = {"ASStruct", "ScriptStruct", "UserDefinedStruct"}
ENUM = {"Enum", "UserDefinedEnum"}
GAME_MODULES = {"Angelscript", "VallhundGame", "SaltyQuestEditorRuntime"}
KEYWORDS = set("and break do else elseif end false for function goto if in local nil not or repeat return then true until while".split())


def category(kind):
    if kind in ENUM:
        return "enum"
    if kind in STRUCT:
        return "struct"
    if kind in {"Class", "ASClass"} or kind.endswith("GeneratedClass"):
        return "class"


def included(path):
    if path.startswith("/Game/"):
        return True
    module = path.split(".", 1)[0].removeprefix("/Script/")
    return path.startswith("/Script/") and (module in GAME_MODULES or module.startswith("OL"))


def parse(dump):
    rows, records, enumerators = {}, [], collections.defaultdict(list)
    last_enum = None
    with dump.open(encoding="utf-8-sig") as stream:
        for line in stream:
            match = ENUM_VALUE.match(line)
            if match and last_enum:
                enumerators[last_enum].append([match[1], int(match[2])])
                continue
            match = ROW.match(line)
            if not match:
                continue
            addr, kind, path = match.groups()
            last_enum = addr if kind in ENUM else None
            if not (category(kind) or kind.endswith("Property") or "Function" in kind):
                continue
            tags = dict(TAG.findall(line))
            rows[addr] = (kind, path, tags)
            records.append((addr, kind, path, tags))

    def ref(tags, key):
        record = rows.get(tags.get(key))
        return record[1] if record else None

    def prop_type(addr, depth=0):
        if depth > 8 or addr not in rows:
            return "unknown"
        kind, _, tags = rows[addr]
        kind = kind.removesuffix("Property")
        if kind == "Array":
            return "Array<" + prop_type(tags.get("ai"), depth+1) + ">"
        if kind == "Map":
            return "Map<" + ", ".join(prop_type(tags.get(k), depth+1) for k in ("kp", "vp")) + ">"
        for key in ("mc", "pc", "ss", "em", "df", "ic"):
            target = ref(tags, key)
            if target:
                return kind + "<" + target + ">"
        return kind

    owners, functions = {}, {}
    for addr, kind, path, tags in records:
        cat = category(kind)
        if cat and included(path) and ":" not in path:
            item = {"path": path, "kind": cat, "fields": [], "functions": []}
            if base := ref(tags, "sps"):
                item["base"] = base
            if cat == "enum":
                item["values"] = enumerators[addr]
            owners[addr] = item
        elif (kind == "Function" or kind.startswith("ASFunction") or kind.endswith("DelegateFunction")) and included(path):
            functions[addr] = {"name": path.rsplit(":", 1)[-1], "params": [], "delegate": "DelegateFunction" in kind}
    for addr, kind, path, tags in records:
        if addr in functions and tags.get("or") in owners:
            owners[tags["or"]]["functions"].append(functions[addr])
        elif kind.endswith("Property") and (owner := tags.get("owr")) and (owner in functions or owner in owners):
            name = path.rsplit(":", 1)[-1]
            value = prop_type(addr)
            if owner in functions:
                if name == "ReturnValue":
                    functions[owner]["returns"] = value
                else:
                    functions[owner]["params"].append([name, value])
            else:
                owners[owner]["fields"].append([name, value])
    for item in owners.values():
        if item["path"].startswith("/Game/"):
            # UE4SS's text dump omits CPF_Parm. Compiled Blueprints also declare frame locals.
            for fn in item["functions"]:
                fn["frameFields"] = fn.pop("params")
        item["fields"].sort()
        item["functions"].sort(key=lambda fn: fn["name"])
    return sorted(owners.values(), key=lambda item: item["path"])


def identifier(name):
    return re.fullmatch(r"[A-Za-z_]\w*", name, re.ASCII) and name not in KEYWORDS


def write_editor(types, output):
    names = {}
    assigned = set()
    for item in types:
        path = item["path"]
        # Use the full package path to disambiguate repeated Blueprint asset names.
        name = "TG." + re.sub(r"[^A-Za-z0-9_]", "_", path.strip("/"))
        if name in assigned:
            name += "_" + hashlib.sha1(path.encode()).hexdigest()[:10]
        assigned.add(name)
        names[path] = name

    def lua_type(value):
        number = {"Float", "Double"}
        integer = {"Int", "UInt32", "Int64", "UInt64", "UInt16", "Int16", "Int8", "Byte"}
        if value in number:
            return "number"
        if value in integer or value.startswith("Enum<"):
            return "integer"
        if value == "Bool":
            return "boolean"
        if value == "Str":
            return "string"
        m = re.fullmatch(r"(Object|Struct)<([^<>]+)>", value)
        if m and m[2] in names:
            return names[m[2]]
        return "any"

    groups = collections.defaultdict(list)
    for item in types:
        path = item["path"]
        group = path.split("/")[1] if path.startswith("/Game/") else path[8:].split(".")[0]
        lines = groups[group]
        lines.append("do")
        lines.append("--- " + path)
        tag = "---@class " + names[path]
        if base := names.get(item.get("base")):
            tag += ": " + base
        lines.append(tag)
        for label, _ in item.get("values", []):
            short = label.rsplit("::", 1)[-1]
            if identifier(short):
                lines.append("---@field " + short + " integer")
        for field, value in item["fields"]:
            if identifier(field):
                lines.append("---@field " + field + " " + lua_type(value))
        for fn in item["functions"]:
            if not identifier(fn["name"]) or fn["delegate"]:
                continue
            args = ["self: " + names[path]]
            if "frameFields" in fn:
                args.append("...: any")
            for index, (name, value) in enumerate(fn.get("params", [])):
                arg = name if identifier(name) and name != "self" else "arg" + str(index+1)
                args.append(arg + ": " + lua_type(value))
            signature = "fun(" + ", ".join(args) + ")"
            if value := fn.get("returns"):
                signature += ": " + lua_type(value)
            lines.append("---@field " + fn["name"] + " " + signature)
        lines.extend(["local declaration = {}", "end", ""])
    output.mkdir(parents=True, exist_ok=True)
    for name, lines in groups.items():
        # Separate scopes avoid Lua's limit on active locals in a chunk.
        content = "\n".join(lines)
        (output / (name + ".lua")).write_text("---@meta\n" + content, encoding="utf-8")


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("dumps", type=Path, nargs="+", metavar="dump", help="One or more captures from the same game build")
    cli.add_argument("--build", required=True, type=int)
    cli.add_argument("--out", type=Path, default=ROOT / "Developer")
    args = cli.parse_args()
    declarations = {}
    for dump in args.dumps:
        capture = parse(dump)
        if not any(t["path"] == "/Script/VallhundGame.VallhundGameState" for t in capture):
            cli.error(f"No Trollheim game-state declaration in {dump.name}. Check the game and capture format.")
        for t in capture:
            path = t["path"]
            if declarations.setdefault(path, t) != t:
                cli.error(f"Conflicting declaration for {path} in {dump.name}. Use captures from the same build.")
    types = [declarations[path] for path in sorted(declarations)]
    data = {"schema": 1, "steamBuild": args.build, "loader": "UE4SS 4.0", "types": types}
    target = args.out
    target.mkdir(parents=True, exist_ok=True)
    payload = json.dumps(data, separators=(",", ":"), ensure_ascii=True)
    (target / "reference.json").write_text(payload, encoding="utf-8")
    template = (ROOT / "tools" / "reference.html").read_text(encoding="utf-8")
    (target / "Reference.html").write_text(template.replace("/*CATALOG*/null", payload.replace("<", r"\u003c")), encoding="utf-8")
    write_editor(types, target / "editor")
    write_cpp(types, args.build, target / "native/include/trollheim/generated")
    print(f"{len(types)} types, {sum(len(i['functions']) for i in types)} functions/delegates, {sum(len(i['fields']) for i in types)} fields")


if __name__ == "__main__":
    main()

