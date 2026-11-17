# SleepyDYYT 0.3.33 — overlay layout diagnostic / code46

- Read-only screen inspection observed the accessibility progress bar at vertical center y=2628 in a 2800px decor root; the Sleepy Dock bounds were y=2572..2744, confirming vertical overlap.
- Added bottom-quarter metadata collection across the full decor tree, not only descendants of the feed item; narrow progress/seek-related widget classes are retained.
- Report fields remain technical geometry only: simple class/resource-entry names, screen bounds, translation, parent type and dock overlap. No user content or image data is captured.
- Build and runtime class identification pending. This remains diagnostic, not the final position fix.
