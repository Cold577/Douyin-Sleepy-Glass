# SleepyLiquid v0.5.0.33

> Scale the full bottom-bar elements, reduce switching stalls, and render sidebar glass from native Douyin icon outlines. / 底栏整体元素支持缩放，降低切换卡顿，并按抖音原生图标轮廓渲染右侧玻璃。

## What's New

### Full bottom-bar element scaling

- The settings slider now scales the entire dock element, including icons, labels, and side action controls.
- The top bar and drawer remain unchanged.

### Smoother bottom-bar switching

- Background video sampling pauses during a dock drag and resumes after the target page is confirmed.
- The switch path avoids redundant background compositing while the destination page settles.

### Native-outline sidebar glass

- Right-side like, comment, collect, share, and avatar controls render glass using the native Douyin icon alpha outline.
- When the native bitmap is unavailable, the module falls back to matching built-in outlines.

## Verification

- CI passed for all three component pull requests before packaging.
- The Release workflow must report `0.5.0.33` / code `194` and the pinned signing certificate SHA-256.

---

# SleepyLiquid v0.5.0.33

> 底栏整体元素支持缩放，降低切换卡顿，并按抖音原生图标轮廓渲染右侧玻璃。

## 新增功能

### 底栏整体元素缩放

- 设置中的滑杆同时缩放底栏图标、文字和右侧操作控件。
- 顶栏和抽屉保持不变。

### 更流畅的底栏切换

- 手势拖动底栏时暂停背景视频采样，确认目标页面后恢复采样。
- 目标页面稳定前，切换路径避免重复合成背景。

### 原生轮廓右侧玻璃

- 右侧点赞、评论、收藏、分享和头像控件按抖音原生图标 alpha 轮廓渲染玻璃。
- 取不到原生位图时，模块回退到对应的内置轮廓。

## 验证

- 三个组件 PR 均已在打包前通过 CI。
- Release 构建必须报告 `0.5.0.33` / code `194`，并通过固定签名证书 SHA-256 校验。
