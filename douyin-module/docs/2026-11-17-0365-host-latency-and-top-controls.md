# SleepyLiquid 0.3.65 — host rendering and top controls

## Changes since 0.3.64

- Prepare source transforms, clipping and inherited alpha once per publication; share the result across the top and bottom panes. Exclude sources outside all pane bands before preparing their matrices or content tokens.
- Reuse an unchanged band only when its producer serial, pane geometry, base color and exact static source inputs match. Custom/animated drawables, custom ImageViews and article content roots remain live. Changed input still uses immutable GPU-facing bitmap copies.
- Coalesce completed producer reads on the main queue and publish with current host geometry, without waiting for another sampling Choreographer tick. Preserve producer identity validation and independent retained read slots.
- Bound repeated source discovery retries to a 48 ms minimum when an old binding becomes invisible. Source geometry still follows host frames; full view-tree discovery does not run for every sampling tick.
- Give menu/search glass 10 dp of optical room, clamp their bodies inside horizontal safe margins, and cap their diameter at 40 dp. Disable clipping only along the owned title branch and restore original flags on teardown. The channel carrier has 40 dp of optical room.
- Observe native button touch dispatch without consuming or duplicating clicks. Sleepy's GlassPressMotion drives synchronized glass/glyph growth and release rebound. Cancel on pointer escape, cancellation and activity pause; honor system animation duration scale.
- Retain 0.3.64's setting slider, single-page transitions, source recording reuse and existing Sleepy material/shader.

## 中文说明

本次修改抖音内连续切页的提交链路与顶栏光学边界。背景几何供多块玻璃共用，确定未变的静态输入跳过软件合成；取样完成后按当前页面坐标提交。菜单、搜索保留原生点击，增加与玻璃同步的 Sleepy 按压弹簧。退出适配时恢复原生裁切规则。

## Build and limits

- Version: `0.3.65-adapter`, code `78`; application ID unchanged.
- Release build, same local signing certificate; debugging and minification remain disabled.
- Command: `:douyin-module:assembleRelease --offline --no-configuration-cache --console=plain -x :douyin-module:lintVitalRelease`.
- Lint Vital remains excluded because the existing PrivateApiDetector crashes when parsing the valid DEX class name `X.1E0b`; compilation and packaging are separate checks.
- No automated tests or phone UI/performance tests run, following the user's request to test personally. Build, signature, APK contents and installed version are recorded in the output metadata.
- No measured claim of 200% improvement or stable 90 FPS. Fast feed switching, animation feel and optical clipping require user confirmation on the phone.
