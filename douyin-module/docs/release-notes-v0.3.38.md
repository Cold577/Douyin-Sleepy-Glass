# SleepyDYYT 0.3.38 — stable feed controls / code51

- Import the 0.3.37 source update and correct the pager host matching: the feed pager's `ABOVE` anchor is not consistently the `bottom_space` resource ID. The adapter now scopes to the observed 41.0.0 feed parent and bottom-space sibling, then anchors the pager to the parent bottom so video media extends behind the glass Dock.
- Raise the feed foreground (caption, related-search row and action column) whenever that native feed host is present. It no longer depends on successfully matching one obfuscated `ABOVE` target, which previously skipped the lift.
- Keep a single progress-control positioning path. Apply the absolute `ProSeekBarView / weu` target after the general viewport pass, so the older 4dp incremental pass cannot overwrite the 8dp stable target. Restore its original translation when the adapter is torn down or bottom glass is disabled.
- Windows debug build succeeded with JDK 17 and Android SDK 37.0.0. On-device placement and seek-touch acceptance remain pending.
