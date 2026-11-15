# SleepyDYYT current validation — 2026-11-16

- Current module: 0.3.23-adapter / code36. `:douyin-module:assembleDebug` succeeded (2026-11-16).
- No test suite was added or run in this integration.
- This version was built and installed with adb install -r, preserving app data; package manager reports code36. A copy was also transferred to phone Download. No visual/interaction acceptance has been performed on 0.3.23; 0.3.21 remains the historical geometry diagnosis.
- 0.3.22 user-reported subpage crashes were confirmed in the crash buffer: IllegalStateException, Card material backdrop is required, from CustomizationSettings -> ModuleGlassButton. All subpages share an out-of-card Back button. 0.3.23 provides the base backdrop at page scope while SettingsCard keeps its own override. This corrects the recorded missing-provider path; device interaction remains pending.
- 0.3.21 long-press geometry captured the pager shrinking from 2800px to 2628px after bottom navigation temporarily disappeared; source now retains the established viewport through temporary hiding and focus changes. Final behavior remains unverified.
- Settings routes now belong to the app screen, with full-row click targets. Subpage taps, Back behavior, drawer native actions, comment video/photo geometry and long-press speed need device confirmation.
- Dock now defaults to icon + text (saved explicit styles remain), using pinned Lucide VectorDrawables. Message badges follow native unread visibility as red dots, with no numerical message badge. Device acceptance remains pending.
- Optical edges/shadows, all four Dock styles, hidden/all-hidden entries, dynamic images, multiple photos, live transitions and sustained frame time remain pending.
- 60Hz is a scheduling target, not a measured stable display rate.
- Private captures and device logs stay local. No hosted workflow, release or tag is configured.
- The validation below belongs to the original library publication and is not a current-module test result.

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
