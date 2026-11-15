# SleepyDYYT current validation — 2026-11-15

- Current module: 0.3.17-adapter / code30; `:douyin-module:assembleDebug` succeeded.
- New renderer production source hashes are recorded in provenance/runtime-import.json.
- No test suite was added or run in this integration.
- ADB has no connected device; this build has not been installed or visually accepted.
- 0.3.16 phone observations are historical evidence only. Stable60FPS and live/photo transitions remain pending.
- No GitHub Actions workflow, release, or tag is configured for this project.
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
