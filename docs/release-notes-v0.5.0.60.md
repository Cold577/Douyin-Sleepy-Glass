# SleepyLiquid v0.5.0.60

This update moves to Glasmio 0.1.7 and focuses on Douyin’s share sheets and floating Dock.

## What's New

- **Share sheets:** The video share panel uses rounded groups and follows the comment panel’s material settings. Frosted and liquid materials update while the dialog is focused. Appearance follows the selected automatic, light, dark, or custom glass color. Douyin still handles scrolling, messages, and sending.
- **Comment and reply sharing:** The long-press share sheet has its own glass shell and contrast adjustments for the title and actions, including Copy comment and Reply with a video. The native grab handle and red Report action are preserved. The comment panel itself uses liquid glass by default only when no material has been saved.
- **Dock sizing:** Adjust the Dock width from 85% to 110%. The icon and label scale uses the previous 80% size as its new 100% baseline; it does not resize the glass shell or touch targets. The Friends page uses Douyin’s native bottom bar.
- **Module settings:** A sun/moon button switches the settings app’s theme without changing Douyin’s theme. About lists QQ group `1128552551` with a copy button.

## Fixes

- **Messages and Shop:** The bottom Dock samples the scrolling list only when content covers it. The capture starts transparent instead of filling uncovered pixels with a solid theme color. If the list does not reach the Dock, it uses a lightweight translucent surface.
- **Messages:** The module keeps space to scroll the final row above the Dock without forcing a clip on the list. Where a matching native margin or padding creates the gap, it moves the space into the list’s scroll padding.

## Install and Verify

- Requires Android 13+, `arm64-v8a`, and a framework that supports libxposed API 102. Select only standard Douyin as the module scope. Update the module, then fully exit and reopen Douyin.
- Version `0.5.0.60`, code `221`. All 132 local tests passed. The local Release build passed APK signature, alignment, and package checks. Use the Release’s `sha256sums.txt` to check the uploaded APK.
- Device verification is still pending for the comment share sheet in dark mode and Dock translucency in Messages and Shop. This update does not include a fix for the missing Nearby tab.

---

# SleepyLiquid v0.5.0.60

本版同步 Glasmio 0.1.7，主要调整抖音的分享弹窗和浮动底栏。

## 新增功能

- **作品分享：** 分享面板采用圆角分组，材质跟随评论区设置。弹窗有焦点时，磨砂和液态背景持续更新；配色支持自动、固定浅色、固定深色和自定义。滚动、附言和发送仍由抖音处理。
- **分享评论给：** 长按评论打开的分享面板使用独立的玻璃外壳，调整标题及「复制该评论」「作品回复」等操作的对比度，保留原生抓手和举报红色。评论区只在用户没选过材质时默认使用液态玻璃。
- **Dock 尺寸：** 左右宽度可调到 85%–110%。原来的图文 80% 作为新默认 100%，不改变玻璃外壳和触控范围。朋友页保留抖音原生底栏。
- **模块设置：** 右上角的太阳／月亮按钮只切换模块设置的明暗，不影响抖音。「关于」页显示 QQ 群号 `1128552551`，可一键复制。

## 修复

- **消息与商城：** 列表覆盖到 Dock 背后时才采样，不再用不透明主题色填满未覆盖的像素。列表没有延伸到 Dock 时，使用轻量半透明材质。
- **消息列表：** 保留最后一行滑到 Dock 上方所需的余量，不再强制裁切列表。能确认底部空白由原生边距引起时，将这段空间转入列表的滚动留白。

## 安装与验证

- 需要 Android 13+、`arm64-v8a` 和支持 libxposed API 102 的框架。模块作用域只选抖音标准版，更新后完全退出并重新打开抖音。
- 版本 `0.5.0.60`，版本号 `221`。本地 132 项测试通过，Release 构建通过 APK 签名、对齐和包身份检查。下载正式版后可对照 Release 附带的 `sha256sums.txt`。
- 深色下的评论分享，以及消息、商城的底栏透光效果仍待实机确认。本版未包含同城入口修复。
