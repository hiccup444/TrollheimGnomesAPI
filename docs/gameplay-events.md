# Gameplay events

Use `api.events` to react to crafts, backpack edits, journal changes and the local gnome dying or reviving. Register at mod startup, including from the title screen. Subscriptions follow the player into a world and across travel. A successful registration returns a stop function. If registration fails, for example when the crafting helper is missing, it returns `nil, reason`. Errors discovered later appear in `UE4SS.log`.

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
| `api.events.onCrafted(callback)` | Station actor, crafting component | Runs in singleplayer and on the multiplayer host, including for crafts started by guests. `api.crafting.onCrafted` uses the same listener. |
| `api.events.onInventoryChanged(callback)` | Local playable pawn, backpack inventory component | One callback when the local backpack's inventory revision changes. This works for the host and for updates a guest receives from the server. It includes stack edits and slot moves that leave the total weight unchanged. |
| `api.events.onLifeChanged(callback)` | Local playable pawn, previous alive flag, current alive flag | Reports death and revival on the same local gnome. A new pawn starts with a fresh baseline. |
| `api.events.onTrackedQuestChanged(callback)` | Previous and current [quest snapshots](quests.md) | Runs when the local journal selection, title or status changes on the host or a guest. Each listener receives its own copies. |

## Event delivery

Callbacks run on the game thread. If a Lua callback throws, the runtime stops that subscription and logs the error in `UE4SS.log`. Other subscriptions keep running.

### Completed crafts

Keep multiplayer craft counters on the host. The callback identifies the station and its crafting component. It does not identify the player who started the craft. Guests can use `onInventoryChanged` to refresh their backpack display as ingredients are consumed and crafted items arrive. A backpack change alone cannot confirm a craft.

Craft subscribers in the same Lua state share a 50 ms timer and a budget of 64 deliveries per tick. Each subscriber receives its completions in order and takes turns with other subscribers when several have work. A subscription starts with the next completion after its native listener attaches. Calling the stop function discards that subscriber's queued deliveries. If the crafting function has yet to load, registration waits for it.

The native hook retains the latest 1,024 completions once for all subscribers. The dispatcher skips retired components. It stops a subscriber that falls more than 1,024 completions behind or throws from its callback and logs the reason in `UE4SS.log`. Other subscribers keep their place.

### Backpack changes

Read the starting inventory when the player becomes ready. The listener records the first revision of each new backpack, including after respawn, and reports later changes. While subscribed, it checks one revision value every 250 ms. Listeners in the same Lua state share this check. Several edits between checks produce one callback. Read any fields your HUD needs inside that callback. If a revision read fails, the listener retries and keeps its last valid baseline. Repeated identical failures produce one log entry until sampling succeeds again. Chests and other players' inventories have their own revisions.

### Death and revival

Use `onLifeChanged` to hide a HUD when its gnome dies and bring it back after a revive. Check `isAlive` (the third argument) to choose which state to draw. Life listeners in the same Lua state share a 500 ms check while subscribed. The first reading is silent. A replacement pawn can already be alive when it appears, so initialize its HUD in `onPlayerReady` as well. Leaving the world does not count as a death. Several changes between samples can go unseen.

### Tracked quest changes

Quest listeners in the same Lua state share one sample per second while subscribed. The first available sample after subscribing or entering another world establishes a baseline. Use `api.quests.snapshot(world)` to draw the initial HUD. An unavailable sample leaves the last known selection in place. A callback with `current.tracked == nil` means the journal selection cleared. Several edits within a second can produce a single change or none if the journal returns to its earlier state.

## C++

Copy `Developer/examples/NativeEventLogger` to `ue4ss/Mods` to run the example. Enter a world and pick up an item, complete a craft, change the tracked quest or let your gnome die. Look for `[NativeEventLogger]` in `UE4SS.log`.

Link your DLL to [Trollheim::Events](cpp.md#link-the-kit-to-your-own-mod) and include [events.hpp](../Developer/native/include/trollheim/events.hpp). Create one `trollheim::events::Subscriptions` member per mod DLL. Supply your installed mod folder ID and the callbacks you want. Leave unused callbacks as `nullptr`.

```cpp
void backpack_changed(RC::Unreal::UObject* pawn, RC::Unreal::UObject* backpack) {
    RC::Output::send(STR("[MyMod] Backpack changed\n"));
}

trollheim::events::Subscriptions events{"MyMod", {nullptr, backpack_changed}};
```

Forward the UE4SS Lua-start notification to `events.attach(name, main)` and its matching Lua-stop notification to `events.detach(name, main)`. Use the main Lua instance from each callback. Call `events.stop()` before destroying your mod. Craft and backpack callbacks receive borrowed game objects valid during the call. The `tracked_quest_changed` callback receives two `const trollheim::gameplay::QuestSnapshot&` values. Copy a snapshot to retain it. Set `Callbacks::life_changed` to receive `(RC::Unreal::UObject* pawn, bool was_alive, bool is_alive)`. Use the pawn inside the callback. [Complete example](../Developer/native/event_logger.cpp)

### Put craft notifications behind a checkbox

Event callbacks accept free functions and capturing lambdas. In a mod with a [native settings page](cpp-settings.md), add `{"CraftToasts", "Show craft notifications", Toggle{true}}` to its rows. Link `Trollheim::Settings`, `Trollheim::HUD` and `Trollheim::Events`. Include `<trollheim/settings.hpp>`, `<trollheim/settings_start.hpp>`, `<trollheim/hud.hpp>`, `<trollheim/events.hpp>` and `<stdexcept>`. Declare these members in your mod class.

```cpp
trollheim::settings::Registration settings{"MyMod"};
trollheim::hud::Client hud;
trollheim::events::Subscriptions events{"MyMod", {
    [this](auto*, auto*) {
        try {
            if (!std::get<bool>(trollheim::settings::get("CraftToasts"))) return;
        } catch (const std::runtime_error&) {
            return; // The settings page can be unavailable during reload.
        }
        std::string reason;
        hud.notify("Crafting", "A craft has finished.", reason);
    }
}};
```

In the Lua-start callback, attach `settings`, then `hud`, then `events`. In the Lua-stop callback, detach in reverse order. Stop `events` before deleting the mod. Declaring the subscriptions last also destroys them before the services their callbacks use. The subscription owns its callable. Objects captured by reference or through `this` must stay alive until the callback returns.

[Guide contents](../README.md)
