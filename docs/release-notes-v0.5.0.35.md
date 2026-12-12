> Fix fixed-size sidebar action glass, speed up bottom-bar switching, and keep the lens rendered for all host dock layouts. / 右侧四个操作控件固定共用尺寸，降低底栏切换卡顿，并保持透镜玻璃渲染。

## What's New

### Fixed sidebar action sizes

- Like, comment, collect, and share now share one native glyph size instead of shrinking to the smallest icon.
- The sidebar icon scale still applies to the whole shared size.

### Smoother bottom-bar switching

- Dock switching no longer starts with an immediate full view-tree scan.
- Rescan probes are reduced while the destination page settles.

### Stable dock glass rendering

- The dock lens and glass layers stay active for icon-only and raised foreground layouts.
- Switching keeps the same rendered material instead of dropping to a non-glass control.

## Verification

- PR CI passed for unit tests and debug APK assembly.
- The Release workflow must report `0.5.0.35` / code `196` and the pinned signing certificate SHA-256.

---

# SleepyLiquid v0.5.0.35

> 右侧四个操作控件固定共用尺寸，降低底栏切换卡顿，并保持透镜玻璃渲染。

## 新增功能

### 右侧操作尺寸固定

- 点赞、评论、收藏和分享改用同一个原生图标尺寸，不再取最小图标导致收藏过小。
- 右侧图标大小设置仍作用于共用尺寸。

### 更流畅的底栏切换

- 底栏切换不再立即触发全 View 树扫描。
- 目标页稳定期间减少重复扫描。

### 底栏玻璃渲染稳定

- 仅图标或前景浮起布局下，透镜和玻璃层保持渲染。
- 切换时材质不再退回为无玻璃控件。

## 验证

- PR 的单元测试与 Debug APK 构建已通过。
- Release 构建必须报告 `0.5.0.35` / code `196`，并通过固定签名证书 SHA-256 校验。
