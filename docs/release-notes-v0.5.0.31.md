# SleepyLiquid v0.5.0.31

> Restore high-refresh rendering, rebuild the translucent sidebar with exact glass outlines, and make dock icon size adjustable. / 恢复高刷新渲染，重建右侧半透明控件玻璃轮廓，并支持底栏图标尺寸自定义。

## Fixes

- Dock rendering now keeps a consistent 60 FPS frame request on high-refresh devices and reduces redundant bottom-bar compositing.
- The always-translucent sidebar no longer produces an unexpected opaque plate and preserves the native control hit area.
- Right-side like, comment, collect, share, and avatar controls now receive dedicated exact-outline glass rendering.
- Dock icons use a calmer default size and expose a settings slider for per-device scale tuning.

## Verification

- CI passed for all three component pull requests before release.
- The Release workflow must report `0.5.0.31` / code `192` and the pinned signing certificate SHA-256.

---

# SleepyLiquid v0.5.0.31

> 恢复高刷新渲染，重建右侧半透明控件玻璃轮廓，并支持底栏图标尺寸自定义。

## 修复

- 底栏渲染在高刷新设备上保持稳定的 60 FPS 帧请求，并减少重复合成。
- “始终半透明”右侧控件不再出现不透明底板，同时保留原生控件命中区域。
- 点赞、评论、收藏、分享和头像控件改为独立精确轮廓玻璃渲染。
- 底栏图标默认尺寸更克制，设置中新增缩放调节项。

## 验证

- 三个组件 PR 均已在 Release 前通过 CI。
- Release 构建必须报告 `0.5.0.31` / code `192`，并通过固定签名证书 SHA-256 校验。
