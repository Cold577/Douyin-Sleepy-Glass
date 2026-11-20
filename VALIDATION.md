# SleepyLiquid 0.3.85 — 2026-11-20

- Signed release 0.3.85 / code 99 assembled, passed APK signature and Xposed metadata checks, and was installed as an in-place update. The installed APK SHA-256 matched `9a4336244f78bf2f0aaa37451090ada65c484c32f8d359c87fe2d47d520b6899`.
- Tests did not measure the new rendering modes on a device. Visual behavior during vertical feed swipes and horizontal Dock drags, frame pacing, and power use still require device observation.

---

# SleepyLiquid 0.3.73 — 2026-11-19

- Added one-tap diagnostic ZIP sharing from Home → Diagnostics, with basic reporting available without Root. See the [diagnostic export and device findings](douyin-module/docs/2026-11-19-0373-diagnostic-export.md).
- Release 0.3.73 / code 87 assembled and matched the existing signing certificate. 16 KiB ZIP alignment verified. APK SHA-256: `330e7f8667216c88a65410c3b592508ca6510a2e11edf6b2df24e46a05644f7d`. The new export flow was not exercised on a phone in this turn.

---

# SleepyLiquid 0.3.72 — 2026-11-19

- Added structural resource and player bindings for the supplied Douyin 41.2.0 / 410201 APK. All 54 role matches have direct ID declarations in paired compiled XML. Resource profiles for 41.0.0 and 41.1.0 remain available.
- Release assembly succeeded. Delivery APK: 0.3.72 / code 86, 26,363,450 bytes, SHA-256 `4de65665cc3372ebf4b60599ca5414dd8def491d12568580aac64f1b5e2c6f6f`. APK Signature Scheme v2, official signer continuity, and 16 KiB ZIP alignment verified.
- No device installation or runtime checks in this turn. DYLT's two listed standard-package builds are mapped; the two Lite builds still require matching APKs. [Compatibility evidence](douyin-module/docs/2026-11-19-0372-douyin-4120.md).

---

# SleepyLiquid 0.3.71 — 2026-11-19

- Added two independent, default-off switches under Settings → Content and entries → Home videos: hide the author's daily-story marker/ring, and hide the bottom-right Listen to Douyin entry.
- Decompiled the supplied 41.1.0 avatar-ring and listen-entry presenters and compared compiled XML with 41.0.0. Five verified semantic roles extend the existing map to 54; unknown resource tables still resolve to zero. The controller uses the existing feed scan and refreshes only tracked targets before draw. No shader, player or sampling changes.
- Release assembly succeeded in 29s; version `0.3.71` / code85. APK v2 signature matches official 0.3.70; 16 KiB ZIP alignment passed. Package is `io.github.cold577.sleepyliquid`, non-debuggable.
- Delivery APK: 26,363,450 bytes; SHA-256 `d6ac5c03828f101fc8db0a841c099f457b83706863364adc1b1e9d1cdab96ed4`. Delivery and build hashes match. ADB covering installation returned `Success`; no settings were cleared.
- No tests or phone UI actions were performed. User acceptance of visibility, rebind and restoration remains pending. The existing Lint Vital exclusion is retained. [Implementation and evidence](douyin-module/docs/2026-11-19-0371-feed-entry-switches.md).

---

# SleepyLiquid 0.3.70 build — 2026-11-18

- Read-only device logs confirm 0.3.69 injected and selected the 41.1.0 feed Surface binding, but both navigation panes were missing and no samples completed. Device view IDs show that the same-name resource migration selected unrelated controls. No phone UI actions were performed.
- Replaced lookup with 49 role mappings from compiled-layout correspondences, with three resource-table identity anchors. Recommendation/collection hiding, the seek bar and chat markers now use the same versioned map. Unrecognized tables do not reuse old IDs.
- Final release assembly succeeded in 15s. Version `0.3.70` / code84, package `io.github.cold577.sleepyliquid`. APK v2 signature and 16 KiB alignment passed; certificate matches official 0.3.68/69 (`44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`).
- Delivery APK: 26,363,450 bytes; SHA-256 `e3f1706480e59b823a3cdf2683296f411d8a5aae8bfe6e687980002580a3b13b`. Copied artifact hash matches the build. ADB covering installation returned `Success`; settings were not cleared. Xposed scope/entry metadata and the shader hash match the source.
- After the user reopened the host, read-only diagnostics report the 41.1.0 table with `resolved=49/49`, both panes visible, all three top parts present, and 3,602 completed producer samples in the retained snapshot. Top and bottom content revisions are nonzero, with zero visible resets. Logs show continuous successful reads. This confirms restored attachment and input publication on this phone; it does not establish visual acceptance, frame-rate guarantees, or every scene.
- No tests were added or run. The existing Lint Vital exclusion remains; no lint success is claimed. Other 41.x channel packages and remaining lag/black-band reports are not established fixed. [Details](douyin-module/docs/2026-11-18-0370-resource-roles.md).

