# Find an expensive mod

Open **Settings > Mods** and choose **Performance diagnostics** at the top. Use the arrows beside an action with a mouse, or highlight it with the D-pad and press **A**. Recording starts when you choose **Start new capture**.

1. Start a capture and return to the game. Repeat whatever causes the stutter. Include a few seconds on either side.
2. Return to diagnostics and stop the capture. The mod with the highest measured time per second appears first. Use **Mod** to move through the ranking, then **Service** to see where that time went. Ties use the longest single operation, then the mod ID. Open **All services** for the mod total.
3. Choose **Export** to save the capture for all sampled mods. The menu shows the filename. Look under `Binaries/Win64/ue4ss/Mods/TrollheimModSettings` for `Trollheim-diagnostics-YYYYMMDD-HHMMSS.txt`. You can attach it to a Nexus bug report and describe what you were doing when the stutter happened.
4. **Back** returns to mod settings. Starting a new capture clears the in-game results. Export the first capture before starting another if you want to compare them.

![NativePartyReport with All services selected in the Mods diagnostics page](images/performance-diagnostics.jpg)

In this capture, NativePartyReport has one active subscription and one timer sampling every 500 ms.

## Read the numbers

Rates are averages over the capture. An isolated stall can have a low average and a high peak. Compare captures of similar length that cover the same activity.

| Metric | What it measures |
| --- | --- |
| Mod API calls/s | Calls entering a measured API operation directly or from a mod callback. Total API operations also counts helper calls made inside the API. |
| Sampling ticks/s | Measured service timer callbacks per second. A tick can check for changes without delivering a mod callback. |
| API and sampling time | Milliseconds spent per second, peak milliseconds and average milliseconds per operation. Nested measured work is counted once across the breakdown. |
| Callback time | Frequency, time per second, peak and average for measured callbacks. Time spent inside another measured API call is charged to that operation. |
| Longest timed operation | Elapsed time from entry to return, including nested calls. This helps find a single long update even when several services contributed. |
| Subscriptions, timers and intervals | Live monitored registrations and repeating sampling timers, with their configured intervals. Multiple listeners can share a timer. |
| Errors/min | Failed calls or callbacks per minute, alongside the observed count. One error can propagate across more than one measured boundary. |
| World-data writes | Pending background writes at the last sample and synchronous file write attempts during the capture. Several short writes can finish between samples. |
| Cache hit rate | Hits divided by measured lookups in the reflected definition cache and the craft dispatcher's component cache. Select a service to see it separately. |

The monitor reports activity that passes through the Trollheim API. Lua mods get their own entries. Native observers, events, settings and world data use their registered mod IDs where the bridge supplies one. Shared sampler work appears under the Lua state running it, often `TrollheimRuntime`. Work done directly in UE4SS, in a mod's own timer or native thread, or by the game outside these calls can still cause a stutter. Time here measures elapsed execution on the calling thread. It does not measure the game's frame time or GPU usage.

Recording is off by default. Active registrations are tracked so a capture can include observers created earlier. Completed operations are available for export as soon as you stop. An operation still running when you stop contributes no timing for that call. Completed calls inside it still count. A mod with no measured activity may have no entry. Reloading a mod resets its state's contribution. Reports contain mod and service names and aggregate numbers. They omit player names, world data, paths to saves and raw exception messages.

Use short captures when investigating a stutter. The monitor writes counters as calls complete so you can export immediately. A tight loop of cheap calls can run noticeably slower during recording. Service times exclude time spent publishing nested counters and tracking registrations. Small amounts of wrapper and clock overhead remain. If a sample cannot be published, the mod keeps its original result or error. An incomplete capture shows a warning in the menu and at the top of the exported report, even if no mod has samples. If a producer temporarily loses its connection to the shared diagnostics data, the warning can appear after it reconnects. Missing work can change the ranking. Check `UE4SS.log` for the underlying error. Each producer logs at most one diagnostics warning per minute.

## What triggers a warning?

- **Frequent inventory reads.** The mod directly calls `inventory.summary` at least 20 times per second on average. Check the time cost alongside the rate.
- **Long-running gameplay callback.** A measured callback takes at least 8 ms outside nested API calls.
- **Possible subscription leak.** A service's live count grows by at least five across three or more sample increases without a decrease. A mod can legitimately add listeners while loading a world.
- **Repeated API failures.** At least three failures occur at a rate of five or more per minute. Check `UE4SS.log` for individual errors.
- **Frequent synchronous writes.** At least five synchronous world-data writes are attempted at an average of one or more per second.
- **Redundant gameplay monitoring.** A mod has simultaneous gameplay observers with matching intervals, fields and component requests.

Warnings are advisory. Recording leaves mod callbacks, polling intervals and subscription limits under the mod author's control.

[Guide contents](../README.md)
