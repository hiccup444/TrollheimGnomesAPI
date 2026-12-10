# Use the Lua API

Load the library with `local api = require("TrollheimAPI")`. Read or change live Unreal objects on the game thread. Get a fresh pawn after a respawn and a fresh world after travel.

For periodic work, use `api.observe` or `LoopInGameThreadWithDelay`. This keeps the callback and its Unreal objects on the game thread. A `LoopAsync` that queues `ExecuteInGameThread` on every tick can overlap other callbacks in the same mod's Lua state.

## Check runtime requirements

Call `api.checkRequirements(minimum, functions, properties)` before enabling a feature that depends on those members. It returns `true` on success or `nil, reason` on failure. The minimum uses three decimal components. A version-only check can run at startup. Run reflected checks on the game thread when the owning class is loaded. A path checks for an actual function or property, including inherited properties. Use a descriptor to check its type or signature.

```lua
local loaded, api = pcall(require, "TrollheimAPI")
if not loaded or type(api) ~= "table" or type(api.checkRequirements) ~= "function" then
    print("[PackReport] Install Trollheim API 1.0.0 or newer with runtime requirement checks.\n")
    return
end

ExecuteInGameThread(function()
    local ok, reason = api.checkRequirements("1.0.0",
        {"/Script/VallhundGame.OL_InventoryComponent:GetItemCountById"},
        {"/Script/VallhundGame.OL_InventoryComponent:InventoryList"})
    if not ok then
        print("[PackReport] " .. reason .. "\n")
        return
    end
    -- Register the backpack feature here.
end)
```

To pin a function signature, declare its ordered parameters and return value. The same call can also check a container's element type.

```lua
local api = require("TrollheimAPI")

ExecuteInGameThread(function()
    local bag = "/Script/VallhundGame.OL_InventoryComponent"
    local ok, reason = api.checkRequirements("1.0.0", {{
        path = bag .. ":AddEntryToIndex",
        parameters = {{name="Index", type="int32"}, {name="Entry", type="FOL_InventoryEntry"}},
        returns = {type="bool"},
        flags = 0x400,       -- FUNC_Native
        withoutFlags = 0x40  -- FUNC_Net
    }}, {{
        path = bag .. ":DefaultItems",
        type = "TArray<FOL_DefaultInventoryItem>"
    }})
    if not ok then
        print("[PackReport] " .. reason .. "\n")
        return
    end
    -- Enable the inventory feature here.
end)
```

- Omit `parameters` to accept any arguments. Use `{}` for exactly zero arguments. Arguments follow the function's declared order, including out and reference parameters. The list excludes the return value, Blueprint graph locals and fields inherited from a parent implementation. Use `returns="void"` to require no result, or a field descriptor for a result.
- Field descriptors accept `name`, `type`, `arrayDim`, `flags` and `withoutFlags`. All are optional. `arrayDim` checks a fixed-size Unreal array's dimension. A dynamic `TArray` has dimension 1 regardless of its current length.
- Use Unreal's exported C++ spelling for `type`. For example, `UOL_InventoryItemInstance*` requires that pointer type and `TArray<FOL_DefaultInventoryItem>` checks the inner type. The mismatch message includes the actual spelling. Two types with identical exported names in different packages cannot be distinguished by this check.
- Flags are bit masks. All bits in `flags` must be set and all bits in `withoutFlags` must be clear. Function descriptors use Unreal's `EFunctionFlags`. Fields, arguments and results use `EPropertyFlags`, such as `0x2` for a const parameter, `0x100` for an out parameter and `0x8000000` for a reference parameter.

An unloaded Blueprint can become available after entering a world. Check its requirements from the feature's player-ready callback. `api.referenceBuild` identifies the build used to generate the reference.

## Handle errors

Use `api.try(fn, ...)` when you want one calling convention across Lua services. On success it returns `true` followed by the original values, including a saved `false` or a missing key. If the service returns `nil, reason` or `false, reason`, the reason must be a string for `api.try` to treat it as a failure. A thrown error returns `false` followed by the error message as a string. For methods, pass the object as the first argument.

```lua
local ok, enabled = api.try(store.read, store, "enabled")
if not ok then
    print("[CampJournal] Could not read enabled: " .. enabled .. "\n")
elseif enabled == nil then
    enabled = true
end
```

With direct calls, use each service's documented result. A missing gameplay object during travel is normal. Settings and world-data calls can return a reason for failed reads or writes. Invalid arguments to low-level helpers can throw. In C++, storage and settings can throw; the HUD helper returns a boolean and fills an error string.

Gameplay observers and backpack, life and quest subscriptions skip unavailable samples and retry. An exception from your gameplay observer or event callback stops that subscription and is logged in `UE4SS.log`. World-data readiness callbacks have a separate lifecycle: a failed setup is logged and the watcher can run again when another world becomes ready. Keep cleanup functions safe to call when the old world is gone.

## Wait for the player

`api.session()` reports `awaiting_world`, `awaiting_controller`, `awaiting_player` or `ready`. A ready session gives you `world`, `controller` and the playable gnome in `pawn`.

