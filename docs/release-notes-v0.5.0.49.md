# SleepyLiquid v0.5.0.49

## Changes since the v0.5.0.45 test build

- **Back from a shared video or photo:** the native bottom bar stays usable until the module's dock has drawn. Known tab views can be restored with a shorter check; a new container still needs validation. The Messages list keeps Douyin's original layout and uses a lightweight translucent dock.
- **Back from another app:** window focus and the activity lifecycle determine when controls resume. Diagnostics can no longer interrupt that path by trying to serialize an unset refresh-rate value. Home feed action outlines can return before a video frame is available for the glass backdrop.
- **Use this template / 拍同款:** an out-of-bounds native button is moved inside the visible area when there is room. Its original click action is unchanged.
- **Diagnostics:** exports can include up to 192 recent events within 15 minutes, covering dock mounting, the sidebar, gestures, and page changes. With Root and retained OS logs, the ZIP can also contain Java and native crash stacks, the main thread during an ANR, and process exit reasons. No diagnostic screenshot is required. Export soon after the problem and note the time.

## Also included since the v0.5.0.38 stable release

- Drag the bottom dock to switch tabs on release. Backdrop updates continue while dragging. The default height is 58 dp; icons and labels scale together without vertical stretching, and saved sizes are kept.
- Auto color keeps the top bar, bottom dock, and channel drawer in the same light or dark mode. Fixed light glass shows more of the backdrop. Tint and selection accent are independent, with gray used when no custom accent is set. The settings app keeps its blue-and-white light theme.
- Like, comment, favorite, and share use matching translucent outlines. The favorite icon is a sharp five-point star. Avatar and music keep their glass rings; actions and counts are still provided by Douyin.
- Foreground windows and dialogs request the highest supported mode up to 120 Hz at the current resolution. Glass updates can follow the display or target 60, 90, or 120 Hz. These requests and scheduling targets do not guarantee actual frame rate.
- Douyin 41.0.x–41.3.x patch builds are checked against known resource profiles, including builds that share a version name. If only the dock layout can be verified, it uses the translucent fallback; an unrecognized layout stays native. The module home page shows which state was reached.

## Install and verify

- Android 13+, arm64-v8a, and LSPosed with libxposed API 102. Select only standard Douyin as the module scope. Update the module, then fully exit and reopen Douyin.
- Version `0.5.0.49`, code `210`. Local verification: 73 module and 38 runtime tests passed (111 total), plus the Debug build, V2 signature, and 16 KB alignment checks. Check the downloadable APK against the accompanying `sha256sums.txt`.
- Share-preview return and app switching still need device verification. This release does not claim that every intermittent crash or unexpected feed advance is fixed.

---

# SleepyLiquid v0.5.0.49 正式版

## 从 0.5.0.45 测试版升级

- **从分享视频或图片返回：**模块底栏还没画出来时，抖音原生底栏仍可点。原生标签没换就缩短复核，换了容器仍需重新确认。消息列表保留抖音原来的布局，底栏使用轻量半透明材质。
- **从其他应用切回抖音：**按页面生命周期和窗口焦点恢复控件。未设置的刷新率不再导致诊断写入中断恢复。回首页时，右侧轮廓可先显示，不必等玻璃取到视频帧。
- **拍同款：**按钮横向超出屏幕且有足够空间时，移回可见范围，保留抖音原生点击。
- **诊断包：**可保留最近 15 分钟内最多 192 条事件，包括底栏、侧栏、手势与换页。有 Root 且系统日志还在时，可补充 Java／原生崩溃栈、无响应时的主线程栈和进程退出原因。不用开启诊断图片，复现后请尽快导出并记下时间。

## 从上一正式版 0.5.0.38 升级还会获得

- 底栏可以按住横拖，松手切换标签；拖动时玻璃背景继续更新。默认高度 58 dp，图标与文字一起缩放，不再纵向拉伸，已保存尺寸保留。
- 自动模式下，顶栏、底栏、频道抽屉统一明暗。固定浅色让更多背景透出来。玻璃底色和强调色可分别设置，未设强调色时用灰色；模块设置页保持蓝白浅色。
- 点赞、评论、收藏、分享使用同尺寸半透明轮廓，收藏是有棱角的五角星。头像、音乐保留玻璃环，原生点击和计数不变。
- 抖音前台窗口和弹窗请求当前分辨率下最高可用档，最高 120 Hz。玻璃更新可跟随屏幕，也可选 60、90 或 120 Hz。实际帧率仍由设备和运行状态决定。
- 核验抖音 41.0.x–41.3.x 小版本，包括同名不同版本码的构建。只确认底栏结构时使用半透明兜底，无法确认时保留原生界面。接入状态可在模块首页查看。

## 安装与验证

- 需要 Android 13+、arm64-v8a 和支持 libxposed API 102 的 LSPosed。作用域只选抖音标准版，更新后完全退出并重新打开抖音。
- 版本 `0.5.0.49`，`code 210`。本地 73 项模块测试、38 项运行库测试通过；Debug 构建、APK V2 签名和 16 KB 对齐已核验。下载后可对照随包的 `sha256sums.txt`。
- 分享页返回和切应用仍需真机复验，不把这次改动视为所有偶发闪退或自动翻页均已解决。
