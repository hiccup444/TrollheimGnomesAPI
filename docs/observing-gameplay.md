# Observe gameplay

Use an observer for a HUD, party display or other feature that follows the local player. The runtime samples on the game thread at the interval you choose. A world or controller can exist at the title screen. Wait for the `ready` phase before using the gnome.

## Lua

```lua
local api = require("TrollheimAPI")
local scope = api.scope()
local waitingForInventory = true

scope:defer(api.observe({intervalMs=500, party=true, map=true, inventory=true}, function(frame)
    if frame.playerChanged then waitingForInventory = true end
    if frame.session.phase ~= "ready" then return end
    if waitingForInventory and frame.inventory then
        print(string.format("[PartyReport] Inventory weight %d\n", frame.inventory.weight))
        waitingForInventory = false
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

Start with [NativePartyReport](../Developer/native/party_report.cpp). Its sample callback captures `this` to keep the previous life and quest states on the mod instance. A free function also works. The observer owns the callable. Declare it after any members its callback uses and stop it before destroying the mod.

1. Link your DLL to [Trollheim::Gameplay](cpp.md#link-the-kit-to-your-own-mod).
2. Keep one `trollheim::gameplay::Observer` in your mod instance. Pass the installed mod folder ID, `Options` and a function taking `const Context&` and `const Frame&`.
3. Forward UE4SS's Lua-start event to `observer.attach(name, main)` and its Lua-stop event to `observer.detach(name, main)` as in the example. The bundled `TrollheimRuntime` schedules the callbacks.
4. Call `observer.stop()` before deleting your mod instance. To replace an observer during play, stop the old one and attach its replacement on the game thread using the active runtime's `main` state. Retain that state only until its matching Lua-stop callback. The replacement receives frames sampled with its own options. If a worker needs data, copy the frame before handing it off.

```cpp
using namespace trollheim::gameplay;

void on_sample(const Context& context, const Frame& frame) {
    if (frame.phase != Phase::ready || !frame.inventory) return;
    const auto weight = frame.inventory->weight;
    // Use weight to update your display.
}
```

The [public header](../Developer/native/include/trollheim/observe.hpp) defines every field. `Context` carries borrowed `UObject*` pointers for the world, controller, playable pawn and requested components. Never keep these addresses across callbacks, even when `world_changed` is false. A respawn can replace the pawn in the same world. `Frame` owns the names, coordinates, counts and flags and can be copied safely.

## Choose what to sample

| Option | Data |
| --- | --- |
| Interval | Defaults to 500 ms. Use `intervalMs` in Lua or `interval_ms` in C++. Short transitions between samples can be missed. |
| `alive` | Optional boolean for the local gnome. A dead gnome can remain possessed through the respawn screen. |
| `timeOfDay` (C++ `time_of_day`) | Replicated day count, fraction of the day and day length. Available on the host and on clients once the clock starts. |
| `quests` | [Currently tracked quest](quests.md) with tag, localized title and optional status flags. An available snapshot can have no selection. |
| `inventory` | Local item count, weight and full flag. Absent until an inventory exists. |
| `party` | Non-bot players with a display name, optional session-local `id`, optional local ownership flag (`isLocal` in Lua, `is_local` in C++) and position when their pawn is available. |
| `partyChanges` (C++ `party_changes`) | Includes the party and tells you when the set of replicated player states changes. Works on hosts and guests, including while the local gnome is respawning. |
| `partyDeltas` (C++ `party_deltas`) | Includes `partyChanges` and identifies player states added to or removed from this machine's observed roster. |
| `map` | Includes the roster and normalized map coordinates for players with positions on the local player's active map. Coordinates become available once that map is generated. An empty map stack uses the world map. |
| `components` | Names from the [component list](lua-api.md). Only requested components are looked up on the playable pawn. Missing components are omitted. |

The first sample flags both world and player as changed. A world, controller, pawn or phase change flags the player again. A ready sample carries host authority when the game state is available. Treat an absent authority flag as unknown. Reset per-player state when leaving `ready`. A revive can keep the same pawn. Use `frame.alive` when drawing a HUD from an observer, or subscribe to [life changes](gameplay-events.md) to react when a gnome dies or revives. If a callback fails, the runtime logs the error and stops that subscription.

For a roster or map marker, use the ID to distinguish players with the same name. Keep IDs only for the current world. A player can rejoin with a different ID. If the ID is missing or duplicated during replication, the row still has its name and any available position. The local flag identifies every initialized local player, even before their pawn is available. It can be absent while local player states are still loading.

## Update a party display

With `partyDeltas = true`, read `frame.partyDeltas.joined` and `frame.partyDeltas.left` when `frame.partyDeltas` is present. Each entry contains a copied `name`, optional session `id` and optional `isLocal` flag. Players with the same display name remain separate entries. A departure uses the last complete roster's name and ID. In C++, `frame.party_deltas` is an optional `PartyDeltas` with `joined` and `left` vectors of `PartyMember`.

The first complete roster establishes the baseline. Both lists are empty on later unchanged samples. A world or game-state replacement starts a fresh baseline. Read `partyDeltas` directly on each frame. While a local controller is waiting for its player state, `partyChanged` can report a change before deltas are available. When all local states and array entries are available again, deltas compare against the previous complete roster, even if `partyChanged` is now false.

Membership changes compare against the last delivered sample. If map projection fails during a join or departure, the next successful frame still reports the difference.

Use the host's observer for multiplayer join and leave announcements. Guests see the player states that have replicated to their machine. An existing party member whose state arrives late appears in `joined` when the guest first sees them. A member who appears and disappears entirely between samples produces no delta.

Use `partyChanges` to rebuild the rows of a party display on a join or departure. Movement, a name or ID arriving later, and a respawn of the same player state leave membership unchanged. Read positions and labels from the current sample when updating those parts of the display.

```lua
local stop = api.observe({partyChanges=true}, function(frame)
    if frame.partyChanged then
        print(string.format("[Party] %d players in this world\n", #frame.players))
    end
end)
ModRef.OnUnload = stop
```

C++ uses `options.party_changes = true` and `frame.party_changed.value_or(false)` for the same check. The first complete roster in each gameplay world reports a change, even if empty. Later samples report true when player states enter or leave, including players whose pawns have yet to replicate. The flag is absent at the title screen, when the game state is unavailable or when a roster entry is still replicating. The next complete sample compares with the last complete roster in that world. An entire join and departure between samples can go unseen.

[API coverage](capabilities.md) | [Guide contents](../README.md)
