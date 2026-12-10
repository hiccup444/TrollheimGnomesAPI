# Developer Quickstart

Start with the **Developer Kit** ZIP and the Trollheim build of **UE4SS 4.0.0**. These instructions are for the Windows Steam game. Both paths run against the installed game. Unreal Editor is optional.

## Set up the game and workspace

1. Close the game. In Steam, right-click Trollheim, choose **Manage > Browse local files**, then open the inner `TrollheimGnomes` folder. You should see `Content` and `Binaries`.
2. Extract the Trollheim UE4SS package into the inner folder. Check for `Binaries/Win64/dwmapi.dll` and `Binaries/Win64/ue4ss/UE4SS.dll`. [Download UE4SS for TROLLHEIM GNOMES](https://www.nexusmods.com/trollheimgnomes/mods/3)
3. Extract the Developer Kit to a work folder such as `C:\TrollheimMods\Kit`. Keep `README.md`, `.luarc.json`, `Developer` and `Binaries` together.
4. Copy the kit's `Binaries` folder into the game's inner `TrollheimGnomes` folder. Let the folders merge. Under `Binaries/Win64/ue4ss/Mods`, check for `shared/TrollheimAPI`, `TrollheimRuntime` and `TrollheimModSettings`.
5. Start the game once. Check the modification time of `Binaries/Win64/ue4ss/UE4SS.log` and look for the two runtime mod names. Close the game before installing an example.

If an installed module fails to load and the Steam library path includes non-ASCII characters, see [Steam library paths with non-ASCII characters](installation.md#steam-library-paths-with-non-ascii-characters).

Open `Developer/Reference.html` from the kit and search for `GetItemCountById`. Select `OL_InventoryComponent` to see its game path. This lookup works offline for both languages.

![Offline kit reference showing the inventory component returned by GetItemCountById](images/kit-reference.png)

## Lua

1. Open the **kit root** as your editor workspace. In VS Code, install the **Lua** extension from LuaLS. The included `.luarc.json` selects Lua 5.4 and loads the Trollheim editor definitions. UE4SS supplies the interpreter.
2. Open `Developer/examples/PackReport/Scripts/main.lua`. Use Go to Definition on `api.inventory.summary` to check that the library resolves. If your mod already has its own workspace, add the two kit folders in [Set up Lua completion](reference.md#set-up-lua-completion).
3. Copy the whole `Developer/examples/PackReport` folder into the game's `ue4ss/Mods`. Start the game, enter a world, press **F7**, then search `UE4SS.log` for `[PackReport]`.
4. Keep your editable source in the workspace. Copy changed scripts to the installed mod folder before your next launch.

Continue with [Write your first Lua mod](first-mod.md).

## C++

To run the prebuilt example, copy `Developer/examples/NativePartyReport` to the game's `ue4ss/Mods`. Start Trollheim and enter a world. Search `UE4SS.log` for `[NativePartyReport] Player ready`. To compile your own DLL, set up the toolchain below.

1. In Visual Studio Installer, install **Visual Studio 2022 17.13 or newer** with **Desktop development with C++**, the x64 MSVC v143 toolset (14.43 or newer) and a Windows SDK. Install Git, CMake 3.31 and Rust 1.73 or newer with the Windows MSVC toolchain. [UE4SS v4.0.0 prerequisites](https://github.com/UE4SS-RE/RE-UE4SS/tree/v4.0.0#build-requirements)
2. Open **x64 Native Tools Command Prompt for VS 2022**. Run `cl`, `git --version`, `cmake --version`, `rustc --version` and `cargo --version`. Each should identify its installed tool.
3. Get the source access and the pinned checkout below. Then configure the kit from the same prompt.

### Get the Unreal submodule

UE4SS names its Unreal dependency **UEPseudo**. Git places it at `deps/first/Unreal` inside the UE4SS checkout. The Editor installation and the UE4SS release ZIP serve different purposes from this source dependency.

1. Sign in to your Epic Games account. Open **Account > Linked accounts**, select **GitHub**, sign in to the GitHub account you'll use for Git, and authorize Epic Games.
2. Accept the EpicGames organization invitation within seven days. While signed in to GitHub, check that you can open both the Unreal Engine repository and the UEPseudo repository. [Epic's account-linking instructions](https://www.unrealengine.com/ue-on-github) | [EpicGames/UnrealEngine](https://github.com/EpicGames/UnrealEngine) | [Re-UE4SS/UEPseudo](https://github.com/Re-UE4SS/UEPseudo)
3. In the developer prompt, run these commands. The final command uses HTTPS for the SSH URLs in UE4SS's submodule list. If Git asks you to sign in, use the same linked account.

```bat
git clone --branch v4.0.0 https://github.com/UE4SS-RE/RE-UE4SS.git C:\src\RE-UE4SS
git -C C:\src\RE-UE4SS -c url.https://github.com/.insteadOf=git@github.com: submodule update --init --recursive
git -C C:\src\RE-UE4SS submodule status --recursive
dir C:\src\RE-UE4SS\deps\first\Unreal\CMakeLists.txt
```

For an existing v4.0.0 checkout, start at the second command. A leading `-` in submodule status means uninitialized. A leading `+` means the checkout differs from the pinned revision. If Git reports **Repository not found**, check access to **UEPseudo** with the account Git is using, then rerun the update. The submodule update also retrieves the pinned `patternsleuth` dependency.

### Configure and verify the build

```bat
cd /d C:\TrollheimMods\Kit\Developer\native
cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -DUE4SS_SOURCE_DIR=C:/src/RE-UE4SS
cmake --build build --config Game__Shipping__Win64 --target NativePartyReport
cmake --install build --config Game__Shipping__Win64 --component PartyReport --prefix stage
```

Close the game. Copy `stage/Binaries` into the inner `TrollheimGnomes` folder and relaunch. Confirm the built DLL is at `Mods/NativePartyReport/dlls/main.dll` and check its log line again. For a new or existing DLL project, [link the kit to your own mod](cpp.md#link-the-kit-to-your-own-mod) and select the services you need.

[Guide contents](../README.md)
