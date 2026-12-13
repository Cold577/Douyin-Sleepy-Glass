> Replace outlined action glass with a circular Glasmio control and upgrade the pinned glass engine to 0.1.6. / 右侧行动图标改用圆形 Glasmio 控件，玻璃引擎同步升级到 0.1.6。

## What's New

### Apple-style sidebar controls

- Like, comment, collect, and share keep their original Douyin glyph shapes.
- Their glass body is now a circular Glasmio control surface instead of an outlined non-convex shape.
- The control keeps full glass rendering, shadow, and Glasmio press feedback.

### Glasmio 0.1.6 adaptation

- The pinned composite build and dependency coordinates now use Glasmio 0.1.6.
- Dock gesture handling follows the updated tab motion callback and highlight gesture API.
- Avatar rings, follow glyph cutouts, and shared sidebar scaling remain unchanged.

## Verification

- Runtime, module, and debug APK validation passed under Glasmio 0.1.6.
- The Release workflow must report `0.5.0.36` / code `197` and the pinned signing certificate SHA-256.

---

# SleepyLiquid v0.5.0.36

> 右侧行动图标改用圆形 Glasmio 控件，玻璃引擎同步升级到 0.1.6。

## 新增功能

### Apple 风格右侧控件

- 点赞、评论、收藏和分享继续保留原抖音图标形状。
- 玻璃主体改为圆形 Glasmio 控件表面，不再使用非凸轮廓描边。
- 控件保留完整玻璃渲染、阴影和 Glasmio 按压反馈。

### Glasmio 0.1.6 适配

- 固定复合构建和依赖坐标升级到 Glasmio 0.1.6。
- 底栏手势适配新的标签运动回调和高亮手势接口。
- 头像液态环、关注加号挖空和右侧共用缩放保持不变。

## 验证

- Glasmio 0.1.6 下的运行库、模块测试与 Debug APK 构建通过。
- Release 构建必须报告 `0.5.0.36` / code `197`，并通过固定签名证书 SHA-256 校验。
