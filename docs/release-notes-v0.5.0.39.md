# SleepyLiquid v0.5.0.39

> Restore sidebar glass when the R8 boot path misses a DrawScope overload. / 恢复右侧玻璃在 DrawScope 重载兼容性缺失时的渲染。

## What's New

### Sidebar rendering hotfix

- Calls the explicit `dstOffset`/`dstSize` `DrawScope.drawImage` overload so desugaring/R8 cannot leave a device-only unresolved receiver method.
- Keeps the rounded collect star, icon glass, masking, 120Hz vote interception, and 0.5.0.38 behavior unchanged.

## Verification

- Runtime, module, and debug APK validation must pass before merge.
- The Release workflow must report `0.5.0.39` / code `200` and the pinned signing certificate SHA-256.

---

# SleepyLiquid v0.5.0.39

> 恢复右侧玻璃在 DrawScope 重载兼容性缺失时的渲染。

## 新增功能

### 右侧渲染热修

- 使用显式 `dstOffset` / `dstSize` 的 `DrawScope.drawImage` 重载，避免 desugaring 或 R8 在设备上留下未解析的接收器方法。
- 圆角收藏星、图标玻璃、遮罩、120Hz 投票拦截和 0.5.0.38 行为保持不变。

## 验证

- 合并前必须通过运行库、模块和 Debug APK 验证。
- Release 构建必须报告 `0.5.0.39` / code `200`，并通过固定签名证书 SHA-256 校验。
