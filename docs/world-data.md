# Per-world mod data

Use world data for progress that belongs to the host's world. A quest counter, a list of visited camps or a player's last checkpoint can travel with the save. Use [mod settings](settings.md) for preferences that should apply across worlds.

Trollheim saves your data with its next manual save or autosave. Loading an older slot or restoring a backup that includes the slot folder also restores the values from that point. A new world, or a save made before the mod was installed, starts with no entries.

## Lua

Open a store with your installed mod folder ID on the game thread. A handle belongs to the current world. Open another after travel. Only the host can read and write world data, once the main level has restored its persistent state.

```lua
local api = require("TrollheimAPI")

-- Count completed crafts by stations in this host world.
local stop, subscribeError = api.events.onCrafted(function(station)
    if not station:HasAuthority() then return end
    local store, err = api.worldData.open("CampJournal")
    if not store then print("[CampJournal] " .. err .. "\n"); return end
    local count, readError = store:read("crafts")
    if readError then print("[CampJournal] " .. readError .. "\n"); return end
    if count == nil then count = 0 end
    if math.type(count) ~= "integer" or count < 0 or count == math.maxinteger then
        print("[CampJournal] Invalid saved craft count\n")
        return
    end
    local ok, writeError = store:write("crafts", count + 1)
    if not ok then print("[CampJournal] " .. writeError .. "\n") end
end)
if stop then
    ModRef.OnUnload = stop
else
    print("[CampJournal] " .. subscribeError .. "\n")
end
```

| Call | Result |
| --- | --- |
| `api.worldData.open(modId)` | A world-bound store, or `nil, reason` |
| `store:read(key)` | A Lua value, `nil, nil` for a missing key, or `nil, reason` on error |
| `store:write(key, value)` | `true` on success, or `nil, reason` |
| `store:remove(key)` | `true` when removed or already absent, or `nil, reason` |
| `store:readJson(key)` | The value as JSON text, with the same missing/error results as `read` |
| `store:writeJson(key, text)` | Validates and stores JSON text and returns the same results as `write` |

Lua accepts finite numbers, booleans, UTF-8 strings, plain tables and `api.worldData.null`. Use consecutive integer indices starting at 1 for arrays and string keys for objects. An empty table writes as `{}`. Use `api.worldData.array()` to start an empty JSON array. Arrays you read back keep their shape when emptied. Use `remove` to delete a key. A stored `false` or `null` is a value in its own right.

## C++

Include [world_data.hpp](../Developer/native/include/trollheim/world_data.hpp) and compile [world_data_adapter.cpp](../Developer/native/world_data_adapter.cpp) into your mod. The client uses the same keys, files, validation and world lifetime as Lua. Keep it as a member of your `CppUserModBase` class. Attach it at Lua start and detach it at Lua stop.

```cpp
#include <Mod/CppUserModBase.hpp>
#include <trollheim/world_data.hpp>

class CampJournal final : public RC::CppUserModBase {
public:
    trollheim::world_data::Client data{"CampJournal"};

    CampJournal() {
        register_on_lua_start([](RC::CppUserModBase* mod, RC::CStringView name,
                auto&, auto& main, auto&, RC::LuaMadeSimple::Lua*) {
            static_cast<CampJournal*>(mod)->data.attach(name, main);
        });
        register_on_lua_stop([](RC::CppUserModBase* mod, RC::CStringView name,
                auto&, auto&, auto&, RC::LuaMadeSimple::Lua*) {
            static_cast<CampJournal*>(mod)->data.detach(name);
        });
    }

    // Call from a game-thread callback in the host's world.
    void recordCamp() {
        auto store = data.open();
        store.write_json("lastCamp", R"({"name":"Birch Hollow","visits":1})");
    }
};
```

`Store::read_json(key)` returns `std::optional<std::string>`. An absent value returns `std::nullopt`. JSON null returns the text `"null"`. Use `write_json(key, text)` to replace a value and `remove(key)` to clear it. Operations throw `std::exception` on failure, including calls made on the wrong thread, after travel or after TrollheimRuntime stops. Catch errors at your callback boundary and keep any existing progress if a read fails.

[NativeWorldNotes](../Developer/native/world_notes.cpp) increments a visit counter once per host world entry. Install the Trollheim API Runtime ZIP and copy [the compiled example](../Developer/examples/NativeWorldNotes) into `ue4ss/Mods`. Search `UE4SS.log` for `[NativeWorldNotes] Host visit`. Save, leave and reload the slot to advance its counter. After configuring the build in the [Developer Quickstart](developer-quickstart.md), run these commands from `Developer/native`.

```shell
cmake --build build --config Game__Shipping__Win64 --target NativeWorldNotes
cmake --install build --config Game__Shipping__Win64 --component WorldNotes --prefix stage
```

## File format and limits

Each mod gets one UTF-8 JSON document per save. Its name is `TrollheimModData/m-<ModId>.json` inside the slot folder. Include that directory when copying, sharing or backing up worlds. Writes update the active staging copy. To retain the latest change when leaving a world, let the game finish saving.

- Use your mod folder ID, starting with an ASCII letter followed by letters, digits, underscores or hyphens, up to 64 characters. Windows treats file name case as equivalent.
- A key can contain 1 to 128 UTF-8 bytes and cannot contain control characters. The complete serialized mod document can use up to 256 KiB. Keep stored values to at most 32 levels of nesting.
- Signed 64-bit integers and finite double-precision values round-trip. Store larger numeric identifiers, including unsigned 64-bit IDs above `INT64_MAX`, as decimal strings.
- Reads return independent values. To change a table, edit it and write it back. Each successful write atomically replaces the mod document. Read and write errors preserve the existing file.
- Disk access is synchronous. Write at gameplay checkpoints or after a meaningful change. Keep frequent samples in memory and group related fields in one write.

The JSON codec uses Lunajson 1.2.4. The bundled parser rejects duplicate object keys and out-of-range integer literals and limits nesting. The encoder and decoder include the upstream MIT license. [Lunajson](https://github.com/grafi-tt/lunajson/tree/1.2.4)

[Guide contents](../README.md)
