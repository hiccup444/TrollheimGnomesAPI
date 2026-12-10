# Gameplay events

Use `api.events` when a mod should react to a completed craft or refresh its display after the local backpack changes. Register at mod startup, including from the title screen. A subscription waits for the game's definitions, follows them across travel, and returns a stop function you can call before or after it starts delivering. If the bridge is missing or a loaded definition has an incompatible signature, registration returns `nil, reason`. A failure discovered after registration appears in `UE4SS.log`.

## Lua

```lua
local api = require("TrollheimAPI")
local scope = api.scope()

local stop, reason = api.events.onInventoryChanged(function(pawn, backpack)
    print(string.format("[PackReport] Backpack now weighs %d\n", backpack:GetTotalWeight()))
end)
if stop then scope:defer(stop) else print("[PackReport] " .. tostring(reason) .. "\n") end

ModRef.OnUnload = function() scope:close() end
```

| Subscription | Callback arguments | Delivery |
| --- | --- | --- |
| `api.events.onCrafted(callback)` | Station actor, crafting component | One callback for each completion observed on this machine whose component still exists. `api.crafting.onCrafted` uses the same listener. |
| `api.events.onInventoryChanged(callback)` | Local playable pawn, backpack inventory component | One callback when the gnome's encumbrance manager receives one or more backpack index notifications in the same batch. This includes slot changes that leave the total weight unchanged. |

Read the starting inventory when the player becomes ready. The inventory callback reports later changes to the current backpack. For a HUD, read the fields you need inside the callback. A batch can contain several operations, so the values you read describe the current inventory. If a player only opens a chest, its contents belong to a separate inventory.

The runtime drains up to 64 entries per subscription every 50 ms on the game thread. Craft completions each have their own entry. Repeated index changes to the same inventory share one entry until that subscriber reads it. The runtime skips destroyed objects and discards notifications for a previous backpack. If a subscriber accumulates over 1,024 pending entries or throws an error, the runtime stops it and records the reason in `UE4SS.log`. Other subscribers continue.

## C++

Copy `Developer/examples/NativeEventLogger` to `ue4ss/Mods` to run the example. Enter a world and pick up an item or complete a craft. Look for `[NativeEventLogger]` in `UE4SS.log`.

For your own DLL, compile [events_adapter.cpp](../Developer/native/events_adapter.cpp) alongside your mod and include [events.hpp](../Developer/native/include/trollheim/events.hpp). Create one `trollheim::events::Subscriptions` member per mod DLL. Supply your installed mod folder ID and the callbacks you want. Leave either callback as `nullptr` to skip that subscription.

```cpp
void backpack_changed(RC::Unreal::UObject* pawn, RC::Unreal::UObject* backpack) {
    RC::Output::send(STR("[MyMod] Backpack changed\n"));
}

trollheim::events::Subscriptions events{"MyMod", {nullptr, backpack_changed}};
```

Forward the UE4SS Lua-start notification to `events.attach(name, main)`. Call `events.stop()` before destroying your mod. The callbacks share the Lua delivery rules and receive borrowed actor and component pointers that are valid during the call. [Complete example](../Developer/native/event_logger.cpp)

[Guide contents](../README.md)
