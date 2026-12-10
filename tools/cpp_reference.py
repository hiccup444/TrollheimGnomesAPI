"""Generate C++17 reflection names from the same capture used by the Lua editor."""
import collections
import hashlib
import re


def identifier(name):
    return re.sub(r"[^A-Za-z0-9]+", "_", name).strip("_") or "unnamed"


def identifiers(entries):
    grouped = collections.defaultdict(list)
    for key, label in entries:
        grouped[identifier(label)].append(key)
    names = {}
    for label, keys in grouped.items():
        for key in keys:
            suffix = "" if len(keys) == 1 else "_" + hashlib.sha256(key.encode()).hexdigest()[:12]
            names[key] = label + suffix
    if len(set(names.values())) != len(names):
        raise ValueError("Duplicate C++ identifiers")
    return names


def literal(value):
    parts = []
    for char in value:
        if char in {'"', '\\'}:
            parts.append('\\' + char)
        elif 32 <= ord(char) < 127:
            parts.append(char)
        elif ord(char) < 32:
            parts.append('\\%03o' % ord(char))
        else:
            parts.append(('\\u%04x' if ord(char) <= 65535 else '\\U%08x') % ord(char))
    return 'L"' + ''.join(parts) + '"'


def write_cpp(types, build, output):
    output.mkdir(parents=True, exist_ok=True)
    modules = collections.defaultdict(list)
    for item in types:
        path = item["path"]
        module = "Game" if path.startswith("/Game/") else path.split(".", 1)[0].split("/")[-1]
        modules[module].append(item)
    for module, items in modules.items():
        names = identifiers((i["path"], i["path"].rsplit(".", 1)[-1]) for i in items)
        lines = ["#pragma once", "", f"// Captured from Trollheim Steam build {build}.",
                 f"namespace trollheim::{identifier(module)}", "{"]
        for item in items:
            path = item["path"]
            lines.extend([f"struct type_{names[path]}", "{",
                          f"    inline static constexpr wchar_t path[] = {literal(path)};"])
            methods = identifiers((f["name"], f["name"]) for f in item["functions"])
            for fn in item["functions"]:
                name = fn["name"]
                prefix = "delegate" if fn["delegate"] else "fn"
                lines.append(f"    inline static constexpr wchar_t {prefix}_{methods[name]}[] = {literal(path + ':' + name)};")
            fields = identifiers((name, name) for name, _ in item["fields"])
            for field, ident in fields.items():
                lines.append(f"    inline static constexpr wchar_t field_{ident}[] = {literal(field)};")
            values = item.get("values", [])
            enums = identifiers((name, name.split("::")[-1]) for name, _ in values)
            for name, value in values:
                lines.append(f"    inline static constexpr auto value_{enums[name]} = {value};")
            lines.extend(["};", ""])
        lines.extend(["}", ""])
        (output / (identifier(module) + ".hpp")).write_text("\n".join(lines), encoding="ascii")
    includes = [f"#include <trollheim/generated/{identifier(module)}.hpp>" for module in sorted(modules)]
    (output / "all.hpp").write_text("#pragma once\n" + "\n".join(includes) + "\n", encoding="ascii")
