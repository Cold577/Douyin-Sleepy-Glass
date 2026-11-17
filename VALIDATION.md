# SleepyLiquid 0.3.66 current build — 2026-11-17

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
