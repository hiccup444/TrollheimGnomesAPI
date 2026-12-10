# Read the tracked quest

Use the tracked quest for a HUD label or a journal shortcut. A snapshot reads the game's current selection and copies its tag, localized title and status into ordinary values. The tag identifies the quest across languages.

## Lua

Set `quests=true` on a gameplay observer. This example logs the current quest when the selected title or turn-in status changes.

```lua
local api = require("TrollheimAPI")
local previous

local stop = api.observe({intervalMs=1000, quests=true}, function(frame)
    if not frame.quests then previous = nil; return end
    local quest = frame.quests.tracked
    local label = "No tracked quest"
    if quest then
        label = quest.title or quest.tag
        if quest.readyForTurnIn then label = label .. " (ready to turn in)" end
    end
    if label ~= previous then
        print("[QuestJournal] " .. label .. "\n")
        previous = label
    end
end)

ModRef.OnUnload = stop
```

For a single read during a game-thread callback, call `api.quests.snapshot(world)` with that callback's world. The observer does the same read when the playable gnome is ready. Increasing the interval reduces polling for a HUD that updates infrequently.

## C++

Set `options.quests = true` when you construct a [gameplay observer](observing-gameplay.md). The frame owns the quest's strings. You can retain a snapshot between callbacks.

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
