# Continuous feed switching — SleepyGlass 0.3.52

User report: glass backgrounds trail repeated feed swipes.

## Evidence before changes

The 0.3.51 runtime snapshot after six `input swipe 770 2050 770 650 180` gestures, separated by 0.6 seconds, recorded a short 292ms sample window with mean read/publication latency 32.33ms and a maximum of 69ms. This metric includes asynchronous producer waiting, not only UI-thread work. It is not display FPS.

Code paths causing avoidable waiting:

- Every background-layer/pane-media discovery change advanced the entire sampler generation, discarding an otherwise valid pending producer read during movement.
- Outgoing and preloaded player dispatchers also advanced that generation.
- Video-background position was recomposed only when PixelCopy returned. A slower producer frame cadence therefore also delayed the apparent movement of glass input.
- A callback discarded input if the pane's bounds changed during the asynchronous read, even when it still belonged to the same producer.

## Changes

- Generation changes remain for actual source/owner/pane lifetime changes. Layer and per-pane intersection changes update the current backdrop without invalidating every pending read. Unscoped player events wake discovery and reset retry backoff; they no longer invalidate all visible producers.
- Each completed Surface read carries its exact producer Surface. The current view-to-producer binding is checked before accepting results. Stale reads cannot replace the current scene.
- Three bounded slots per visible producer allow up to two pending reads while one completed slot is retained. Slots are never overwritten while a retained frame is being used, nor recycled during a pending read.
- During a vertical swipe and its 220ms settling period, retained pixels from the same currently bound producer are composed at the host's current coordinates on the sampler's existing frame clock. The retained slot introduces no additional full-frame bitmap copy. It is cleared on owner/source lifetime changes and pause, and retired when the producer leaves the visible set.
- Completed valid reads are reprojected to current pane bounds, with producer and publication-order checks. Photo carousel gesture handling and the established comment/media layout code are unchanged.
- Added bounded runtime counters for stale reads, motion pane updates, reprojected reads and composition cost. They separate input publication from display FPS.

## Verification

- Offline debug build: BUILD SUCCESSFUL in 21s; version 0.3.52-adapter / code65.
- APK name SleepyGlass and original application ID confirmed using aapt2. apksigner verification passed with the same certificate SHA-256 as 0.3.50 and 0.3.51: `9f498710716b1b47be509a80b24404f4c5ea08a3dd327a4607e4b6afac000f0c`.
- Installed on C6HMSCOBZPMZPBEY. dumpsys reports code65; the installed base APK SHA-256 equals the local delivery file. Copy also sent to Download.
- Repeated the six-swipe gesture sequence. `sleepyglass352-swipe-after.json` reports version 0.3.52, visible top/bottom panes, zero visible resets and 32 changed pane publications from the motion path in its short 645ms metrics window. Read latency in that window averaged 13.38ms, but the contents and reporting windows differ from the old capture, so this is not a controlled speedup comparison.
- `sleepyglass352-after.png` is the actual Douyin feed with top and bottom glass visible after switching. Runtime entries and screenshot confirm the update is active. No module/host process crash appeared in the captured device crash buffer.
- Full dark/light coverage, long rapid-swipe sessions, photo transitions and live switching still need user acceptance. No stable display FPS or percentage improvement is claimed. No automated test suite was added or run.

Delivery: `outputs/SleepyGlass-0.3.52-debug.apk` in the workspace root. SHA-256: `a27ba51014adefb5bfd295f5ff26632d25c77be0dbdd3737f0a2e74fa6e857c9`.
