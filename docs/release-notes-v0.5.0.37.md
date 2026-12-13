# SleepyLiquid v0.5.0.37

> Make each sidebar action glyph its own Glasmio glass body. / 右侧每个操作图标直接作为 Glasmio 玻璃主体。

## What's New

### Icon-contour glass controls

- Like, comment, collect, and share use their original Douyin silhouettes as the exact glass contour.
- Collect now uses an angular five-point star silhouette.
- The module intercepts host per-view frame-rate votes and reasserts the pinned 120Hz window request, so a new player surface cannot silently return the feed to 60Hz.
- The rounded action container is removed; each icon is now an independent translucent glass body.
- The native glyph mask drives both the glass surface and rim, so shapes stay 1:1 with Douyin.
- Counts and labels remain native and continue rendering outside the glass glyph.

## Verification

- Runtime, module, and debug APK validation must pass before merge.
- The Release workflow must report `0.5.0.37` / code `198` and the pinned signing certificate SHA-256.

---

# SleepyLiquid v0.5.0.37

> 右侧每个操作图标直接作为 Glasmio 玻璃主体。

## 新增功能

### 图标轮廓玻璃控件

- 点赞、评论、收藏、分享继续使用原抖音轮廓，并把它作为精确玻璃轮廓。
- 收藏改为有棱角的五角星轮廓。
- 模块会拦截宿主的按视图帧率投票，并立即重申固定的 120Hz 窗口请求，避免新播放 Surface 把信息流悄悄拉回 60Hz。
- 移除原来的圆角容器；每个图标都是独立的半透明玻璃主体。
- 原生图标遮罩同时驱动玻璃表面和边缘高光，形状保持与抖音 1:1。
- 数量与文字继续由宿主渲染，不进入玻璃主体。

## 验证

- 合并前必须通过运行库、模块和 Debug APK 验证。
- Release 构建必须报告 `0.5.0.37` / code `198`，并通过固定签名证书 SHA-256 校验。
