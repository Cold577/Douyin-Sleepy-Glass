# SleepyLiquid v0.5.0.30

> Fix the feed action silhouettes and render the avatar bitmap independently inside a glass ring. / 修正首页右侧控件轮廓，并将头像本体独立显示在玻璃外环内。

## Fixes

- Removed the rectangular glass plate behind the like, comment, collect, and share icons.
- The always-translucent style follows each native control's own heart, speech bubble, star, or share-arrow contour instead of a shared circle.
- The Glasmio exact-outline path now consumes each action silhouette, including concave shapes.
- The avatar glass remains an outer ring. Its center is cut out so the native avatar bitmap stays fully visible.
- The follow plus remains above the avatar and can be clicked through its reserved opening.

---

# SleepyLiquid v0.5.0.30

> 修正首页右侧控件轮廓，并将头像本体独立显示在玻璃外环内。

## 修复

- 删除点赞、评论、收藏、分享图标下方的矩形玻璃底板。
- “始终半透明”改为分别跟随点赞爱心、评论气泡、收藏星星和分享箭头的真实轮廓，不再统一画圆。
- Glasmio 精确轮廓路径现在直接消费各操作图标形状，包括非凸轮廓。
- 头像玻璃保持外环，中心真实挖空，原生头像完整独立显示，不再被第二层玻璃盖住。
- 关注加号继续位于头像上方，并在预留孔位中保持可点击。

## 验证边界

- 源码编译和单元测试结果将在本版 Release 构建记录中补充。
- 真机视觉和交互验收需在 `0.5.0.30 / 191` Release APK 安装后确认。
