# Per-world mod data

Use world data for progress that belongs to the host's world. A quest counter, a list of visited camps or a player's last checkpoint can travel with the save. Use [mod settings](settings.md) for preferences that should apply across worlds.

Trollheim saves your data with its next manual save or autosave. Loading an older slot or restoring a backup that includes the slot folder also restores the values from that point. A new world, or a save made before the mod was installed, starts with no entries.

World data is shared with trusted mods on the host. Any installed mod can open another mod's ID and read or overwrite its entries. [Mod trust](installation.md#mod-trust)

Each immediate read or write reads and decodes the current document, up to 256 KiB. For a HUD or another per-frame feature, load the values once when the world becomes ready, keep them in memory and release them on leave. Use `readMany` in Lua or `read_many` in C++ for a single consistent read of several keys. [Buffer frequent changes](#buffer-frequent-changes) and flush at a checkpoint.

## Save and load data

Both examples write a flag on the first visit. Save the world, reload the same slot and look for `[CampJournal] Welcome back.` in `UE4SS.log`.

### Lua

Use `onReady` to load your data once per restored host world. It takes your installed mod folder ID and calls your setup function with a store on the game thread. The player can still be waiting to spawn. Only the host can read and write world data.

```lua
local api = require("TrollheimAPI")

local stop, reason = api.worldData.onReady("CampJournal", function(store)
    local visited, err = store:read("visited")
    if err then error(err) end
    if visited == true then
        print("[CampJournal] Welcome back.\n")
    elseif visited == nil then
        local ok, writeError = store:write("visited", true)
        if not ok then error(writeError) end
    end
end)
if stop then ModRef.OnUnload = stop
else print("[CampJournal] " .. tostring(reason) .. "\n") end
```

### C++

Link your DLL to [Trollheim::WorldData](cpp.md#link-the-kit-to-your-own-mod). Keep a `Client` on your mod class and pass it the Lua start and stop notifications. In the ready callback, read a key with `read_json` and save a complete JSON value with `write_json`. This example remembers the first visit to each host world.

```cpp
#include <Mod/CppUserModBase.hpp>
#include <DynamicOutput/Output.hpp>
#include <trollheim/world_data.hpp>

class CampJournal final : public RC::CppUserModBase {
    trollheim::world_data::Client data{"CampJournal",
        [](const trollheim::world_data::Store& store) {
            const auto visited = store.read_json("visited");
            if (!visited) store.write_json("visited", "true");
            else if (*visited == "true") RC::Output::send(STR("[CampJournal] Welcome back.\n"));
        }};
public:
    CampJournal() {
        register_on_lua_start([](RC::CppUserModBase* mod, RC::CStringView name,
                auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
            static_cast<CampJournal*>(mod)->data.attach(name, main);
        });
        register_on_lua_stop([](RC::CppUserModBase* mod, RC::CStringView name,
                auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
            static_cast<CampJournal*>(mod)->data.detach(name, main);
        });
    }
};
```

`Store::read_json(key)` returns `std::optional<std::string>`. An absent value returns `std::nullopt`. JSON null returns the text `"null"`. Use `write_json(key, text)` to replace a value and `remove(key)` to clear it. Operations throw on failure, including calls from the wrong thread, after travel or after TrollheimRuntime stops. Catch errors in your own callbacks and keep existing progress if a read fails.

### Working examples

Copy [CampJournal](../Developer/examples/CampJournal) into `ue4ss/Mods` on the host. Enter a world and complete a craft. Search `UE4SS.log` for `[CampJournal] Recorded craft`, save, and reload that slot. The example restores the count and the time of the last craft together. For multiplayer behavior, see [Completed crafts](gameplay-events.md#completed-crafts).

[NativeWorldNotes](../Developer/native/world_notes.cpp) increments a visit counter when it attaches to a restored host world. Reloading the runtime in an open world also starts a new attachment. Install the Trollheim API Runtime ZIP and copy [the compiled example](../Developer/examples/NativeWorldNotes) into `ue4ss/Mods`. Search `UE4SS.log` for `[NativeWorldNotes] Host visit`. Save, leave and reload the slot to advance its counter. After configuring the build in the [Developer Quickstart](developer-quickstart.md), run these commands from `Developer/native`.

```shell
cmake --build build --config Game__Shipping__Win64 --target NativeWorldNotes
cmake --install build --config Game__Shipping__Win64 --component WorldNotes --prefix stage
```

## Advanced usage

### Batch updates

Use `update` when two keys should always describe the same checkpoint. Pass a table of values to set and an optional list of keys to remove.

```lua
local ok, err = store:update({
    lastCamp = "Birch Hollow",
    needsRescue = false,
    pendingStops = api.worldData.array()
}, {"previousCamp"})
if not ok then print("[CampJournal] " .. err .. "\n") end
```

To restore several fields together, pass their names in a list. The call reads and parses the file once. Missing keys are absent, saved `false` remains `false`, and JSON null returns `api.worldData.null`. Each key can appear once.

```lua
local checkpoint, err = store:readMany({"lastCamp", "needsRescue"})
if not checkpoint then error(err) end
if checkpoint.needsRescue == true then
    print("[CampJournal] Rescue at " .. (checkpoint.lastCamp or "unknown camp") .. "\n")
end
```

Every change succeeds together. A repeated removal key, a key in both lists, an invalid value or an oversized document fails the whole update. Use `api.worldData.null` to store JSON null. Listing a missing key for removal is safe. An empty update still checks that the host world is active. If the values already match, the save file stays untouched. If another writer changes the document before commit, the API returns an error and preserves that writer's changes. Read the latest values before deciding whether to try again.

`Store::read_many` reads one snapshot and returns one optional JSON string for each requested key, in the same order. Missing keys keep their positions as `std::nullopt`. For example, `auto values = store.read_many({"lastCamp", "needsRescue"});` puts the camp value in `values[0]` and the rescue flag in `values[1]`.

`Store::update` takes a vector of `trollheim::world_data::JsonWrite` entries and an optional vector of keys to remove. Each entry contains a key and its complete JSON value as text. Supply `"null"`, `"false"` or `"[]"` to preserve those JSON types. Duplicate write keys also throw. The C++ and Lua calls use the same atomic file update.

```cpp
store.update({
    {"lastCamp", R"("Birch Hollow")"},
    {"needsRescue", "false"},
    {"pendingStops", "[]"}
}, {"previousCamp"});
```

### Buffer frequent changes

For a position, timer or counter that changes often, create one buffer per restored world. Each staged edit replaces the earlier edit for that key in memory. Staging touches no files. Flush on a meaningful checkpoint while the world is active. A successful flush applies every pending set and removal in one atomic update. Use a synchronous flush when a following game save must include the edit. For routine checkpoints, use the background write path below.

```lua
local pending = store:buffer()
-- Called as the gnome moves.
assert(pending:write("distance", distance))
-- Called at the checkpoint.
local ok, reason = pending:flush()
if not ok then print("[Trail] " .. reason .. "\n") end
```

In C++, keep `auto pending = store.buffer();`, call `pending.write_json("distance", std::to_string(distance));`, then `pending.flush();` on the game thread. C++ copies the supplied JSON and validates it on flush. Lua snapshots the value when staged. Both buffers accept `remove` and `clear`. A buffer can hold up to 256 KiB of keys and payloads. The final serialized document must also fit the world data limit.

Flush failures preserve pending edits for an explicit retry or correction. Ordinary reads see committed values. Discarding a buffer discards pending edits. Game saves include changes flushed before the save begins. Travel expires the underlying store, so a buffer from an old world cannot flush into a new one.

### Background writes and cancellation

```lua
local accepted, reason = pending:flushAsync(function(ok, writeError)
    if not ok then print("[Trail] Checkpoint failed: " .. writeError .. "\n") end
end)
if not accepted then print("[Trail] Could not start checkpoint: " .. reason .. "\n") end
```

The callback runs on the game thread. It can run before `flushAsync` returns when the values already match. Keep using a buffer after completion. Edits, clears and extra flushes on that buffer return an error while a write is in flight. On failure its pending values remain available. Call `pending:cancel()` during unload to discard an outstanding publication and keep its buffered edits. Cancellation returns true only for a pending write and calls its completion immediately with `nil, reason`. The completion runs once even if a poll was already queued. A second cancellation returns false. Register the cancellation with your existing mod scope when you create the buffer.

```lua
scope:defer(function() pending:cancel() end)
```


In C++, call `pending.flush_async()` and check `pending.finish()` on a later game-thread tick. It returns false while pending, returns true and clears the buffer on success, and throws on failure with pending edits retained. A mod that already builds batches can call `store.update_async(writes, removals)` directly and pass its receipt to `store.write_finished(receipt)`. A runtime keeps all pending native receipts and the latest 128 completions. Checking an older completion throws an expired-receipt error. Call `pending.cancel()` or `store.cancel_write(receipt)` on the game thread to cancel explicitly. Detaching or destroying the owning native client retires its pending writes, even when the runtime stays loaded. Cancellation cannot undo a replacement that has already begun publishing. If a receipt expires, read the stored values before deciding whether to retry.

The runtime accepts up to eight background writes across mods. A worker writes and flushes a private temporary file outside the slots copied by Trollheim. Back on the game thread the runtime checks the world and compares the saved bytes before publishing the replacement. Travel or a conflict abandons the prepared file. A game save started before completion may capture the previous value. Reading the source, JSON processing, the final comparison and file replacement still run on the game thread. Buffer fast-changing values and keep documents small, especially on slow disks.

### Store lifetime and one-off access

Readiness is checked every 500 ms while a subscription is active. Travel, loss of the restored host context, or calling `stop()` runs your cleanup once. Use cleanup to release subscriptions or in-memory data. Write changes while the world is active, since its store can already be expired during cleanup. The API logs setup and cleanup errors in `UE4SS.log` and continues running the other subscribers.

Use `open` from a game-thread gameplay callback for one-off access. Lua accepts finite numbers, booleans, UTF-8 strings, plain tables and `api.worldData.null`. Use consecutive integer indices starting at 1 for arrays and string keys for objects. An empty table writes as `{}`. Use `api.worldData.array()` to start an empty JSON array. Arrays you read back keep their shape when emptied. Use `remove` to delete a key.

The C++ client accepts an optional leave callback as its third argument. A client attached on the game thread after runtime startup can use the current store. If the world is already restored, its watcher receives ready on the next readiness check. Stopping an older runtime after a replacement has attached leaves the replacement's store and watcher active.

One client per mod DLL can register ready and leave callbacks. Ready runs on the game thread. Calling `data.stop_watching()` ends the subscription and frees that slot for another client, even if you keep the old client for one-off reads. During native stop, detach or destruction, leave can run synchronously on the caller's thread. Limit it to releasing your own state and synchronize that state if other threads use it. Stop the watcher before destroying any members its callbacks capture. For one-off access without a subscription, construct a client with only its ID and call `data.open()` from a game-thread callback.

### Lua store reference

| Call | Result |
| --- | --- |
| `api.worldData.onReady(modId, enter)` | A stop function, or `nil, reason`. The setup callback may return a cleanup function. |
| `api.worldData.open(modId)` | A world-bound store, or `nil, reason` |
| `store:read(key)` | A Lua value, `nil, nil` for a missing key, or `nil, reason` on error |
| `store:readMany(keys)` | Reads several keys from one snapshot. Returns a table indexed by key, or `nil, reason` on error. |
| `store:write(key, value)` | `true` on success, or `nil, reason` |
| `store:remove(key)` | `true` when removed or already absent, or `nil, reason` |
| `store:update(values, removeKeys?)` | Sets and removes related keys in one change. Returns `true` on success or `nil, reason` on failure. |
| `store:readJson(key)` | The value as JSON text, with the same missing/error results as `read` |
| `store:writeJson(key, text)` | Validates and stores JSON text and returns the same results as `write` |

### File format and limits

The API uses the save directory reported by the game, including a relocated SaveGames folder. Each mod gets one UTF-8 JSON document per save. New files use `TrollheimModData/m-<lowercase-mod-id>.json` inside the slot folder. An existing file with different letter casing keeps its name. If a case-sensitive folder contains two matching files, the operation fails so you can choose which copy to keep. Include that directory when copying, sharing or backing up worlds. Writes update the active staging copy. To retain the latest change when leaving a world, let the game finish saving.

- Use your mod folder ID, starting with an ASCII letter followed by letters, digits, underscores or hyphens, up to 64 characters. Windows treats file name case as equivalent.
- A key can contain 1 to 128 UTF-8 bytes and cannot contain control characters. The complete serialized mod document can use up to 256 KiB. Keep stored values to at most 32 levels of nesting.
- Signed 64-bit integers and finite double-precision values round-trip. Store larger numeric identifiers, including unsigned 64-bit IDs above `INT64_MAX`, as decimal strings.
- Reads return independent values. To change a table, edit it and write it back. Each successful write atomically replaces the mod document. Read and write errors preserve the existing file.
- Ordinary reads and immediate writes are synchronous. Buffer frequent samples and use a background flush for routine checkpoints.

The JSON codec uses Lunajson 1.2.4. The bundled parser rejects duplicate object keys and out-of-range integer literals and limits nesting. The encoder and decoder include the upstream MIT license. [Lunajson](https://github.com/grafi-tt/lunajson/tree/1.2.4)

On startup the runtime checks the game's SaveGames folder for temporary writes left by an exited process. It skips files whose owner is still running or whose process status Windows cannot verify.

#### When a mod's data is damaged

Use defaults for a missing key. If the read returns `nil, reason` in Lua or throws in C++, log the error and skip updates to that file. The API preserves the file, and other mods can still use their own world data. To recover progress, close the game, keep a copy of the affected slot, and load a known-good backup of the same world that includes its `TrollheimModData` folder.

[Guide contents](../README.md)
