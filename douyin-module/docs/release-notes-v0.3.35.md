# SleepyDYYT 0.3.35 — seek-bar runtime condition fix / code48

- User reports 0.3.34/code47 installed but the progress bar did not move. The exact `ProSeekBarView` / `weu` translation logic had been placed inside the broad viewport-layout mutation, which is gated during player touch/comment transitions.
- Moved the narrowly scoped seek-bar correction into its own pass, independent of the larger viewport freeze, while retaining the exact class/resource/host guard and teardown restoration.
- ARM64 Ubuntu debug build succeeded with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0; metadata confirms code48 / 0.3.35-adapter. APK SHA-256: `9e89e8a228ee30eb6db6c504a5e9dd533a7e85c3f765775281f5cb9cbdbac7a1`.
- On-device visual/seek-touch acceptance pending.