---

# SleepyLiquid 0.3.69 build — 2026-11-18

> Device feedback disproved the same-name resource migration below. This build did not mount either pane on the user's 41.1.0 phone; use the 0.3.70 role correspondence above.

- Inspected the supplied Douyin 41.1.0 / 410101 APK (SHA-256 `ac3291eae4f8f4f218bc657afd93576e2fb31b6334e37b1c63f29ccc3cfb853c`). Both APKs retain the 42 resource entry names used by the adapter; 39 numeric IDs differ. All host-ID references now resolve names with cached integer fields. Updated feed and live Surface binding candidates use inspected classes with type/signature checks.
- Release assembly passed; version `0.3.69` / code83, application ID `io.github.cold577.sleepyliquid`, non-debuggable. V2 signature matches the dedicated official 0.3.68 certificate (`44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`). ZIP alignment, Xposed metadata and shader checks passed. Delivery copy hash matches the build.
- APK SHA-256 `02456dfcaa716ceede383447576a1df32764aa64d6ff25ed365f710ac5a98c9c`; 26,347,070 bytes. No tests or device UI operations were run. The existing Lint Vital exclusion remains.
- 41.1.0 runtime acceptance is pending. The other-device 41.0.0 / 410001 APK and injection logs remain unavailable; this build does not establish a fix for that report or support for all 41.x builds. Existing group-purchase black bands and intermittent Dock lag remain unconfirmed. [Details](douyin-module/docs/2026-11-18-0369-douyin-4110.md).

---

# SleepyLiquid 0.3.68 build — 2026-11-18

- The user's 0.3.67 screenshot shows the Dock still obscures the chat input. A read-only hierarchy inspection of the current chat shows `EditText / msg_et` inside `mxl` and `mwq`; the implementation now recognizes that visible input and also observes `RipsChatRoomFragment` start/stop. Input contents were not read into the report.
- Release assembly and v2 signature verification passed. Version `0.3.68-adapter` / code81 was installed on the connected phone. APK SHA-256 `0963e23c3e86feaa814d877fcc0e97bacb78f420f4933ed24aa659edde3e214b`; size 26,347,074 bytes. Lint Vital retains the earlier exclusion.
- The user will restart Douyin and validate visibility and return behavior. No automated tests or interactive device tests were run. [Details](douyin-module/docs/2026-11-18-0368-chat-dock.md).

---

# SleepyLiquid 0.3.67 build — 2026-11-18

- Release assembly succeeded; version `0.3.67-adapter` / code80, application ID `io.github.cold577.sleepyliquid`. No tests or phone UI operations were run.
- Chat input-panel recognition hides retained homepage glass and its Dock touch carrier, and pauses sampling while covered. Device acceptance is pending.
- Douyin windows, module settings and settings dialogs request 60–120 Hz using supported modes at the current resolution, with a public-API fallback when min/max fields are inaccessible. Sampling follows actual display cadence. Actual rendering FPS is not guaranteed or measured.
- Non-debuggable APK; v2 signature verified with the existing certificate. SHA-256 `c71e3dbc9838b50e93e2ae7551a95c3f051169f4ac6340495210283fe7bdc38a`, size 26,330,690 bytes. Copied APK matches build; shader and Xposed metadata checks passed.
- ADB has no connected device; not installed. Existing Lint Vital exclusion and unresolved group-purchase black bands remain. [Full build record](douyin-module/docs/2026-11-18-0367-chat-and-refresh-range.md).

---

# SleepyLiquid 0.3.66 build — 2026-11-17

