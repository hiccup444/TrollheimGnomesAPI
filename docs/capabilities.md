# API coverage

The table lists helpers supplied by the Trollheim kit. UE4SS also exposes engine reflection to native DLLs, so a C++ mod can call game functions directly with the matching UE4SS SDK.

| Task | Lua | C++ |
| --- | --- | --- |
| Wait for a playable gnome and detect travel or possession changes | `session`, `onPlayerReady`, `watchWorld`, `observe` | `Observer` with readiness and change flags, borrowed world/controller/pawn |
| Read local inventory, player names and positions, project the roster on the world map | Direct calls or an observer | Opt-in typed observer data, optional position and map coordinates |
| Find named components | On any supplied actor | Requested components on the local playable pawn |
| Inspect host authority | Observer or game state | Optional authority flag on a ready frame |
| Register settings and receive player edits | Schema and settings handle | `SettingsMod`, native page declarations and typed callbacks |
| Read another mod's schema or write a validated settings batch in code | `api.settings.list/describe/read/write` | Registration and incoming values only |
| Receive completed crafts and local backpack changes | `api.events.onCrafted`, `onInventoryChanged` | `events::Subscriptions` with typed callbacks. [Gameplay events](gameplay-events.md) |
| Store data with the host's world and restore a saved revision | `api.worldData.open` with Lua values or JSON | `world_data::Client` with JSON values. [World data](world-data.md) |
| Find assets, arbitrary actor components or world subsystems | `resolve`, `assets.blueprintClass`, `component`, `worldSubsystem` | Generated names and UE4SS reflection |
| Inspect station crafting, building mode, quest progress, Revel or time of day | Domain-specific helpers, including host-only clock pause | Generated names and UE4SS reflection |
| Own timers and hooks across travel | `scope`, hook cancellation and player-ready cleanup | Observer lifetime and `stop()`. Own other UE4SS subscriptions in your mod. |

## Where each feature lives

- **Public API.** Lua mods load `TrollheimAPI`. Native mods include the headers in `Developer/native/include/trollheim`. Both use the same readiness rules for the local player.
- **Gameplay.** Shared Lua modules own the game class names and runtime checks. `TrollheimRuntime` delivers gameplay samples to registered native DLLs. Each mod chooses its interval and which fields it consumes.
- **Settings.** The shared registry owns validation and persistence. `TrollheimModSettings` presents those settings using the game's menu widgets.
- **Reference.** The generated names, editor definitions and offline reference describe a captured game build. Use them when you need a method outside the supported helpers.

I keep setup, feature guides, runnable examples and generated reference separate so you can go straight from a task to its implementation. [Nautilus development resources](https://github.com/SubnauticaModding/Nautilus) | [Subnautica 2 UE4SS guide](https://gist.github.com/elliotttate/f10daaa59bd9cdc7f608ccd7a1767b2d)

[Guide contents](../README.md)
