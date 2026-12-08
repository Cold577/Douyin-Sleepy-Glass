# Glasmio Douyin Chrome And Comment Sheet Implementation Plan

> **For agentic workers:** Execute the steps in order and verify each task before moving to the next one.

**Goal:** Make the single-channel top Dock compact and coherent, align its channel drawer selection with Glasmio geometry, continue Glasmio material treatment across Douyin navigation surfaces, and improve the comment sheet and composer while allowing display-rate-aware rendering up to 120Hz.

**Architecture:** Keep Douyin's native views as the interaction and navigation owners. `HostDockBinding` and `ChannelDrawer` provide data and click targets, while `GlassPane` remains the single Glasmio rendering bridge. `VideoSampler` continues to own backdrop capture and only changes its scheduling ceiling and pane-specific refresh decisions.

**Tech Stack:** Kotlin, Android Views, Jetpack Compose, Glasmio 0.1.4, libxposed API 102, Gradle Release build.

## Global Constraints

- Preserve native Douyin click targets and restore every view state on close.
- Reuse existing Glasmio components and the current shared backdrop path.
- Do not add a second continuous capture loop for the comment list.
- Keep the arm64-only, R8, zipalign, V2-signed Release workflow.
- Record exact automated checks and the lack of device evidence separately.

### Task 1: Compact single-channel top Dock

**Files:**
- Modify `douyin-module/src/main/java/io/github/cold577/sleepydouyin/HostDockBinding.kt`
- Modify `douyin-module/src/main/java/io/github/cold577/sleepydouyin/GlassPane.kt`
- Modify `douyin-module/src/main/java/io/github/cold577/sleepydouyin/ModuleSleepyDock.kt` only if the compact single-item geometry needs a stable slot.

- [ ] Make a single visible top channel use the compact 40dp top surface and a bounded single-item lens.
- [ ] Keep the drawer action as a separate control and remove the inline `全部频道` item when the visible channel count is one.
- [ ] Render a one-item drawer as one full-width selectable row so its selected state fills the row instead of appearing as a small centered pill.
- [ ] Add focused tests for one-item and multi-item drawer geometry if the existing test harness covers these pure layout decisions.

### Task 2: Glasmio material and comment composer

**Files:**
- Modify `douyin-module/src/main/java/io/github/cold577/sleepydouyin/GlassPane.kt`
- Modify `douyin-module/src/main/java/io/github/cold577/sleepydouyin/StaticComposerGlass.kt`
- Modify `douyin-module/src/main/java/io/github/cold577/sleepydouyin/FeedCommentAppearance.kt` only where native opaque fills still cover the Glasmio surface.

- [ ] Keep the comment sheet on `GlasmioSheetSurface` with a half-height rounded sheet and a full-height sheet that removes the outer bottom inset while preserving the top handle and readable content.
- [ ] Reuse the sampled scene backdrop for the sheet and composer, with the composer using a connected translucent surface and rounded corners.
- [ ] Avoid repainting the comment list as a second glass layer and preserve native text, image, reply, and send interactions.

### Task 3: Refresh-rate-aware scheduling

**Files:**
- Modify `douyin-module/src/main/java/io/github/cold577/sleepydouyin/GlassFrameRate.kt`
- Modify `douyin-module/src/main/java/io/github/cold577/sleepydouyin/VideoSampler.kt`

- [ ] Request the highest supported display mode up to 120Hz.
- [ ] Let Dock and top-bar gesture frames follow the display rate while idle capture remains bounded by source-frame availability.
- [ ] Keep comment sampling capped by the actual display rate and avoid duplicate captures during list-only scrolling.

### Task 4: Version, verification, and delivery

**Files:**
- Modify `douyin-module/build.gradle.kts`
- Modify `scripts/build-release.ps1`
- Modify `VALIDATION.md`

- [ ] Increment the version to 0.5.0.18 / code179.
- [ ] Run the project automation checks and the Release build script.
- [ ] Verify APK identity, signature, alignment, ABI, metadata, and SHA-256.
- [ ] Record device verification as pending unless a device is actually connected and tested.
