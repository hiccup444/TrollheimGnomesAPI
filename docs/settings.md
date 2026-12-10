# Add settings to the Mods tab

For a native DLL, see [Register settings from C++](cpp-settings.md).

For a Lua mod, call `api.settings.register` once in your mod's `Scripts/main.lua`. Use the installed mod folder name as the ID and your published mod title as the label. The API builds the rows, handles mouse and controller input and saves edits. Your mod reads the values when applying them.

Mod IDs use up to 64 ASCII characters. Start with a letter and use letters, digits, underscores or hyphens after it. IDs are case-insensitive across the API. The menu shows the spelling from registration. Setting keys and choice IDs keep their case.

Settings pages are shared between installed mods. A mod that knows a page ID can read its values or submit changes through the settings API. [Mod trust](installation.md#mod-trust)

## Register a page

For a mod installed in `Mods/TrailMarkers`, this creates the section **Trail Markers (TrailMarkers)**.

```lua
local api = require("TrollheimAPI")

local prefs = api.settings.register("TrailMarkers", {
    Visible = {
        kind = "boolean", label = "Show markers", default = true, order = 1
    },
    Style = {
        kind = "choice", label = "Marker style", options = {"Compass", "Dot", "Ring"},
        labels = {Compass = "Compass pointer", Dot = "Small dot"},
        default = "Compass", order = 2
    },
    Scale = {
        kind = "float", label = "Marker scale", min = 0.5, max = 2.0,
        step = 0.05, default = 1.0, suffix = "x", order = 3
    },
    Distance = {
        kind = "integer", label = "Marker range", min = 25, max = 500,
        step = 25, default = 100, suffix = " m", order = 4
    }
}, {label = "Trail Markers"})

ModRef.OnUnload = function() prefs:unregister() end
```

Read `prefs:get("Visible")` before drawing markers and `prefs:get("Scale")` when updating their size. Reading at the point of use picks up menu edits while the game is running.

## Choose a control

| Kind | Native control | Required fields beyond `kind` |
| --- | --- | --- |
| `boolean` | Checkbox | `default` is `true` or `false`. |
| `choice` | Left/right arrows with the selected option between them | `options` is a nonempty ordered list of unique IDs. `default` is one of those strings. |
| `integer` | Slider | Integer `min`, `max` and `default`. Optional positive integer `step` defaults to 1. |
| `float` | Slider | Finite numeric `min`, `max`, `default` and a positive finite `step`. |

Both bounds are inclusive. Steps start at `min`. For a float with `min = 0`, `max = 1` and `step = 0.3`, the stops are 0, 0.3, 0.6, 0.9 and 1. The console, INI and Lua setters accept any in-range value of the declared type. For example, a script can set 0.45 and the next right press advances to 0.6.

Mod IDs, keys and choice IDs start with an ASCII letter and can contain letters, digits, underscores and hyphens. For a choice, list the IDs in menu order under `options`. Add a `labels` table to give any of those IDs a display name. Each label must be nonempty, single-line UTF-8 text. Spaces and punctuation are preserved. An option without a label displays its ID. In the example, players see **Compass pointer**, **Small dot** and **Ring**. Selecting **Small dot** saves `Style=Dot` and returns `"Dot"` from `prefs:get("Style")`. You can change its display name later and keep the saved selection.

Use the row's `label` for the setting name. Rows with an integer `order` appear first, lowest first. Ties and remaining rows sort by key. For a numeric row, `suffix` adds text after the value. Include a leading space if you want one before the unit.

## Read and write values

| Call | Result |
| --- | --- |
| `prefs:get(key)` | Current value of a key in your schema. |
| `prefs:set(key, value)` | Validate and save one setting. |
| `prefs:setMany({Scale = 1.25, Visible = true})` | Validate and save a group together. |
| `api.settings.list()` | Registered pages, each with an `id`, display `label` and registration `generation`. A replacement page has a new generation. |
| `api.settings.catalogRevision()` | Increases when a page is registered, replaced or removed. Use it to refresh a cached list of pages or schemas. |
| `api.settings.describe(modId)` | Ordered schema rows, or `nil` before registration. Numeric rows include bounds and step. Choice rows include ordered `options` and a `labels` table. Use `row.labels[id] or id` to display an option. |
| `api.settings.revision(modId)` | Increases when the page is registered, removed or a write changes one or more values. Returns zero for a mod that has never registered. |
| `prefs:isRegistered()` | Whether this handle still owns the live page for its mod ID. |
| `prefs:unregister()` | Remove this handle's page and keep the INI file. Safe to call again after a reload. |
| `api.settings.read(modId, key)` | Current value across UE4SS Lua states, or `nil` for an unpublished key. |
| `api.settings.write(modId, changes)` | Submit a group of edits from another mod. |

Make writes on the game thread. Each setter returns `true` on success or `false, reason` if validation or saving fails. A failed group leaves the previous values in place.

Use a unique installed mod folder ID. A fresh Lua state registering the same ID takes over the page. The old handle then returns `nil` from `get` and rejects writes. To remove the page when disabling your Lua mod, call `prefs:unregister()` in your `ModRef.OnUnload` callback. Native settings pages close with their settings bridge.

## Console and saved settings

In an enabled Unreal console, use `tg.TrailMarkers` to list the settings, `tg.TrailMarkers Scale` to read one and `tg.TrailMarkers Scale 1.25` to change it.

By default, edits save in `Mods/TrailMarkers/TrollheimSettings.ini`, one `key=value` per line. To reuse an existing INI, pass `{label = "Trail Markers", file = "settings.ini"}` as the third argument. Use a basename in the mod folder. Missing or invalid values use the schema defaults. Edit the file with the game closed. The previous file is kept as `.bak` after a successful replacement.

[Guide contents](../README.md)
