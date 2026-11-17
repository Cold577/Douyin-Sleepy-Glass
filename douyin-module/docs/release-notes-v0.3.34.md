# SleepyDYYT 0.3.34 — progress bar placement fix / code47

- Runtime diagnostics identify Douyin 41.0.0's native progress widget as `ProSeekBarView` resource entry `weu`, bounds [0,2593][1280,2663]. It is a child of `DProSeekBar` under `MainBottomTabContainer`; the Dock spans y=2572..2744 and `BottomSpace` starts y=2628.
- The adapter now targets only that exact view under the native bottom-tab host and translates it upward until its visible lower edge is 8dp above the replacement Dock. Original translation is retained and restored on adapter teardown/layout disable.
- Debug build succeeded on ARM64 Ubuntu; metadata confirms code47 / 0.3.34-adapter. APK SHA-256: `280b65bc6ca92428823476aa9dcf3455ccba1f95687a8197870d1f57d17d4b46`.
- On-device visual and seek-touch acceptance pending.
