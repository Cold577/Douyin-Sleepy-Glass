# SleepyDYYT 0.3.37 — stable progress placement / code50

- User reports the progress bar jumps vertically after the previous fixes.
- Replaced per-scan incremental correction from clipped visible bounds with an absolute target translation calculated from the view's unshifted screen geometry and the Dock top. This avoids accumulating or alternating corrections across layout/clip passes.
- Only targets Douyin 41.0.0 `ProSeekBarView` resource entry `weu`; moves just enough to clear the Dock top by 8dp. Original translation is restored during teardown.
- Debug build succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0; metadata confirms code50 / 0.3.37-adapter. APK SHA-256: `2f74198a135535dc02ef4847bc9488c014b05b2b0a04aa13cb2fb7b152088e66`.
- On-device visual/touch verification pending.
