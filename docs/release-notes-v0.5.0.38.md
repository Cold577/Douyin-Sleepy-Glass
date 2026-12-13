# SleepyLiquid v0.5.0.38

> Restore the rounded, thick-glass collect star. / 恢复厚玻璃圆角五角星收藏控件。

## What's New

### Rounded collect star

- The collect control restores the previous rounded five-point star silhouette instead of the straight-edged geometric star.
- The shape keeps using the icon-specific exact contour path, so CPU clipping and Glasmio optics continue to share the same silhouette.
- Native mask capture, independent glass bodies, 120Hz vote interception, scaling, and other 0.5.0.37 behavior remain unchanged.

## Verification

- Runtime, module, and debug APK validation must pass before merge.
- The Release workflow must report `0.5.0.38` / code `199` and the pinned signing certificate SHA-256.

---

# SleepyLiquid v0.5.0.38

> 恢复厚玻璃圆角五角星收藏控件。

## 新增功能

### 圆角五角星

- 收藏控件恢复上一版圆角厚玻璃五角星轮廓，不再使用直边几何五角星。
- 形状继续使用图标专属精确轮廓路径，CPU 裁剪与 Glasmio 光学渲染共用同一轮廓。
- 原生遮罩捕获、独立玻璃主体、120Hz 帧率投票拦截、缩放和 0.5.0.37 的其他行为保持不变。

## 验证

- 合并前必须通过运行库、模块和 Debug APK 验证。
- Release 构建必须报告 `0.5.0.38` / code `199`，并通过固定签名证书 SHA-256 校验。
