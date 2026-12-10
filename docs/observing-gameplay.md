# Observe gameplay

Use an observer for a HUD, party display or other feature that follows the local player. The runtime samples on the game thread at the interval you choose. A world or controller can exist at the title screen. Wait for the `ready` phase before using the gnome.

## Lua

```lua
local api = require("TrollheimAPI")
local scope = api.scope()

scope:defer(api.observe({intervalMs=500, party=true, map=true, inventory=true}, function(frame)
    if frame.session.phase ~= "ready" then return end
    if frame.playerChanged and frame.inventory then
        print(string.format("[PartyReport] Inventory weight %d\n", frame.inventory.weight))
    end
    for _, player in ipairs(frame.players) do
        if player.uv then
            -- Update this player's map marker using player.uv.X and player.uv.Y.
        end
    end
end))

ModRef.OnUnload = function() scope:close() end
```

`api.observe(options, callback)` returns a stop function. A scope collects stop functions for subscriptions, timers or hooks. `close()` runs them once, in reverse registration order. Call it on the game thread for resources that touch game objects.

## C++

Start with [NativePartyReport](../Developer/native/party_report.cpp). It is a regular UE4SS DLL. The example logs a report on possession changes and requests the movement component. You can use the observer in a mod that also registers settings.

1. Add [observe_adapter.cpp](../Developer/native/observe_adapter.cpp) to your UE4SS DLL target. Add `Developer/native/include` to the include path.
2. Keep one `trollheim::gameplay::Observer` in your mod instance. Pass the installed mod folder ID, `Options` and a function taking `const Context&` and `const Frame&`.
3. Forward UE4SS's Lua-start event to `observer.attach(name, main)` as in the example. The bundled `TrollheimRuntime` schedules the callbacks independently of the Mods tab.
4. Call `observer.stop()` before deleting your mod instance. Keep the callback short. If a worker needs data, copy the frame before handing it off.

```cpp
using namespace trollheim::gameplay;

void on_sample(const Context& context, const Frame& frame) {
    if (frame.phase != Phase::ready || !frame.inventory) return;
    const auto weight = frame.inventory->weight;
    // Use weight to update your display.
}
```

The [public header](../Developer/native/include/trollheim/observe.hpp) defines every field. `Context` carries borrowed `UObject*` pointers for the world, controller, playable pawn and requested components. Use them during the callback. `Frame` owns the names, coordinates, counts and flags and can be copied safely.

## Choose what to sample

| Option | Data |
| --- | --- |
| Interval | Defaults to 500 ms. Use `intervalMs` in Lua or `interval_ms` in C++. Short transitions between samples can be missed. |
| `inventory` | Local item count, weight and full flag. Absent until an inventory exists. |
| `party` | Non-bot players, including the local player. A remote pawn outside replication range can have a name and no position. Display names can repeat. |
| `map` | Includes the roster and normalized map coordinates for players with positions on the local player's active map. Coordinates become available once that map is generated. An empty map stack uses the world map. |
| `components` | Names from the [component list](lua-api.md). Only requested components are looked up on the playable pawn. Missing components are omitted. |

The first sample flags both world and player as changed. A world, controller, pawn or phase change flags the player again. A ready sample carries host authority when the game state is available. Treat an absent authority flag as unknown. Reset per-player state when leaving `ready`. If a callback fails, the runtime logs the error and stops that subscription.

[API coverage](capabilities.md) | [Guide contents](../README.md)
