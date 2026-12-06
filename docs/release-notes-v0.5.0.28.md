# SleepyLiquid v0.5.0.28

> Glasmio 0.1.4 rendering and unified glass navigation, with a smaller 70% default for the four feed action icons. / 使用 Glasmio 0.1.4 渲染并统一玻璃导航，右侧四个操作图标默认缩小到 70%。

## What's New

### Glasmio 0.1.4 materials

The top bar, bottom Dock, feed actions, comment panel, and settings controls now use the same Glasmio glass pipeline for blur, refraction, edge highlights, and motion. The older private AGSL shader path is gone.

### One navigation language

Icon-and-label, icon-only, text-only, and grouped Dock layouts share the same Glasmio track, selection lens, and spring-driven press feedback. Compact and single-channel top bars keep their saved channel count and drawer entry. The settings Dock uses the same shared bottom sampling path.

### Smaller feed actions

The four action icons default to 70%. A one-time migration changes the previous default of 100% to 70%, while saved custom values remain unchanged. The glass plate now uses the same center as the scaled icon and is included in the pane bounds, so it stays round and attached at 70% to 130%.

### Settings layout

Settings are grouped into Appearance, Layout, Content, Interaction, and Reset. Search, standalone section pages, an explicit light/dark switch, Glasmio list rows, and the settings Dock make the page easier to scan. The dark theme keeps the purple background.

### Comment panel

The comment panel supports frosted, liquid, translucent, and opaque styles. Its half-screen shape follows the device corner radius, the full-screen shape removes the bottom radius, and the composer keeps a rounded translucent surface. Background capture is capped at 60 Hz.

### Rendering budget

Feed capture is capped at 60 Hz, rising to 90 Hz only while the Dock is held. Comment capture is capped at 60 Hz. The window still requests display-rate motion up to 120 Hz, but the cap applies to Surface reads and backdrop composition.

### Attribution

The About page now identifies Glasmio 0.1.4 and its Apache-2.0 license, and thanks Lingion and Sleepy contributors for the open-source glass and interaction work used by this module.

## Fixes

- The settings Dock no longer becomes opaque when the Douyin-side translucent-only option is enabled.
- Glasmio component clipping no longer cuts the settings slider above and below the Dock.
- A single-channel top bar no longer reserves a blank slot for a hidden drawer destination.
- Drawer selection uses a full-width row instead of a narrow capsule.
- A comment panel without its first backdrop frame falls back to light translucency instead of a gray opaque sheet.
- The 70% action icons no longer leave the glass plate offset or clipped.

## Known Limitations

- Douyin 41.3 variants still depend on the resource profile detected on the device. OEM and channel builds with different resource tables can require a new compatibility profile.
- Live video, picture posts, the comment panel, and all Dock layouts still need visual acceptance on a real device in this build.
- This build has no measured frame-rate, power, or temperature result. The 60/90/120 Hz values describe capture caps and window requests, not guaranteed rendering.

## Verification

- Tests: 62 passed, 0 failed, 0 errors, 0 skipped. Module tests 24, runtime tests 38.
- Build target: `0.5.0.28` / `189`.
- Package: `io.github.cold577.sleepyliquid`.
- LSPosed API: 102.
- Scope: `com.ss.android.ugc.aweme`.
- SDK: min 33, target 35.
- zipalign: passed.
- APK Signature Scheme v2: passed.
- Certificate SHA-256: `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`.
- APK SHA-256:
  - arm64-v8a: `00BF26548729FE4B0886002C90DFB56FF4DF4F142E5E2BE20FD647BB8EAE3B4A`
  - armeabi-v7a: excluded by the project ABI filter
  - x86_64: excluded by the project ABI filter

---

# SleepyLiquid v0.5.0.28

> 使用 Glasmio 0.1.4 渲染并统一玻璃导航，右侧四个操作图标默认缩小到 70%。累计范围从 0.4.3.16 到本版。

## 新增功能

### Glasmio 0.1.4 材质

顶栏、底栏、首页右侧操作、评论面板和设置控件改用同一套 Glasmio 玻璃管线，模糊、折射、边缘高光和动效来自同一套参数。旧的私有 AGSL 着色器路径已移除。

### 统一导航样式

“图标与字”“仅图标”“仅文字”“分组图标”四种底栏共用 Glasmio 轨道、选中镜片和弹簧按压反馈。紧凑顶栏和单频道顶栏保留用户设置的频道数量与抽屉入口。设置页底栏也使用共享的底部采样。

### 右侧图标缩小

点赞、评论、收藏、分享四个图标默认改为 70%。旧配置中缺失或沿用 100% 默认值的用户会执行一次迁移，之前自己保存的其他百分比继续保留。玻璃底板与图标共用中心，并纳入侧栏绘制范围，70% 到 130% 下都不再错位或被裁掉。

### 设置页整理

设置主页按“外观材质、界面布局、内容显示、交互体验、全局重置”分组，频道、顶栏、底栏、右侧操作和内容入口进入独立二级页。支持搜索、显式深浅色切换、Glasmio 列表行和设置底栏。深色主题保留原来的紫色背景。

### 评论面板

评论面板提供磨砂、液态、半透明和不透明样式。半屏状态沿用设备底部圆角，全屏状态去掉底部圆角，输入栏保持圆角半透明。评论背景采样上限为 60 Hz。

### 性能边界

首页背景采样上限为 60 Hz，按住底栏时提高到 90 Hz，评论面板上限为 60 Hz。窗口仍可请求最高 120 Hz 的显示动效，但该上限只限制 Surface 读取和背景合成。

### 来源与致谢

“关于”页列出 Glasmio 0.1.4、Apache-2.0 许可，并特别致谢 Lingion 和 Sleepy 贡献者提供的开源玻璃与交互实现。

## 修复

- 开启抖音侧“始终半透明”后，设置底栏不会再变成不透明块。
- Glasmio 组件不再裁切设置滑块的上下边缘。
- 单频道顶栏不再为隐藏的抽屉项留空位。
- 频道抽屉选中态改为全宽列表行，不再绘制窄胶囊。
- 评论面板首帧未就绪时只显示轻量半透明底色，不再出现灰色不透明层。
- 70% 图标下的玻璃底板保持居中，不再偏移或被图标容器裁切。

## 已知限制

- 抖音 41.3 系列仍依赖设备实际资源表。OEM 渠道包或资源表不同的构建可能需要新增兼容档案。
- 本版尚未对直播、图文、评论面板和全部底栏形态做本轮真机视觉验收。
- 本版没有实测帧率、功耗和温度。60/90/120 Hz 分别表示采样上限和窗口请求，不代表稳定帧率。

## 验证

- 测试：62 项通过，0 失败，0 错误，0 跳过。模块 24 项，运行库 38 项。
- 构建版本：`0.5.0.28` / `189`。
- 包名：`io.github.cold577.sleepyliquid`。
- LSPosed API：102。
- 作用域：`com.ss.android.ugc.aweme`。
- SDK：最低 33，目标 35。
- zipalign：通过。
- APK Signature Scheme v2：通过。
- 证书 SHA-256：`44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`。
- APK SHA-256：
  - arm64-v8a：`00BF26548729FE4B0886002C90DFB56FF4DF4F142E5E2BE20FD647BB8EAE3B4A`
  - armeabi-v7a：项目 ABI 过滤已排除
  - x86_64：项目 ABI 过滤已排除
