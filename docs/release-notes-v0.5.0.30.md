# SleepyLiquid v0.5.0.30

> Fix the feed action silhouettes and render the avatar bitmap independently inside a glass ring. / 修正首页右侧控件轮廓，并将头像本体独立显示在玻璃外环内。

## Fixes

- Removed the rectangular glass plate behind the like, comment, collect, and share icons.
- The always-translucent style follows each native control's own heart, speech bubble, star, or share-arrow contour instead of a shared circle.
- The Glasmio exact-outline path now consumes each action silhouette, including concave shapes.
- The avatar glass remains an outer ring. Its center is cut out so the native avatar bitmap stays fully visible.
- The follow plus remains above the avatar and can be clicked through its reserved opening.

## Verification

- Unit tests: 63 passed (douyin-module 25, runtime 38), 0 failures, 0 errors, 0 skipped.
- Release build: `0.5.0.30` / code `191`, 6,303,548 bytes.
- APK SHA-256: `4BE87E803937B172B87C7C37C63643777841FBA38CB521FCF687A0207CE6748F`.
- Checks passed: 16 KB zip alignment, APK Signature Scheme v2, signer certificate SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`, arm64-only native libraries, LSPosed API 102 metadata, and scope limited to `com.ss.android.ugc.aweme`.

## Known Limitations

- The settings screenshots were captured on a realme RMX6688 running Android 17. In-Douyin visual, interaction, frame-rate, power, and thermal acceptance still requires on-device testing.

---

# SleepyLiquid v0.5.0.30

> 修正首页右侧控件轮廓，并将头像本体独立显示在玻璃外环内。

## 修复

- 删除点赞、评论、收藏、分享图标下方的矩形玻璃底板。
- “始终半透明”改为分别跟随点赞爱心、评论气泡、收藏星星和分享箭头的真实轮廓，不再统一画圆。
- Glasmio 精确轮廓路径现在直接消费各操作图标形状，包括非凸轮廓。
- 头像玻璃保持外环，中心真实挖空，原生头像完整独立显示，不再被第二层玻璃盖住。
- 关注加号继续位于头像上方，并在预留孔位中保持可点击。

## 验证

- 单元测试 63 项全部通过（douyin-module 25、runtime 38），失败、错误、跳过均为 0。
- Release 构建为 `0.5.0.30` / code `191`，大小 6,303,548 字节。
- APK SHA-256：`4BE87E803937B172B87C7C37C63643777841FBA38CB521FCF687A0207CE6748F`。
- 已通过 16 KB zipalign、APK Signature Scheme v2、签名证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`、arm64-only、LSPosed API 102 和仅 `com.ss.android.ugc.aweme` 作用域检查。

## 已知限制

- 设置界面截图来自 realme RMX6688 / Android 17；抖音内的视觉、交互、帧率、功耗和温度验收仍需在实机安装后完成。