For a HUD that follows the player between worlds, use `api.onPlayerReady(enter[, intervalMs])`. Return a cleanup function from `enter(session)` to release timers or cached state when the pawn, controller or world changes. Old objects can already be invalid inside cleanup. Call the returned stop function on the game thread to unsubscribe. The default interval is 500 ms. For changes to the viewport world alone, use `api.watchWorld(callback[, intervalMs])`. Its callback can receive `nil` during travel.

For a periodic HUD or party overlay, see [Observe gameplay](observing-gameplay.md).

## Find objects

| Call | What you get |
| --- | --- |
| `api.world([context])` | The viewport world, or the world for a supplied actor. Supply a context on a dedicated server. |
| `api.controller([world, index])`, `api.pawn(controller)` | A player controller (index 0 by default) and its currently possessed pawn. |
| `api.resolve(path)`, `api.isA(object, classPath)` | Look up a loaded object by full path or check its class and inheritance. |
| `api.assets.blueprintClass(assetPath)` | Load a Blueprint and get its generated class. Give the asset path including the object name, without the `_C` suffix. Loading can stall the game thread. |
| `api.component(actor, classPath)`, `api.worldSubsystem(world, classPath)` | The first matching component on an actor or the requested subsystem for that world. |

For known components, use `api.components.NAME(actor)`. The available names are `backpack`, `inventory`, `equipment`, `crafting`, `construction`, `upgrades`, `cooking`, `harvest`, `interaction`, `quests`, `dialogue`, `abilities`, `combatStatuses`, `destructibleHealth` and `movement`. A missing component returns `nil`.

## Inventory, crafting and building

| Call | Result |
| --- | --- |
| `api.inventory.summary(actor)` | A snapshot with `count`, `weight` and `full`, preferring the backpack. |
| `api.crafting.process(station)` | The station's current crafting process, if one exists. |
| `api.construction.mode(builder)` | The builder's current construction mode object, if active. |
| `api.quests.wouldTalkProgress(providerActor, world)` | Whether talking to this provider advances a quest. Returns `nil` for a missing provider or world. |
| `api.quests.snapshot(world)` | [Tracked quest](quests.md) with tag, title and replicated status when available. |
| `api.events.onLifeChanged(callback)` | Receives the local pawn and its previous and current alive flags. A replacement gnome starts a new baseline. |
| `api.events.onTrackedQuestChanged(callback)` | Subscribe to [journal changes](gameplay-events.md). The callback receives the previous and current snapshots. A cleared journal has no `current.tracked`. |

Subscribe with `local stop, reason = api.crafting.onCrafted(function(station, component) ... end)`. Singleplayer and the multiplayer host receive one notification per completed craft, including crafts started by guests. Guest mods should use `api.events.onInventoryChanged` for backpack updates and leave craft counting to the host. The runtime checks the queue on the game thread every 50 ms and skips components destroyed before delivery. Call `stop()` to unsubscribe and discard queued events. If registration fails, the result is `nil, reason`. A subscriber that falls behind by more than 1,024 events stops with a message in UE4SS.log. Other subscribers keep receiving events. [CraftObserver example](../Developer/examples/CraftObserver/Scripts/main.lua)

`api.hook(functionPath, callback[, postCallback])` returns an unsubscribe function or `nil, reason`. Use the full function path from the reference. For a Blueprint, register after its asset loads. Leave observer callbacks without a return value because UE4SS can use a return value to override the game's result.

## Players, maps and the host

```lua
for _, player in ipairs(api.players.list(session.world)) do
    local uv = player.position and api.map.project(session.world, player.position, session.controller)
    if uv then
        print(string.format("%s: %.3f, %.3f\n", player.name, uv.X, uv.Y))
    end
end
```

Use `player.id` to track a roster row across samples in the same world. Two players can share a display name. The ID can be absent while joining or if two states report the same ID. Clear cached IDs on world changes. A reconnect can assign a new ID.

`player.isLocal` is true for players on this machine, false for remote players and nil while local ownership is unknown. A player can stay on the roster while their pawn is out of range. In that case `position` is absent. Available positions are copied `{X, Y, Z}` values.

`api.map.manager(world)` and `api.map.project(world, location)` use the world's default map. Pass the player's controller as the last argument to either call to follow their active map. An empty map stack falls back to the world map. Projection returns `nil` while the selected map is generating.

Use `api.time.subsystem(world)` or `api.revel.subsystem(world)` to get those subsystems. On the host, `api.time.setPaused(world, true)` pauses the shared day clock and `false` resumes it. Check the returned `ok, reason` when calling it from a mod that can also run on clients.

Use `api.time.snapshot(world)` to read the replicated clock on either side of a multiplayer session. It returns `nil` until the clock starts. Multiply `fraction` by 24 for the in-game hour. Midnight is 0 and noon is 12. `daysPassed` starts at 0, and `dayLengthSeconds` is the duration of a full cycle at normal speed. The snapshot contains ordinary numbers you can retain after travel.

[Settings API](settings.md) | [Guide contents](../README.md)
