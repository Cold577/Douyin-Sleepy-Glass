# SleepyLiquid 0.3.67 — chat visibility and refresh policy

## Changes

- Hide retained homepage glass controls, the Dock touch carrier and channel drawer while a visible chat input panel covers the feed. Pause background sampling until the chat closes. Comment/video viewport rules are unchanged.
- Identify the supplied Douyin 41.0.0 input panel using its exact class `com.ss.android.ugc.aweme.im.business.chat.feature.input.panel.SoftInputResizeFuncLayoutView` and resource ID `2131396548`, read from `InputPanelUI.onViewCreated` in classes26.dex. Layout events look up this marker independently of the bounded feed scan. Recheck attachment, visible bounds and ancestor alpha during drawing, including when the keyboard is closed.
- Apply a window-scoped 60–120 Hz request to Douyin activities, module settings and Sleepy settings dialogs. Select the highest supported mode within this range at the current physical resolution. Where accessible, use the optional platform min/max fields with mode ID zero; otherwise use public preferred mode/rate attributes. Restore owned requests on focus loss, pause or teardown.
- Replace the fixed 90 Hz background sampling interval with a Choreographer interval derived from the actual display refresh rate, bounded to 60–120 Hz. Diagnostic sampling targets record the selected cadence and requested limits. View frame-rate hints use the new ceiling.

## Limits

A window refresh request is not a guaranteed rendering frame rate. Display support, system policy, power and thermal constraints, host rendering and capture cost can still limit delivered frames. No measured improvement or guaranteed 60 FPS minimum / stable 120 FPS claim is made. The chat marker and device behavior require user validation. The homepage group-purchase black bands remain unresolved. Sleepy's shader and material parameters are unchanged.

## Build checks

- Version `0.3.67-adapter` / code80; application ID `io.github.cold577.sleepyliquid`.
- Release assembly succeeded with JDK17 / SDK37. No tests or phone UI operations were run, following the user's request to test personally. ADB lists no connected device; this APK is not installed.
- Command: `:douyin-module:assembleRelease --offline --no-configuration-cache --console=plain -x :douyin-module:lintVitalRelease`.
- Existing Lint Vital exclusion retained: PrivateApiDetector crashes parsing the valid obfuscated host class `X.1E0b`. No lint success claimed.
- Non-debuggable release; APK v2 signature verified. Existing certificate SHA-256 `9f498710716b1b47be509a80b24404f4c5ea08a3dd327a4607e4b6afac000f0c`.
- APK: 26,330,690 bytes; SHA-256 `c71e3dbc9838b50e93e2ae7551a95c3f051169f4ac6340495210283fe7bdc38a`. Delivery copy matches build output.
- Packaged shader matches runtime source: SHA-256 `980c0ac14ade9649fe8feba189d599ce9d3e5e9780ae45d50d5a57ddcd3e0b8a`. All three Xposed metadata entries are present.

## 中文记录

聊天页通过真实输入面板识别，键盘未弹出也隐藏首页 Dock、顶栏和抽屉，并暂停背景采样；返回首页后恢复。玻璃隐藏时一并隐藏底栏触摸载体，避免残留命中区域。

抖音、模块设置和设置弹窗统一请求 60–120 Hz，在当前分辨率下选取屏幕支持的范围内最高档位。不支持最小／最大范围字段时使用公开窗口接口回退。背景采样按实际屏幕节奏调度，取消固定 90 Hz。系统仍决定实际刷新率，不能据此保证最低渲染帧数或认定掉帧原因已经证实。

构建、签名与包内容检查通过。没有操作手机，也没有运行测试；安装和视觉效果留给用户验证。源码与交付记录已保存本地，本轮尚未提交推送。
