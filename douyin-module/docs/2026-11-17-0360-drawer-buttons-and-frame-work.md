# SleepyLiquid 0.3.60 implementation record

Date: 2026-11-17. Baseline: locally delivered 0.3.59-adapter, code 72.

## User feedback

The annotated image `codex-clipboard-f5e06c17-ae11-420d-a2c6-76e16513a8ce.png` asks for consistent glass action buttons, restoration of the enclosing channel drawer with a lighter top-bar selection, and reduced stutter in both the module settings at 90Hz and the Douyin Dock. Settings performance was also reported as imperfect; it was not reported as smooth.

## Implementation

- Restore one enclosing rounded glass panel for the compact, two-column channel drawer. Rows retain the Dock selection lens, top-bar foreground selection tint, existing channel actions, sizing and scrolling. They no longer add a separate glass platter beneath every row. The panel records its material sibling without labels or controls for the row lens source.
- Shared module buttons use a less opaque Sleepy regular material, readable foreground, and the existing interruptible press spring. Their growth transform is passed to the backdrop sampler so the sampled background stays at screen scale during swelling. The original 48dp minimum touch target remains.
- Confirmation and cancellation actions now use the same glass button implementation. They keep their shared interaction sources, dialog press response, action colors and close-before-action behavior.
- When a backdrop exists, Dock platters apply their optical tint once. A flat tinted backing is reserved for the no-backdrop fallback. This affects settings navigation, option groups, top-bar and bottom Dock platters.
- Slider spring geometry is observed during measurement instead of composition. Its track has an independent retained graphics layer. Pointer timing, endpoint rubber, vertical scroll arbitration, bounds, haptics, accessibility and commit behavior are retained.
- PixelCopy completion retains only the latest valid producer buffer. Current scene geometry and the latest completed producer pixels are composed once per sampling tick, rather than both in the moving-feed path and the asynchronous callback. TextureView reads can provide their synchronous result to that same tick. Producer geometry is collected once per tick and reused for pane selection and scheduling.
- Pause epochs and live producer identity checks still reject obsolete pixels. Retained buffers are excluded from new reads; published pane bitmaps remain immutable and are never recycled while the GPU may use them. Photo backgrounds and plain page artwork continue through the local background compositor.
- Diagnostics distinguish producer read timing from composition cost per sampling tick.

## Build and artifact evidence

- Command: `:douyin-module:assembleDebug --offline --no-configuration-cache --console=plain`.
- Result: BUILD SUCCESSFUL, exit 0.
- Application ID: `io.github.cold577.sleepyliquid`.
- Version: `0.3.60-adapter`, versionCode `73`.
- Artifact: workspace `outputs/SleepyLiquid-0.3.60-debug.apk`.
- Size: 34,364,716 bytes.
- SHA-256: `2523f7fe04ba1a1c3283d6d16ef5cce5d774a1d7022f2b9c94e93253d260541d`.
- APK signature verification succeeded. Certificate SHA-256 remains `9f498710716b1b47be509a80b24404f4c5ea08a3dd327a4607e4b6afac000f0c`.
- No automated tests, device interactions or phone installation were performed. The user explicitly requested to evaluate the phone themselves.

## Limits and user evaluation

The existing 90Hz request is unchanged and is not measured display FPS. No measured improvement in latency or frame rate is claimed. Surface pixels completed between sampling ticks are consumed at the next tick; this trades duplicate work for a bounded tick wait, approximately 11.1ms at the requested 90Hz cadence before system scheduling effects. Shader cost, host layout discovery and immutable bitmap publication still remain. Actual stutter, fast feed switching, live streams, photo paging, drawer transparency and button readability require the user's device evaluation.
