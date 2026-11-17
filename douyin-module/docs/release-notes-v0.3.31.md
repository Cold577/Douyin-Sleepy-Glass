# SleepyDYYT 0.3.31 — diagnostic build / code44

- The previous name-based progress-control offset did not change the position on the user's device. This release does not claim to fix the position.
- Added a bounded runtime layout report for thin/wide controls in the lower visible feed item: class name, resource ID, bounds, translation and parent class. It deliberately excludes rendered frames, view text, captions, accessibility descriptions and content IDs.
- The report is sent only from the scoped Douyin process to the module's settings provider and displayed on the SleepyDYYT Home page with a copy action. It updates while a feed item is scanned.
- Build/device validation pending.