- `:douyin-module:assembleRelease --offline --no-configuration-cache --console=plain -x :douyin-module:lintVitalRelease` succeeded with JDK 17 and Android SDK 37. No automated tests or phone UI/performance tests were run, following the user's request to test personally.
- Version `0.3.66-adapter` / code79; application ID `io.github.cold577.sleepyliquid`. APK v2 signature verified with the existing local certificate. Release debugging is disabled.
- APK SHA-256 `5dbc1c1ba85676c9f48d8d65f2a622f3621adb4573ded02b0e626662fc29a48d`, size 26,330,690 bytes. Packaged shader matches the runtime source and Xposed metadata is present.
- The latest composition scheduling, conservative opaque-layer selection and cancellable settling scans require user device validation. No measured speedup or stable 90 FPS claim is made.
- Homepage group-purchase top/bottom black bands remain unresolved. Lint Vital is excluded because PrivateApiDetector crashes parsing the valid host DEX class `X.1E0b`; no lint success is claimed.
- Full change and verification scope: [0.3.66 build record](douyin-module/docs/2026-11-17-0366-latest-frame-publication.md). Historical sections below describe earlier builds.

---

# SleepyDYYT 0.3.38 feed control placement — 2026-11-16

- Integrated the supplied 0.3.37 source bundle. Saved 41.0.0 layout evidence shows the feed pager is hosted beside `bottom_space`; relying on the obfuscated `ABOVE` rule ID could skip the viewport and foreground adjustment.
- The pager now anchors to its observed feed parent; caption/search/action foreground adjustment runs independently of the pager rule mutation. The progress bar has one absolute `ProSeekBarView / weu` placement path after the viewport pass, so a second incremental pass cannot overwrite it.
- `:douyin-module:assembleDebug --offline --no-configuration-cache --console=plain` succeeded on Windows with JDK 17 and Android SDK 37.0.0.
- Version 0.3.38-adapter / code51. APK size 33,827,569 bytes; SHA-256 `a2a3800e042f9d829cee26cfd90f38405251909e75d76d329c4c240dbcc2b203`.
- V2 certificate SHA-256 matches the existing 0.3.29 debug APK: `9f498710716b1b47be509a80b24404f4c5ea08a3dd327a4607e4b6afac000f0c`.
- No test suite run. ADB currently detects no phone; on-device progress placement, caption clearance and seek-touch acceptance remain pending.

---

# SleepyDYYT 0.3.37 stable progress placement — 2026-11-16

- User reports the progress bar still jumps vertically. Changed seek placement from incremental correction based on clipped visible bounds to a stable absolute translation computed from the unshifted screen geometry each scan.
- Exact target: `ProSeekBarView` resource `weu`, translated only as much as needed to keep its bottom 8dp above the Dock top. Original translation is retained for teardown; when Dock geometry changes, the stable target is recomputed without accumulating offsets.
- Based on code46 report: seek bounds [0,2593][1280,2663], Dock [0,2572][1280,2744].
- `:douyin-module:assembleDebug` succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0; metadata confirms code50 / 0.3.37-adapter.
- APK SHA-256: `2f74198a135535dc02ef4847bc9488c014b05b2b0a04aa13cb2fb7b152088e66`.
- Device visual/touch verification pending.

---

# SleepyDYYT 0.3.33 overlay diagnostic build — 2026-11-16

- Direct read-only screen inspection confirms Douyin's accessibility progress bar center at y=2628 in a root [0,0][1280,2800], while the bottom Dock occupies [0,2572][1280,2744]; the bar is within the Dock region. Focus-mode controls also appear at y=2714.
- The progress widget was not included in the prior report because it may be hosted outside VideoViewHolderRootView. This build expands bottom-quarter geometry capture to the whole decor view hierarchy, including narrow classes with `progress`/`seek` in the type name.
- `:douyin-module:assembleDebug` succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0; metadata confirms code46 / 0.3.33-adapter. APK SHA-256: `9ad37b5349f2d4b87d8adac7e76627aa733bfcb91f775e0968ecfc37dd511c78`.
- No content text, frames, captions or IDs are collected. Device install pending.

---

# SleepyDYYT 0.3.32 diagnostic build — 2026-11-16

- User runtime report for code44 had exactly 32 candidates, matching the collector cap, and ended at y=2572 while root bottom was y=2800. This confirms the lowest screen region was omitted from the report.
- `:douyin-module:assembleDebug` succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0. Output metadata confirms versionCode 45 / versionName 0.3.32-adapter. No tests run.
- Device install and expanded report capture pending.
- Collector now focuses on the bottom quarter, allows up to 64 candidates, and includes the Dock bounds and per-candidate overlap flag. It records only view class/resource IDs/geometry/translation, not content text or pixels.
- No visual fix is claimed until the actual seek/progress control is identified from the expanded report.

