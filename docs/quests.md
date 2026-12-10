# Read the tracked quest

Use the tracked quest for a HUD label or a journal shortcut. A snapshot reads the game's current selection and copies its tag, display title and status into ordinary values. Use the tag to identify a quest across languages. The title comes from the game's quest asset and can fall back to its source text when a translation is missing.

## Lua

To update a HUD after the player changes quests, subscribe to the journal. This example logs the clear, new selection or updated status.

```lua
local api = require("TrollheimAPI")
local stop, reason = api.events.onTrackedQuestChanged(function(previous, current)
    local quest = current.tracked
    local label = "No tracked quest"
    if quest then
        label = quest.title or quest.tag
        if quest.readyForTurnIn then label = label .. " (ready to turn in)" end
    end
    print("[QuestJournal] " .. label .. "\n")
end)

if stop then ModRef.OnUnload = stop else print("[QuestJournal] " .. tostring(reason) .. "\n") end
```

Read the initial HUD value with `api.quests.snapshot(world)` from a game-thread callback. Quest subscriptions establish a quiet baseline in each world and compare once per second. The previous and current snapshots include the tracked tag, localized title and any available status flags. A temporarily unavailable snapshot produces no event. You can also set `quests=true` on an existing gameplay observer to include the snapshot on its regular interval.

## C++

For changes only, supply `Callbacks::tracked_quest_changed` when you create an event subscription. Link `Trollheim::Events`. The signature is `void changed(const trollheim::gameplay::QuestSnapshot& previous, const trollheim::gameplay::QuestSnapshot& current)`. A cleared journal has an empty `current.tracked`. Both snapshots can be copied. [Event registration](gameplay-events.md#c)

To sample the quest alongside other player state, set `options.quests = true` when you construct a [gameplay observer](observing-gameplay.md). The frame owns the quest's strings. You can retain a snapshot between callbacks.

```cpp
using namespace trollheim::gameplay;

void on_sample(const Context&, const Frame& frame) {
    if (!frame.quests) return;
    if (const auto& quest = frame.quests->tracked) {
        const auto label = quest->title.value_or(quest->tag);
        const bool ready = quest->ready_for_turn_in == true;
        // Use the label and ready flag in your HUD.
    }
}
```

The runnable [NativePartyReport example](../Developer/native/party_report.cpp) logs the current quest alongside the party. It compares snapshots to avoid repeating the same report.

## Read the result

| Lua | C++ | Meaning |
| --- | --- | --- |
| No snapshot | `!frame.quests` | Quest data is unavailable. The observer also omits the snapshot outside the ready phase or when the option is off. |
| Snapshot with no `tracked` field | `!frame.quests->tracked` | The journal has no selected quest. |
| `tag`, optional `title` | `tag`, optional `title` | Gameplay tag and display title. The tag is available even when a title is missing. |
| `active`, `completed`, `readyForTurnIn` | `active`, `completed`, `ready_for_turn_in` | Each flag is true or false when the replicated quest state is available. An absent flag means the state is unknown. |

The snapshot follows the selected journal entry in a gameplay world on the host or a guest. Guests can read it once the quest state has replicated. Two samples can miss a quest selected and cleared between them.

[Lua helpers](lua-api.md) | [Guide contents](../README.md)
