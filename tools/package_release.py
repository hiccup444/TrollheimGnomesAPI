"""Package the shared runtime and offline developer kit."""
from pathlib import Path
import re
import zipfile

ROOT = Path(__file__).resolve().parents[1]
API_MODULE = ROOT / "Binaries/Win64/ue4ss/Mods/shared/TrollheimAPI/TrollheimAPI.lua"
VERSION = re.search(r'^api\.version = "(\d+\.\d+\.\d+)"$', API_MODULE.read_text(encoding="utf-8"), re.MULTILINE)[1]


def package(label, paths, readme, base=ROOT):
    target = ROOT / "dist" / f"Trollheim-API-{label}-{VERSION}.zip"
    target.parent.mkdir(exist_ok=True)
    temp = target.with_suffix(".tmp")
    with zipfile.ZipFile(temp, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        archive.write(readme, "README.md")
        for path in sorted(paths):
            archive.write(path, path.relative_to(base))
    with zipfile.ZipFile(temp) as archive:
        if archive.testzip() is not None:
            raise RuntimeError("Archive integrity check failed")
    temp.replace(target)
    print(target.name, target.stat().st_size, "bytes")


if __name__ == "__main__":
    mods = ROOT / "Binaries/Win64/ue4ss/Mods"
    runtime = [
        *mods.rglob("*.lua"),
        *mods.rglob("enabled.txt"),
        mods / "TrollheimModSettings/Scripts/MenuInput.dll",
        mods / "TrollheimRuntime/Scripts/CraftEvents.dll",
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
    images = [p for p in (ROOT / "docs/images").iterdir() if p.suffix in {".jpg", ".gif", ".png"} and p.is_file()]
    package("Developer-Kit", [*runtime, ROOT / ".luarc.json", *developer, *tools, *ROOT.glob("docs/**/*.md"), *images], ROOT / "README.md")