---

# SleepyDYYT 0.3.31 diagnostic build — 2026-11-16

- User screenshots confirm module connection at 0.3.30/code43 and Douyin 41.0.0; the reported seek-bar offset was not effective.
- `:douyin-module:assembleDebug` succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0. No test suites added or run.
- VersionCode 44 / versionName 0.3.31-adapter. Device install and layout report capture are pending.
- This build adds an in-app report of lower-feed thin/wide view class names, resource IDs, screen bounds and translation only. It does not collect video frames, visible text, captions or content IDs. The report appears on SleepyDYYT Home after a video feed scan and can be copied for diagnosis.
- No new visual offset is claimed; the previous guessed seek-track offset did not take effect and is retained only pending actual control identification.
- Debug APK uses the same local debug signing key used by this phone build environment. Device install and report capture are not yet verified.

---

# SleepyDYYT 0.3.30 current validation — 2026-11-16

- `:douyin-module:assembleDebug` succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0. No test suites added or run.
- VersionCode 43 / versionName 0.3.30-adapter. APK SHA-256: `eb467d7550060520b5197907a5de1bcadf7aea438bf0931d95dd059f6d53d986`.
- The seek-control name-based offset did not take effect on the user's device; this approach was unverified and is superseded by runtime layout diagnosis.
- Prior 0.3.29 drawer and Dock changes are retained. No stable60FPS claim.
- Historical sections below refer to earlier versions.

---

# SleepyDYYT0.3.28 current validation — 2026-11-16

- `:douyin-module:assembleDebug` succeeded. No test suites added or run.
- Code41 installed preserving preferences; preferences SHA-256 unchanged. Phone Download APK SHA-256 matches the build. Host explicitly launched; these facts do not establish UI acceptance.
- Menu/search restore the pre0.3.26 optical size,8dp inward position,0.72 glyph scale and Sleepy Regular material. The drawer has a circular40dp body inside a48dp touch target; existing channel choices remain in an adjacent independent Dock. Both form the middle group. Its width includes48dp drawer target,8dp spacing and42dp per configured channel.
- Bottom shortcut and detached profile share one Sleepy Pill surface with a subtle separator. Each target remains independent: shortcut is a button; profile retains tab selection semantics and its native callback. Additional enabled publish/profile artwork uses the same accessory group; saved visibility and labels remain inputs. No cross-action sliding selection is introduced.
- Pending: actual circle/choice boundaries and target spacing, scaled/count variants, drawer anchor and full grid, shortcut/profile taps and artwork, font scale, comments, speed-press, live and photo performance acceptance. No stable60FPS claim.
- Historical sections below refer to earlier versions.

---

# SleepyDYYT0.3.27 current validation — 2026-11-16

- Current module:0.3.27-adapter/code40. `:douyin-module:assembleDebug` succeeded. No test suites added or run.
- Installed preserving preferences; package manager confirms code40. Preferences hash unchanged and phone Download APK SHA-256 matches the build. Host explicitly launched; installation does not establish interaction acceptance.
- Top menu, channel Dock and search form a centered group. Side glass is32dp; channel body34dp; drawer icon16dp. Native side-button touch hosts follow the new centers and retain their original transforms for teardown. Saved count, width, scale, hidden items and ordering remain inputs.
- Drawer is144dp wide, with two columns,48dp touch rows and8dp padding; height calculation uses the same constants as Compose. Its left edge follows the top menu and its top follows the channel body. Outside and Back handling retain the existing callbacks.
- A lighter neutral Sleepy Pill supplies the actual top/drawer blur and refraction. Inner chips use a thin outline and quiet selection/press fill, without separate optical layers. Bottom and settings Dock defaults are unchanged.
- Pending: full channel grid on moving light/dark backgrounds, side/row clicks, outside/Back dismissal, increased font size and hidden/count/scale variants. Prior comment, speed-press, live and photo performance acceptance remains pending. No stable60FPS claim.
- Historical sections below describe earlier versions only.

---

# SleepyDYYT0.3.25 current validation — 2026-11-16

