# SleepyLiquid 0.3.61 implementation record

Date: 2026-11-17. Baseline: locally delivered 0.3.60-adapter, code 73.

## Scope

The user annotated `codex-clipboard-981d189c-bc27-4a88-bb54-d80298f933c0.jpg`: restore the accepted alert actions and apply that capsule style to ordinary buttons; improve bright-background readability; render the article feed top bar; reduce settings and feed stutter; credit Cold577 / Lingion with profile links; use a rounded rectangular app icon.

## Implementation

- Restore tinted Material action capsules inside the Sleepy alert body. Confirmation, cancellation, interaction sources, typography and close-before-action behavior remain. Ordinary text actions share these capsules and bypass a separate optical backdrop allocation. Explicit glass icon controls retain their optical material.
- Sample the central glass body instead of including the vertical optical overflow and shadow carrier. Keep the fixed 32-point CPU sample, shorten its refresh interval to 32ms, and use linear-luminance hysteresis at .17/.19. Host selected accents move toward readable light or dark ink using the pane classification. This uses estimated backdrop endpoints, not measured per-pixel contrast or GPU readback.
- Register dedicated home-feed article card containers using observed presenter lifecycle and attachment methods in the supplied Douyin 41.0.0 APK. The original methods execute first. Unbinding removes the source; registry changes run on the main thread and pulse existing adapters. The existing local compositor can draw this content at actual screen coordinates without capturing the feed toolbar. Standalone article activity support remains separate.
- Ignore persisted `ui_` navigation keys in the settings preference reload listener. Bound page transitions to 100–200ms eased fades and short slides, reducing overlapping page lifetimes. Existing Dock and control springs remain.
- Show Cold577 / Lingion in home and About, explain Lingion develops Sleepy and Cold577 handles Douyin adaptation, and provide both GitHub profile actions.
- Keep the musical-note artwork and add a transparent-corner, rounded rectangular launcher resource. Manifest and About artwork use the new resource.

## Article contract evidence

The supplied APK's `classes50.dex` contains `com.ss.android.ugc.aweme.feed.search_article.nativecard.LongArticleMiniAppCardPresenter`. Targeted JADX output is locally retained under `work/device-probe-20261115/article-card-source` in the workspace, outside this repository. The presenter exposes an inherited `getView()` and owns a dedicated FrameLayout. Observed attachment paths are `LLLJ(FrameLayout, IMiniAppCard)` and `LLLJIL(FrameLayout, C11911crX, String)`, alongside `onBindSafe(QModel)` and `unBindSafe()`. These hooks observe the card owner rather than changing player or article layout.

## Build and artifact evidence

- Command: `:douyin-module:assembleDebug --offline --no-configuration-cache --console=plain`.
- Latest result: BUILD SUCCESSFUL, exit 0, 64 actionable tasks.
- Targeted `git -c core.whitespace=cr-at-eol diff --check`: exit 0.
- APK package: `io.github.cold577.sleepyliquid`.
- Version: `0.3.61-adapter`, versionCode `74`.
- Artifact: workspace `outputs/SleepyLiquid-0.3.61-debug.apk`.
- Size: 35,938,624 bytes.
- SHA-256: `c7045dd89cc7595c041e5a769e8c13bd7775e3c213d18dcf6ba036f0b5ee0f90`.
- APK v2 signature verifies. Certificate SHA-256: `9f498710716b1b47be509a80b24404f4c5ea08a3dd327a4607e4b6afac000f0c`, unchanged from 0.3.60.
- Copied artifact hash matches the build output. AAPT confirms package and version.
- No automated tests, device operations or installation were performed. The user requested to evaluate the phone themselves.

## Limits

Build and signature checks do not establish visual correctness or frame-rate improvements. Article mini-app/WebView capture, bright mixed-content readability, rapid switching and long-session stutter require user evaluation. No measured FPS or latency gain is claimed. The original 90Hz request remains a scheduling target. No Git commit, push, tag or GitHub release was created for this build.
