# SleepyDYYT0.3.29 current validation — 2026-11-16

- `:douyin-module:assembleDebug` succeeded. No test suites added or run.
- Code42 installed preserving preferences; preferences SHA-256 unchanged. Phone Download APK SHA-256 matches the build. Host explicitly launched. No complete UI acceptance claimed.
- Drawer circle and channel capsule now meet at their optical edges. The round body shifts4dp inside its existing48dp touch target; the group has no inter-control layout gap. Separate circle and capsule geometry is retained, along with the existing click/selection callbacks.
- Group width uses the smaller of the saved channel count and the currently unhidden native channel count, so hidden channels reserve no blank slots. Menu/search restore and shared bottom accessory capsule from0.3.28 are retained.
- Pending: actual joined contour and seam on light/dark moving scenes; drawer/channel/accessory clicks; outside/Back dismissal; font/scale/count variants; prior comment, speed-press, live and photo performance scenarios. No stable60FPS claim.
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
