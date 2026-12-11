# 右侧控件在“始终半透明”下的玻璃轮廓

## 问题

- 开启“始终半透明”后，右侧点赞、评论、收藏、分享变成不透明灰块。
- 关闭该选项后，同一组控件才显示为半透明玻璃。

## 根因

- `GlassPane` 的 `FEED_SIDEBAR_PANE` 分支没有向外提供
  `LocalLightweightGlass`、`LocalModuleDark` 和 `LocalSettingsControlBackdrop`。
- `ModuleGlasmioSurface` 因此始终走 `GlassSurface`，而
  `GlasmioTheme.reduceTransparency = true` 会在
  `GlassSurface.onDrawSurface` 里直接绘制 alpha 为 1 的容器底色。
- 结果是“始终半透明”在这个分支反而变成了完全不透明，且深色模式下
  容器底色接近黑色，视觉上就是截图里的灰实心图标。

## 改动

- 右侧控件单独提供材质 CompositionLocal，让轻量模式真正进入
  `ModuleGlasmioSurface` 的半透明分支。
- 轻量分支使用固定白色半透明底色和更亮的轮廓边，不再跟随
  Glasmio 的不透明容器色。
- 正常玻璃模式继续使用 `NavigationGlassMaterial.RegularSmall`
  的背景采样、模糊和折射；轮廓内叠加的白色磨砂从 0.14 提高到 0.16，
  在亮背景和暗背景下都能保持可读的半透明层次。
- “始终半透明”和“右侧组件玻璃”的设置说明同步更新。

## 边界

- 轻量模式按设计不采样视频画面，因此没有实时模糊和折射，只保留
  固定半透明磨砂与轮廓高光。
- 本轮只做了编译级验证；抖音内实际颜色、对比度、点击区域和暗场景
  可读性仍需在 RMX6688 上安装后确认。
