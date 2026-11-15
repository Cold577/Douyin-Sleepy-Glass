# SleepyDYYT drawer and layout controls

User-approved scope: configurable top drawer, smaller balanced side icons, thicker bottom Dock and all retained styles. Use Sleepy materials and native Douyin actions, preserve saved settings and app data.

1. Shared bounded preferences: top expanded/collapsed/hidden; visible count; menu/search visibility; inline/drawer ordering; top width/scale/vertical offset. Bottom text/icon/icon+text/grouped styles; height/offset; hidden destinations; labels; native publisher visibility; haptics and accent. Material auto/light/dark, blur and refraction.
2. Native channel selection remains authoritative. Grid opens an in-window drawer below the top bar. Drawer samples its own local background, closes on selection/outside/back/pause, and invokes retained native targets. Individually hidden channels remain hidden.
3. Grow bottom glass upward without changing the video viewport. Preserve real destination mapping and unread state; never invent a favorite route. Draw menu/search at 18dp inside unchanged hit targets.
4. Expose controls on separate material, top, bottom, entries and labels settings pages using Sleepy buttons/toggles. Unsupported custom avatar import is omitted.
5. Diagnose long-press speed with bounded geometry/focus traces before changing playback behavior. Keep touch observation read-only.
6. Build APK, defer phone installation while the user charges the device, document actual device evidence and remaining unverified cases, package artifacts and save clean source to authorized private repository. Do not run or add test suites.

Prior pending issue: native comment video/photo scale needs a same-item comparison. Optical endpoint clipping changes must be visually checked; build success alone does not establish visual correctness.

2026-11-16 follow-up: use official pinned Lucide vectors; default Dock to icons + labels, preserve explicit saved text styles, render message unread state as a small red dot. Subpage route and focus/temporary-hide viewport changes are implemented but await physical-device confirmation.
