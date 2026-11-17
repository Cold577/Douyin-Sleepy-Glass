# SleepyLiquid 0.3.66 — background publication

## Changes since 0.3.65

- Producer completion replaces its retained input and requests a display callback. Composition runs once in the sampling callback, with current pane geometry and the latest completed input. Remove the second main-queue publication path. All panes share the prepared source geometry used for producer selection and drawing.
- Select producers from that same ordered source list. Skip a producer only when a later, fully opaque, exact ColorDrawable background covers its entire intersection with the pane. Require inherited alpha 1, full visible coverage, axis-aligned transforms and no color filter. Unknown drawables, custom content drawing, translucent fills and partial coverage cannot prove occlusion and keep their existing reads.
- New gestures and pause cancel outstanding settling probes from the previous gesture. Keep the existing current-gesture probe times and frame-driven geometry updates.
- Add composition-pass and fully-covered-media-pane counters. Composition cost continues to include source preparation and selection, so moving preparation outside publication does not exclude its time from the metric.

## Evidence and limits

The existing 0.3.65 diagnostic window contained 277 completed reads, 88 unavailable reads and approximately 2.9 ms of composition work per sampling tick. Its source stack included a retained full-screen video Surface followed by an opaque photo-page background. It was not the milk-tea screenshot, and does not establish that screenshot's black-band cause.

These changes remove duplicate work in the code paths above. No before/after phone measurement was performed: the user requested to test personally, and ADB currently lists no device. They are shipped for user validation; no measured speedup or stable 90 FPS claim is made. A completed read now waits for the next eligible sampling display callback, rather than triggering an immediate independent composition. This trades that bounded scheduling wait for fewer competing main-thread publications and requires user feedback about responsiveness.

The homepage group-purchase screenshot's top black bands and bottom opaque region remain unresolved. There is no current paired input/output capture for that scene. Sleepy's shader and material parameters are unchanged in this version.

## Build checks

- Version: `0.3.66-adapter`, code `79`; application ID `io.github.cold577.sleepyliquid`.
- Release assembly succeeded. No automated tests or phone UI/performance tests were run.
- Release is not debuggable. Existing local signing certificate retained; APK v2 signature verified.
- APK SHA-256: `5dbc1c1ba85676c9f48d8d65f2a622f3621adb4573ded02b0e626662fc29a48d`.
- Build command: `:douyin-module:assembleRelease --offline --no-configuration-cache --console=plain -x :douyin-module:lintVitalRelease`.
- Lint Vital exclusion is unchanged: PrivateApiDetector crashes parsing the valid host DEX class `X.1E0b`. This build does not establish lint success.
- Scoped whitespace check with CRLF recognized succeeded. Existing unrelated working-tree changes are retained.

## 中文记录

这版将播放器读取结果保留到最新输入，在采样显示回调中统一合成，取消读取完成后额外排队的合成。顶底栏共用同一批背景几何。后续不透明背景完整覆盖播放器时，停止读取该播放器；透明、局部覆盖和不能证明遮挡的自定义背景继续沿用原流程。

连续滑动时，新手势会取消上一轮尚未执行的收尾扫描。当前手势的扫描时点保留。新增合成次数和完整遮挡计数，供后续比较；原有合成耗时仍计入背景准备与选择成本。

构建及签名检查通过，当前未连接手机，尚未安装。流畅度由用户实机确认。首页团购内容的顶底黑带仍需定位，不能把本次改动当作黑带已修复的证明。