- Current module:0.3.25-adapter/code38. `:douyin-module:assembleDebug` succeeded. No test suite was added or run.
- Installed preserving data; package manager confirms code38. Preferences file hash is unchanged across installation. Phone Download APK SHA-256 matches the built artifact. The module activity was launched; these facts do not prove UI behavior.
- Settings color mode, channel mode, bottom icon style and shortcut action use the same Sleepy production Dock as navigation: one shared platter, moving lens and original saved option keys. Four choices remain one row, with no prefixed checkmark competing for label width.
- Inline Docks defer consumption until horizontal drag ownership; a dominant vertical gesture cancels the Dock preview and yields to page scrolling. Main navigation keeps its previous gesture policy. Keyboard and semantic activation still use the same selection callback.
- Pending: actual click/drag/vertical-scroll behavior, text and optical boundaries across font scales/themes, and all0.3.24 device-acceptance items below. No stable60FPS claim.
- The following section is historical0.3.24 evidence, not current0.3.25 runtime acceptance.

---

# SleepyDYYT current validation — 2026-11-16

- Current module: 0.3.24-adapter / code37. `:douyin-module:assembleDebug` succeeded.
- No test suite was added or run. The Impeccable mechanical detector returned an empty finding list for the changed settings screens/buttons; that is not a runtime UI check.
- Installed with `adb install -r`; package manager confirmed code37. The preferences file hash was unchanged across installation. Download copy SHA-256 matches the built APK.
- Relaunched host reported this version with grouped Dock, native destinations 首页/商城/消息/我, and 首页 selected. Source updates were recorded before focus loss paused sampling. These observations prove module loading and source publication, not that the detached profile click works.
- Source correction: the inactive group's selected index stays−1; optical motion alone clamps to a valid position. A detached single item can now reach the callback instead of being suppressed as already selected. Original indices are preserved after filtering and renaming.
- Settings root backdrop provider remains present. Subpages have their own Back/title, hide the app navigation Dock, reserve keyboard/system insets, and show selected controls explicitly. Drawer uses two columns and body bounds rather than optical overflow.
- New preferences: custom round-button image, profile replacement, native current-item quick action, control drop, and bounded height/offset sliders. Defaults preserve existing navigation choices; the new behavioral switches start off.
- Chat/input and comment gating, closing-animation layout freeze, native badge clearing guard and new settings interactions require device acceptance.
- All15 Lucide SVG/vector file hashes match provenance. APK retains the original Lucide license. User images, captures, logs and credentials are excluded from source publication.
- Pending: detached profile click; subpage controls and Back; artwork import/reset; profile replacement; all quick actions; drawer touch/dismissal; chat and comment geometry; long-press speed; multi-photo and live transitions; sustained frame times.
- 60Hz is a scheduling target. No stable60FPS or iOS optical equivalence is claimed. No hosted workflow, tag or Release is created.
- Earlier0.3.22 subpage crash was confirmed as a missing control backdrop. The0.3.23 provider correction is retained; the new user screenshot showed a subpage, but no comprehensive interaction pass was performed.

---

# Initial experimental source validation

Validated on 2026-11-14 before initial public publication:

- JDK 17 target, Android SDK 37, installed Gradle 9.8.2, no project-local SDK paths committed.
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug`: passed.
- Runtime host tests: 38 tests across five classes, zero failures/errors. These cover numerical motion endpoints, parent motion, foreground selection and hysteresis; they do not prove complete visual parity.
- Sample APK installed and launched on a physical PKX110 / Android API 36. Host and installed APK SHA-256 matched. Four synthetic backgrounds (grid, saturated stripes, contrasting blocks, layered hills) were inspected in light and dark themes, with direct and held motion input. The pane visibly responds to the recorded background. A dark-theme title contrast issue found during inspection was fixed and the sample rebuilt.
- Imported runtime manifest: all 34 source/resource hashes match the recorded Sleepy commit. Official backdrop baseline: 30 of 34 files unmodified; four locally documented adaptations.
- Source scan excludes credentials, developer-local paths, build outputs, APKs and device captures.

The initial build exposed and corrected a graphics-layer CompositingStrategy import in the independent backend. The app still uses its separate existing backend. No iOS native equivalence, every-frame timing match, full production-control extraction, API 26 device acceptance, package release or Maven distribution is claimed.

No hosted workflow is configured for this initial source publication. Contributors can run the focused commands in README and CONTRIBUTING; a successful source build is separate from device optics acceptance.
