# SleepyDYYT 0.3.36 — seek overlay targeting fix / code49

- User reports code48 did not move the progress control. The code48 seek correction required the view to be a descendant of `MainBottomTabContainer`; the code46 report confirmed overlap but did not prove that parent-child ancestry.
- Removed the ancestry restriction. The fix now targets only `ProSeekBarView` with resource entry `weu`, and only when its visible bottom overlaps the Dock top; it translates the control to clear the Dock by 8dp and restores original translation on teardown.
- Debug build succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0; metadata confirms code49 / 0.3.36-adapter. APK SHA-256: `e1c8ca4a493a7d4f37693c28fa1ae0d04ed48a20b4d692a90bf6bd9f806541db`.
- On-device verification pending.
