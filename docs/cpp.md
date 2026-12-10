# Build a C++ mod

Start with [example.cpp](../Developer/native/example.cpp). It resolves game functions after Unreal initializes and writes the result to `UE4SS.log`. A native-only mod needs the Trollheim UE4SS loader. To put settings in the game menu, use the [C++ settings guide and working example](cpp-settings.md).

## Build and install the example

Follow the [Developer Quickstart](developer-quickstart.md) to install the compiler, link your Epic and GitHub accounts and fetch the pinned Unreal submodule. For a gameplay DLL that follows the player, start with [NativePartyReport](observing-gameplay.md).

From `Developer/native` in an x64 developer prompt, run these commands.

```shell
cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -DUE4SS_SOURCE_DIR=C:/src/RE-UE4SS
cmake --build build --config Game__Shipping__Win64 --target TrollheimNativeExample
cmake --install build --config Game__Shipping__Win64 --prefix stage
```

Copy `stage/Binaries` into the inner `TrollheimGnomes` folder. Start the game and search `UE4SS.log` for `[TrollheimNativeExample]`. For your own release, change the mod folder and example metadata. Keep the DLL at `Mods/YourMod/dlls/main.dll` and include `Mods/YourMod/enabled.txt`.

## Link the kit to your own mod

In your project's `CMakeLists.txt`, include the kit after your UE4SS target exists. Add the services you use directly to your DLL. For example, a mod that shows a message after a craft can use this setup.

```cmake
cmake_minimum_required(VERSION 3.23)
project(CampAlerts LANGUAGES CXX)

set(UE4SS_SOURCE_DIR "" CACHE PATH "UE4SS v4.0.0 source checkout")
set(TROLLHEIM_KIT_DIR "" CACHE PATH "Extracted Trollheim Developer Kit")
add_subdirectory("${UE4SS_SOURCE_DIR}" ue4ss EXCLUDE_FROM_ALL)
include("${TROLLHEIM_KIT_DIR}/Developer/native/TrollheimAPI.cmake")

add_library(CampAlerts SHARED main.cpp)
target_link_libraries(CampAlerts PRIVATE Trollheim::Events Trollheim::HUD)
set_target_properties(CampAlerts PROPERTIES OUTPUT_NAME main)
```

Point `TROLLHEIM_KIT_DIR` to the folder containing the kit's `README.md`. For a complete `main.cpp` using both services, see [NativeEventLogger](../Developer/native/event_logger.cpp). Change its mod ID to match your installed mod folder.

| Target | Use it for |
| --- | --- |
| `Trollheim::Names` | Generated class, function and property names. This header-only target can also be used without UE4SS. |
| `Trollheim::Gameplay` | Player readiness, inventory summaries, party membership and world time. [Gameplay observer](observing-gameplay.md) |
| `Trollheim::Events` | Completed crafts, local backpack edits and tracked quest changes. [Gameplay events](gameplay-events.md) |
| `Trollheim::HUD` | Local HUD notifications. [HUD notifications](hud-notifications.md) |
| `Trollheim::Settings` | Register a page in the Mods tab and read or update its values. Define `trollheim::settings::page()` once in your DLL. [C++ settings](cpp-settings.md) |
| `Trollheim::WorldData` | Read and write data that follows the host's world save. [Per-world data](world-data.md) |

Each service supplies its headers and implementation. Keep the service objects on your mod class and forward the UE4SS start and stop callbacks as shown in each service's guide. A mod using multiple services calls them from the same pair of callbacks. Package your own `dlls/main.dll` and `enabled.txt` and list the Trollheim API Runtime as a requirement for the gameplay services.

## Look up a reflected function

```cpp
using Inventory = trollheim::VallhundGame::type_OL_InventoryComponent;
auto* function = RC::Unreal::UObjectGlobals::StaticFindObject<RC::Unreal::UFunction*>(
    nullptr, nullptr, Inventory::fn_GetItemCountById);
```

Include the module header you need from [trollheim/generated](../Developer/native/include/trollheim/generated). Each type has a `path`. Members prefixed with `fn_` hold function paths, `delegate_` identifies delegate signatures, `field_` holds property names and `value_` gives enum values. Check lookup results before use. For offsets, parameter structs or direct field access, generate an SDK against your target build. [UE4SS SDK generator](https://github.com/UE4SS-RE/RE-UE4SS/blob/v4.0.0/docs/feature-overview/sdk-generator.md)

## Check the kit without the Unreal submodule

To check the generated names, gameplay event queue and world-data file handling before building a DLL, run these commands from `Developer/native`. This uses the extracted kit and the Windows C++ toolchain. The separate build directory keeps your mod build configuration intact.

```bat
cmake -S . -B build-checks -G "Visual Studio 17 2022" -A x64 -DTROLLHEIM_BUILD_MOD=OFF
cmake --build build-checks --config Release
ctest --test-dir build-checks -C Release --output-on-failure
```

## Rebuild the settings input helper

The runtime ships its Windows controller reader. If you're changing [menu_input.cpp](../Developer/native/menu_input.cpp), run the following from `Developer/native` in an x64 developer prompt and copy the resulting DLL to `Mods/TrollheimModSettings/Scripts`.

```shell
cl /nologo /O2 /MT /LD menu_input.cpp /link Xinput9_1_0.lib User32.lib /OUT:MenuInput.dll
```

## Check the installed API

Link `Trollheim::Requirements`, include `<trollheim/requirements.hpp>` and keep a `trollheim::requirements::Client requirements` in your mod. Forward the UE4SS Lua-start and Lua-stop callbacks to `requirements.attach(name, main)` and `requirements.detach(name, main)` as in the [HUD client example](hud-notifications.md). Call the client from the game thread before starting the feature. The lists and version rules match the [Lua requirement check](lua-api.md#check-runtime-requirements).

```cpp
std::string reason;
if (!requirements.check("1.0.0",
        {"/Script/VallhundGame.OL_InventoryComponent:GetItemCountById"},
        {"/Script/VallhundGame.OL_InventoryComponent:InventoryList"}, reason)) {
    // Log reason and leave the inventory feature disabled.
    return;
}
```

For typed checks, pass descriptors to `check_signatures`. An omitted parameter list accepts any arguments. An empty vector requires zero arguments. Set `returns_void` to require no result. Function masks and field masks follow the [same rules as Lua](lua-api.md#check-runtime-requirements).

```cpp
using namespace trollheim::requirements;
Function add{
    .path = "/Script/VallhundGame.OL_InventoryComponent:AddEntryToIndex",
    .parameters = std::vector<Field>{{.type="int32", .name="Index"}, {.type="FOL_InventoryEntry", .name="Entry"}},
    .returns = Field{.type="bool"},
    .flags = 0x400,
    .without_flags = 0x40
};
Property defaults{"/Script/VallhundGame.OL_InventoryComponent:DefaultItems",
                  {.type="TArray<FOL_DefaultInventoryItem>", .array_dim=1}};
std::string reason;
if (!requirements.check_signatures("1.0.0", {add}, {defaults}, reason)) {
    // Report reason before installing hooks for this feature.
    return;
}
```

[Guide contents](../README.md)
