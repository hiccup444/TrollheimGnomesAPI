"""Package the shared runtime and offline developer kit."""
from pathlib import Path
import re
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parents[1]
API_MODULE = ROOT / "Binaries/Win64/ue4ss/Mods/shared/TrollheimAPI/TrollheimAPI.lua"
VERSION = re.search(r'^api\.version = "(\d+\.\d+\.\d+)"$', API_MODULE.read_text(encoding="utf-8"), re.MULTILINE)[1]
TEXT = {".cmake", ".cpp", ".hpp", ".html", ".json", ".lua", ".md", ".py", ".txt"}


def guide_files(readme):
    links = re.findall(r"\]\((docs/[\w-]+\.md)(?:#[\w-]+)?\)", readme.read_text(encoding="utf-8"))
    pages = {ROOT / link for link in links}
    if ROOT / "docs/installation.md" not in pages:
        raise ValueError("The guide index must link the runtime installation instructions")
    images = set()
    for page in pages:
        for image in re.findall(r"!\[[^\]]*\]\((images/[\w.-]+)\)", page.read_text(encoding="utf-8")):
            images.add(page.parent / image)
    return pages | images


def package(label, paths, readme, base=ROOT):
    target = ROOT / "dist" / f"Trollheim-API-{label}-{VERSION}.zip"
    target.parent.mkdir(exist_ok=True)
    entries = [("README.md", readme)]
    for image in re.findall(r"!\[[^\]]*\]\((images/[\w.-]+)\)", readme.read_text(encoding="utf-8")):
        entries.append((image, readme.parent / image))
    entries.extend(sorted((path.relative_to(base).as_posix(), path) for path in paths))
    with tempfile.NamedTemporaryFile(dir=target.parent, suffix=".tmp", delete=False) as handle:
        temp = Path(handle.name)
    try:
        with zipfile.ZipFile(temp, "w") as archive:
            for name, path in entries:
                data = path.read_bytes()
                if path.suffix in TEXT or path.name == "LICENSE":
                    data = data.replace(b"\r\n", b"\n")
                entry = zipfile.ZipInfo(name)
                entry.create_system = 3
                entry.external_attr = 0o100644 << 16
                archive.writestr(entry, data, compress_type=zipfile.ZIP_DEFLATED, compresslevel=9)
        with zipfile.ZipFile(temp) as archive:
            if archive.testzip() is not None:
                raise RuntimeError("Archive integrity check failed")
        temp.replace(target)
    finally:
        temp.unlink(missing_ok=True)
    print(target.name, target.stat().st_size, "bytes")


if __name__ == "__main__":
    mods = ROOT / "Binaries/Win64/ue4ss/Mods"
    runtime = [
        ROOT / "LICENSE",
        *mods.rglob("*.lua"),
        *mods.rglob("enabled.txt"),
        mods / "TrollheimModSettings/Scripts/MenuInput.dll",
        mods / "TrollheimRuntime/Scripts/CraftEvents.dll",
        mods / "TrollheimRuntime/Scripts/ReflectedTypes.dll",
        mods / "TrollheimRuntime/Scripts/WorldData.dll",
    ]
    kit = ROOT / "Developer"
    developer = [kit / name for name in ("API.txt", "reference.json", "Reference.html")]
    for pattern in ("examples/**/main.lua", "examples/**/enabled.txt", "examples/*/dlls/main.dll", "editor/*.lua",
                    "native/include/**/*.hpp", "native/tests/*.cpp", "native/*.cpp", "native/*.hpp"):
        developer.extend(kit.glob(pattern))
    developer.extend(kit / "native" / name for name in ("CMakeLists.txt", "TrollheimAPI.cmake", "README.txt", "enabled.txt"))
    tools = [p for p in (ROOT / "tools").iterdir() if p.suffix in {".py", ".lua", ".html"} and p.is_file()]
    package("Runtime", runtime, ROOT / "docs/installation.md")
    readme = ROOT / "README.md"
    package("Developer-Kit", [*runtime, ROOT / ".luarc.json", *developer, *tools, *guide_files(readme)], readme)
