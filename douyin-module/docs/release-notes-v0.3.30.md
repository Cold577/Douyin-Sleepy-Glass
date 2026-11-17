# SleepyDYYT 0.3.30 — code43

- Incremented the module version for the feed seek/progress control overlap fix.
- When the feed pager extends beneath the translucent bottom Dock, recognized horizontal progress/seek controls inside the feed pager are raised only by the measured overlap plus a small gap; their original translation is restored when the layout is restored.
- Build: `:douyin-module:assembleDebug` succeeds on the phone's ARM64 Ubuntu environment with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0.
- No device-level visual or seek-touch acceptance has been performed for this change. The debug APK uses a local debug key and may not update an existing install signed with another key.
