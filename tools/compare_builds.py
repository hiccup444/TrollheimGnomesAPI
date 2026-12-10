"""Report changed game declarations between two generated reference.json files."""
import argparse
import json
from pathlib import Path


def declarations(data):
    records = {}
    for entry in data["types"]:
        path = entry["path"]
        records["type " + path] = (entry["kind"], entry.get("base"))
        for name, value in entry["fields"]:
            records["field " + path + ":" + name] = value
        for fn in entry["functions"]:
            records["function " + path + ":" + fn["name"]] = (fn.get("params"), fn.get("frameFields"), fn.get("returns"), fn["delegate"])
        for name, value in entry.get("values", []):
            records["enum " + path + ":" + name] = value
    return records


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("old", type=Path)
    parser.add_argument("new", type=Path)
    args = parser.parse_args()
    old, new = [json.loads(p.read_text(encoding="utf-8")) for p in (args.old, args.new)]
    if old["schema"] != new["schema"]:
        parser.error("Different reference schemas")
    print(f"Comparing Steam builds {old['steamBuild']} and {new['steamBuild']}")
    before, after = declarations(old), declarations(new)
    for key in sorted(before.keys() | after.keys()):
        if key not in before:
            print("+", key)
        elif key not in after:
            print("-", key)
        elif before[key] != after[key]:
            print("~", key, json.dumps(before[key]), "->", json.dumps(after[key]))


if __name__ == "__main__":
    main()

