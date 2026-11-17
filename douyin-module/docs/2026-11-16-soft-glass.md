# SleepyGlass — 0.3.51

User direction: rounded liquid glass throughout Douyin, in dark and light scenes; circular singleton accessories; a narrower, substantial Dock; a drawer visibility switch; custom accent color; steady shortcut glass and less unnecessary work.

- Retain Sleepy shader and spring implementations. Use one host Pill family for top parts, drawer, bottom and accessories: clearer center, less haze, stronger curved refraction and neutral soft rims. Black stays neutral, with visible glass highlights. User blur/refraction overrides remain supported.
- A singleton right accessory has equal width and height; multi-action groups retain the joined capsule. The host Dock fits its lens to its smaller destination cells and caps each at 58dp, while retaining configured height. A single destination also uses a circular body.
- Drawer and accessory press feedback use Sleepy GlassPressMotion, with a small round expansion and velocity-preserving release. Their optical growth does not enlarge hit targets. Respect MotionDurationScale and stop frame work when idle.
- `top_drawer` defaults true. Switching off removes the button and its width reservation and closes any open drawer. Native navigation remains available.
- `accent_color` accepts six hexadecimal RGB digits, with presets and a custom input in Glass and Color settings. `selected_accent` controls whether the chosen color is used; native unread dots retain their existing meaning. All selected glyph layers consume the same color.
- A configured shortcut retains its material and slot while a native action target is temporarily absent; only its enabled state changes. The presentation callback stays stable and dispatches to the latest native target. Never dispatch to an obsolete page as a fallback.

## Settings and rendering work

- The application display name is SleepyGlass in the launcher, module list, home page and About page. Package identity remains `io.github.cold577.sleepydouyin` for updates.
- Settings are grouped into Glass and Color, Top Bar and Drawer, Dock and Buttons, Content and Entries, and Labels. Dock subgroups separate appearance, accessory buttons, foreground layers, haptics/immersive layout and compatibility. Global accent controls are alongside material settings. Detailed foreground switches are kept in Dock settings instead of repeated on Home.
- The last settings section offers Restore All Defaults with a confirmation dialog. It resets every LayoutOptions key and user-facing boolean/set preference, removes the private custom button image and changes its revision so a running host invalidates the cached image. One preference transaction retains discovered channel names and runtime reports. Reset work runs on IO and reports persistence failure. Existing user settings have not been reset during development.
- Settings scrolling is observed with snapshotFlow outside composition; scroll pixels no longer restart a page-wide LaunchedEffect through a composition read. Installed-host metadata is cached until lifecycle resume rather than queried for every preference change.
- Equal pane appearance, Dock spec, region and visibility updates return early. Pre-draw still follows host geometry every frame. Coordinate scratch objects are retained instead of allocated per pane per frame. The three top panes share one native container, so pre-draw clears that container once instead of three times. Native media/comment layout behavior is preserved.

## Package checks — 2026-11-16

- Offline `:douyin-module:assembleDebug --no-configuration-cache --console=plain`: BUILD SUCCESSFUL in 6s; version 0.3.51-adapter / code64.
- `aapt2 dump badging` confirms `application-label:'SleepyGlass'` and the existing package identity. `apksigner verify` succeeds; certificate comparison with the delivered 0.3.50 package is recorded separately.
- Packaged Xposed java_init.list, module.prop and scope.list contain no CR bytes. `git diff --check` passes. Impeccable scoped detector reports `[]` for customization and accent controls. No test suite was added or run.
- Delivery: `outputs/SleepyGlass-0.3.51-debug.apk`; SHA-256 `3a2f94190e7d0c0dbf8536d0cfca5e1ade5ff9605576c019f6757bf38ae87f1a`.
- The phone reconnected after packaging. Installed with `adb install -r`; dumpsys reports code64 and the installed base APK SHA-256 equals the delivery hash. A copy was pushed to the phone's Download folder.
- The app renders the new display name and setting groups. The reset action is visible at the bottom of Settings; tapping it displays the confirmation dialog, which was cancelled. Actual reset execution was not exercised against the user's preferences. Evidence: `sleepyglass351-settings-root-new.xml`, `sleepyglass351-latest.png`, `sleepyglass351-reset-ui.xml`, `sleepyglass351-confirm-ui.xml` and `sleepyglass351-confirm.png` in outputs.
- The restarted host reports 0.3.51-adapter, top and bottom Dock bindings, visible panes and successful source reads. One read during an app switch reported `sampling paused` and hidden panes; resuming produced a successful source-read report with visible panes. The final screenshot caught an app-switch transition to module settings and is not a Douyin visual acceptance image. Full dark/light host appearance and switching regressions remain unverified.
- No app/host crash was found in the captured crash buffer. Frame-duration diagnostics are recorded in `sleepyglass351-runtime.json`; they are not display FPS, and no before/after performance comparison or stable-60fps claim is made.
- Evidence: `outputs/sleepyglass351-build.txt` and `outputs/sleepyglass351-package-verification.json` in the workspace root.
