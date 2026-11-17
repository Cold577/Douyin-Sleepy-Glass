# SleepyDYYT 0.3.32 — expanded feed layout diagnostic / code45

- The code44 report returned exactly 32 candidate views and ended well above the root bottom; the configured candidate cap had omitted the lowest seek-control region.
- The collector is now restricted to the last quarter of the screen, can include up to 64 thin/wide candidates, and records the actual Dock bounds plus an overlap flag per candidate.
- Only technical view metadata is recorded: class and resource entry names, bounds, translation and parent class. No video frames, user-visible text, captions or content IDs are included.
- `:douyin-module:assembleDebug` succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0; metadata confirms code45 / 0.3.32-adapter.
- Device install and expanded report capture pending. This is diagnostic only; no seek-bar position fix is claimed.
