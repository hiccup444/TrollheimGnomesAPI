# Add a C++ mod to Settings > Mods

I included **Native Trail Markers** as a small UE4SS mod you can run or use as a template. Its DLL registers four controls and writes the values it receives to `UE4SS.log`. Your own mod can apply those values to gameplay in the same callback.

## Run the example

1. [Install the Trollheim API Runtime](installation.md).
2. From the Developer Kit, copy [NativeTrailMarkers](../Developer/examples/NativeTrailMarkers) to `Binaries/Win64/ue4ss/Mods`. It contains `enabled.txt` and `dlls/main.dll`.
3. Start the game and open **Settings > Mods > Native Trail Markers (NativeTrailMarkers)**. Change **Marker style** to **Dot** and adjust **Marker scale**.
4. Search `Binaries/Win64/ue4ss/UE4SS.log` for `[NativeTrailMarkers]`. The DLL logs the selected style and scale. Restart the game to see it receive the saved values at startup.

![Trollheim Mods tab showing the four Native Trail Markers controls and the minimap section](images/settings-in-game.png)

## Register your DLL

Derive your UE4SS mod from `trollheim::settings::SettingsMod` and pass the installed folder name to its constructor. This registers your page when Trollheim opens the settings service at startup. Ship the usual `dlls/main.dll` and `enabled.txt`. The API Runtime supplies the menu integration.

```cpp
#include <trollheim/settings_start.hpp>

class NativeTrailMarkers final : public trollheim::settings::SettingsMod {
public:
    NativeTrailMarkers() : SettingsMod("NativeTrailMarkers") {
        ModName = STR("NativeTrailMarkers");
    }
};

extern "C" __declspec(dllexport) RC::CppUserModBase* start_mod() {
    return new NativeTrailMarkers();
}

extern "C" __declspec(dllexport) void uninstall_mod(RC::CppUserModBase* mod) {
    trollheim::settings::SettingsMod::uninstall(mod);
}
```

Use the supplied `uninstall` helper so the runtime stops delivering settings before your mod instance is destroyed. Close the game when adding, removing or replacing native DLLs.

## Define the rows and apply edits

Define `trollheim::settings::page()` in one source file. Each row has a stable key, a display label, a control and an optional unit suffix. Rows appear in declaration order. Here is a two-row version you can drop into the mod above.

```cpp
#include <trollheim/settings.hpp>

namespace trollheim::settings {
namespace {
bool visible = true;
double scale = 1.0;

void apply(const std::string& key, const Value& value) {
    if (key == "Visible") visible = std::get<bool>(value);
    else if (key == "Scale") scale = std::get<double>(value);
}
}

const Page& page() {
    static const Page p{"Native Trail Markers", {
        {"Visible", "Show markers", Toggle{true}},
        {"Scale", "Marker scale", Float{1.0, 0.5, 2.0, 0.05}, "x"}
    }, apply};
    return p;
}
}
```

| Control declaration | Value received by C++ | Menu control |
| --- | --- | --- |
| `Toggle{true}` | `bool` | Checkbox |
| `Choice{"Compass", {"Compass", "Dot", "Ring"}}` | `std::string` | Left/right selector |
| `Integer{100, 25, 500, 25}` | `std::int64_t` | Stepped slider |
| `Float{1.0, 0.5, 2.0, 0.05}` | `double` | Fractional slider |

Numeric arguments are **default, minimum, maximum, step**, in that order. The same [bounds, choice ID and persistence rules](settings.md) apply to Lua and C++. To reuse an existing INI in your mod folder, supply its basename as the fourth `Page` field after `apply`.

The callback receives each initial value on the game thread, including `false` and values restored from disk. It then receives changes after a successful save from the menu, console or another mod. Edits within the same 100 ms update can arrive as one final value per key. Copy any value you need to keep. The initial callback can run in the main menu before a world or player exists.

Write the callback so it can apply the same value again. If it throws, the runtime retries that setting after two, four and eight update ticks. After the third retry it logs the failure and waits for the setting to change. Other settings continue to receive edits.

## Build and ship

The complete example has a [UE4SS entry point](../Developer/native/trail_mod.cpp) and a [four-control settings page](../Developer/native/trail_settings.cpp). Configure the kit's CMake project using the [C++ toolchain instructions](cpp.md). Then run these commands from `Developer/native`.

```shell
cmake --build build --config Game__Shipping__Win64 --target NativeTrailMarkers
cmake --install build --config Game__Shipping__Win64 --component TrailMarkers --prefix stage
```

For an existing UE4SS project, add [settings_adapter.cpp](../Developer/native/settings_adapter.cpp) to your DLL target, add `Developer/native/include` to its include paths and link the target to `UE4SS`. The adapter exports the schema and value callbacks. Put your DLL in `Mods/YourMod/dlls/main.dll` and list the Trollheim API Runtime as a requirement.

[Guide contents](../README.md)
