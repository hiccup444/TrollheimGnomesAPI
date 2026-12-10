# Install the Trollheim API

1. Close Trollheim and download the game-specific UE4SS 4.0.0 package. [UE4SS for TROLLHEIM GNOMES on Nexus Mods](https://www.nexusmods.com/trollheimgnomes/mods/3)
2. In Steam, right-click Trollheim and choose **Manage > Browse local files**.
3. Open the inner `TrollheimGnomes` folder, where you see `Binaries` and `Content`.
4. Extract the UE4SS ZIP here if you have not already installed it. The inner game folder should now contain `Binaries/Win64/dwmapi.dll` and `Binaries/Win64/ue4ss/UE4SS.dll`.
5. Extract the **Trollheim API Runtime** ZIP into the same inner game folder and merge the `Binaries` folders. If you're using the Developer Kit, copy its `Binaries` folder here instead.

Under `Binaries/Win64/ue4ss/Mods`, look for `shared/TrollheimAPI/TrollheimAPI.lua`, `TrollheimModSettings/enabled.txt` and `TrollheimRuntime/enabled.txt`. Keep `CraftEvents.dll` and `WorldData.dll` in `TrollheimRuntime/Scripts`. Mods use those files for gameplay notifications and world saves.

## Change a mod's settings

Install a mod that registers settings, then open **Settings > Mods**. Each section shows the mod's title and its internal ID in parentheses. Click a checkbox, click the arrows beside a choice, or drag a slider. Edits save automatically on this PC.

With an XInput controller, press **View** (Back on Xbox 360) while Settings is open to switch to Mods. Use the D-pad or left stick up and down to select a setting, and left and right to change it. **A** toggles a checkbox. **B** or **View** returns to the previous tab.

## Troubleshooting and removal

If the tab is missing, check that a mod with settings is enabled. Look in `Binaries/Win64/ue4ss/UE4SS.log` for its name and `TrollheimModSettings`. If you see `module 'TrollheimAPI' not found`, check the extraction path in step 3.

To uninstall, close the game and remove `Mods/TrollheimRuntime`, `Mods/TrollheimModSettings` and `Mods/shared/TrollheimAPI` from the UE4SS folder. Mods that require the API also need to be removed or disabled. Each mod keeps its own saved settings in its mod folder.
