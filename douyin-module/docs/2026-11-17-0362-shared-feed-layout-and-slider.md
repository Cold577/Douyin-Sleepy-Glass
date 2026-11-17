# SleepyLiquid 0.3.62 implementation record

Date: 2026-11-17. Baseline: delivered 0.3.61-adapter, code 74.

## User report and findings

The image `图片 2026-11-17 1511.png` reports missing top and bottom glass on friend-shared home-feed videos, icon presentation problems, overlapping About content and Dock, and unsatisfactory settings transitions and sliders. The user requests Sleepy's motion and slider implementation and asks to evaluate the phone themselves.

The presentation gate previously hid all home panes for any visible EditText in the lower screen, regardless of focus or keyboard state. An idle inline reply field therefore satisfies the same predicate as text entry. This is a concrete false-positive path consistent with the shared-video screenshot; no device hierarchy for that screenshot was captured. About's source buttons were adjacent with no separating gap, and its scrolling viewport extended behind the Dock. A legacy bitmap icon allowed launcher normalization to add another tile around the existing rounded artwork.

## Changes

- Require a focused, visible editor and visible IME before setting the input gate. Comment-sheet detection and the existing return grace period retain their independent conditions.
- Measure the entire settings Dock host, including padding, optical room and system inset, and reserve that height outside the content viewport. About source actions have separate spacing and interior padding. The About icon uses its rounded artwork directly, without a second colored surface.
- Use the PR427 content transition family: incoming .97-to-1 scale with opaque page backing, outgoing scale and effects fade, and the same transform on entering and returning. Page backing samples the independent retained background, so fading text from two pages does not combine. Foldout size, fade and arrow motion use the same expressive scheme consumed by Sleepy. This reproduces Sleepy's composition of motion primitives; it is not an import of its full navigation system or predictive-back implementation.
- Keep Sleepy's timestamped single-slider motion, lens lift and endpoint rubber. Fix a start-slop mismatch that could reverse the first thumb delta. Add bounded-density ticks, a default-value ghost, and the full-width rail with smooth endpoint support from PR442. The completion callback receives the final value directly, including keyboard and accessibility actions.
- Stop allocating optical slider drawing while its lens is resting. White-thumb fading reads spring state during drawing, while geometry reads it during measurement; neither requires full-row composition for every spring tick.
- Apply the complete PR442 runtime diff for slider refraction shoulder, local frost and edge dispersion together with its shader uniform bindings. Preserve the existing standalone runtime base and disabled defaults for other material profiles. Exact sources, upstream blob IDs and resulting hashes are in `provenance/sleepy-slider-refresh-20261117.json`.
- Provide a standard adaptive icon with the original note inside its safe region. Extend the original pale background across masked overflow to avoid a nested rounded tile; retain the original rounded PNG for About. Android's launcher controls the outer adaptive mask. `douyin-module/tools/generate-adaptive-icon.ps1` regenerates the resource.

## Upstream evidence

Read the final merged PR427 head `4bfe0d0d8f35cc740a154d40b2399ad4f1e14614`: SleepyMotion.kt, SleepyMaterialTransition.kt, GlassSlider.kt, GlassSliderThumb.kt, SliderVisuals.kt, GlassControlModifier.kt, GlassOverlays.kt and SettingsCards.kt. PR442 head is `5f3ea867ed173520c80515c5482263efe1c21433`; its three runtime patches apply cleanly with `git apply --check --ignore-space-change`. Remote source inspection used GitHub's official API and raw files. No third-party module code was copied.

## Build and artifact evidence

- Command: `:douyin-module:assembleDebug --offline --no-configuration-cache --console=plain`.
- Final result: BUILD SUCCESSFUL, exit 0, 64 actionable tasks; 6 executed and 58 up-to-date.
- Targeted whitespace check: exit 0.
- AAPT confirms package `io.github.cold577.sleepyliquid`, version `0.3.62-adapter`, code `75`.
- APK v2 signature verifies. Certificate SHA-256 remains `9f498710716b1b47be509a80b24404f4c5ea08a3dd327a4607e4b6afac000f0c`.
- Artifact: workspace `outputs/SleepyLiquid-0.3.62-debug.apk`.
- Size: 35,965,122 bytes.
- SHA-256: `9618b8616167e0095ccb50cc1c25da93c5cd45b8bbb4d5127c3a7abc2b804d84`.
- Copied APK hash matches the build output. The packaged shader hash matches the updated runtime source. The compiled adaptive icon resource is present.
- No automated tests, phone operations, installation or GPU shader execution were performed. A successful Android build does not compile AGSL on the user's GPU.

## User evaluation still required

Confirm shared-video bars remain visible at rest and hide during actual text entry; About remains readable above the Dock; launcher artwork is complete; sliders lift and release correctly; settings transitions remain usable when interrupted or with system animations reduced. Actual motion quality, stutter, FPS and latency are unmeasured. No 200% performance claim is made. No commit, push, tag or GitHub release was created.
