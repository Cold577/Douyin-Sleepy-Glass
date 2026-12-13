## SleepyLiquid 0.5.0.30 / code 191 — 首页右侧轮廓与头像外环 — 2026-12-11

- 源码身份为 `0.5.0.30` / code `191`，签名证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`。
- 自动化验证通过：`./gradlew.bat :douyin-module:testDebugUnitTest :runtime:testAndroidHostTest --no-configuration-cache --console=plain`。模块 25 项、运行库 38 项，共 63 项通过，失败、错误、跳过均为 0。
- Release 构建通过：`./scripts/build-release.ps1 -OutputPath ./outputs/0.5.0.30-release/SleepyLiquid-0.5.0.30.apk` 退出码 0。APK 为 6,303,548 字节，SHA-256 `4BE87E803937B172B87C7C37C63643777841FBA38CB521FCF687A0207CE6748F`。
- APK 验收确认 16 KB zipalign、APK Signature Scheme v2、包身份 `0.5.0.30` / code `191`、arm64-only、LSPosed API 102 元数据、`scope.list` 仅含 `com.ss.android.ugc.aweme`，并确认无额外运行时权限。R8 未引用资源清单为 `SleepyLiquid-0.5.0.30.resources-removed.txt`。
- 设置界面四张实机截图来自 realme RMX6688 / Android 17，已加入 README 的「界面预览」；抖音内的视觉、交互、帧率、功耗和温度验收仍需安装本版 APK 后完成。

## SleepyLiquid 0.5.0.27 / code 188 — 抖音 Dock 动画 — 2026-12-06

- 开发基线为 `0.5.0.19`（`9cb4f6b8`）。覆盖安装沿用 `io.github.cold577.sleepyliquid` 和 `.26` 的签名证书，版本码从 187 递增到 188。
- 抖音顶栏和底栏复用仓库所附 Glasmio 0.1.4 的 `NavigationTabMotion`。针对单频道、紧凑频道窗口、仅文字、仅图标和分组布局，模块沿用 `.19` 的图标、文字、点击目标与显示尺寸。独立按钮按各自的触摸状态驱动弹簧。
- Gradle 离线验证通过 `:douyin-module:testDebugUnitTest :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug`。模块 19 项、运行库 38 项全部通过。模块 JVM 测试使用 Java 21 加载 Glasmio 字节码，Android Release 使用 JDK 17 构建。Windows 图标打包任务从 `GLASMIO_PYTHON` 读取 Python 可执行文件。
- Release 脚本产物为 `outputs/0.5.0.27-release/SleepyLiquid-0.5.0.27.apk`，6,282,885 字节，SHA-256 `E00E79E3D9CC1535764364B990448C0EFF640CCF64771089B560AAB7AC9FCB6C`。已核验 zipalign、V2 签名、包身份、arm64-v8a、API 102 和单一作用域 `com.ss.android.ugc.aweme`。同目录的 `SleepyLiquid-0.5.0.27.resources-removed.txt` 记录 344 条未引用资源。
- 真机待验项目为抖音 41.3 按住底栏后反向拖动、紧凑顶栏横滑一次翻一格、单频道打开抽屉，以及分组底栏单侧按压。动效观感、实测帧率和功耗待设备验证。

## SleepyLiquid 0.5.0.19 / code 180 — 抖音评论面板与输入栏玻璃兜底 — 2026-12-05

- 评论面板继续复用 Glasmio Sheet 材质和既有采样链路。无首帧时的回退底色降低为轻量半透明，避免全屏展开期间形成灰色不透明层。
- 评论输入栏识别到字段时保留圆角半透明输入面板。遇到 41.3 变体没有独立字段背景时，改为给输入栏根容器应用圆角半透明底，并将输入控件自身保持透明，避免抖音原生白色整条背景盖住评论面板。
- 输入栏的原始背景、内边距、轮廓和文字颜色仍由 `StaticComposerGlass` 保存并在评论面板关闭时恢复。评论面板、输入栏和宿主视图的生命周期仍由 `FeedCommentAppearance` 统一管理。
- 自动化验证：`./gradlew.bat :douyin-module:testDebugUnitTest :douyin-module:assembleDebug --offline --no-configuration-cache --console=plain` 通过，退出码 0。
- Release 构建通过：`./scripts/build-release.ps1 -OutputPath ./outputs/0.5.0.19-release/SleepyLiquid-0.5.0.19.apk` 退出码 0。APK 为 6,282,885 字节，SHA-256 `8685A070923F7D4EED119A4315BDC74447AD832D0CEE413F8C21975E1400D827`。脚本完成 zipalign、APK Signature Scheme v2、包身份、arm64-only、LSPosed API 102 元数据、抖音单作用域、权限和 R8 资源报告检查。资源剔除清单为 `outputs/0.5.0.19-release/SleepyLiquid-0.5.0.19.resources-removed.txt`，共 344 行。
- 设备当前未连接，评论面板透明度、输入栏观感、顶栏单频道布局、抽屉选中态、实际帧率、功耗和温度仍待实机验证。

## SleepyLiquid 0.5.0.17 / code 178 — 设置底栏恢复 Glasmio 采样 — 2026-12-05

- 修复设置页被抖音侧“始终半透明”选项误伤的问题：模块设置 App 的 `GlasmioTheme` 不再用 `render_translucent_only` 打开 `reduceTransparency`，避免 Glasmio 直接绘制完全不透明底色。该选项仍继续通过 `LocalLightweightGlass` 作用于抖音宿主控件。
- 设置底栏对齐 Glasmio 示例的共享采样链路：`ModuleScreens.kt` 新增 `rememberSharedGlassBackdrop(sampledBase, base)`，底栏与 `LocalGlassBackdrop` 改用底部 240dp 半分辨率采样，页面内容仍录进全屏 `sampledBase`。
- 自动化验证通过：`./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --console=plain`（退出码 0）。
- Release 构建通过，APK `outputs/0.5.0.17-release/SleepyLiquid-0.5.0.17.apk`，6,266,501 字节，SHA-256 `43358B3FB77562C628952306F2119D9AE8C970A2E3C1CB24540E036769DDFE28`。zipalign、V2 签名、包身份 code178/version0.5.0.17、arm64-only、LSPosed API 102 元数据、权限最小化检查均通过。R8 资源剔除清单为 `SleepyLiquid-0.5.0.17.resources-removed.txt`。
- 未实机验证：设备未连接，未测量实际透明观感、帧率、功耗或温度。

## SleepyLiquid 0.5.0.16 / code 177 — 设置底栏同步 Glasmio 0.1.4 — 2026-12-05

- 设置页底栏不透明与滑块截断排查到复合构建替换：`settings.gradle.kts` 的 `includeBuild("Glasmio-main/Glasmio-main")` 使 `io.github.neoruaa.glasmio:*:0.1.4` 实际编译为仓库内旧源码，而 Maven AAR 与其存在版本差异。
- 将 Glasmio 0.1.4 AAR sources 的 glasmio-core/glass/ui/scaffold main 源码同步覆盖到复合构建目录，`NavigationBarSurfaceHeight` 恢复正式版 62dp、紧凑控件 48dp、展开项 54dp，并移除正式版已删除的导航外层 `clip(Capsule())`，滑块不再被底栏外层裁剪。
- 调用方适配正式 0.1.4 API：删除已不存在的 `forceDarkMaterial` 传参（`GlassNavigation.kt`、`ModuleScreens.kt`），深色材质回到 Glasmio 自身环境判定。
- 宿主 `runtime` 与 `sample` 补齐 compileSdk 37.1（KMP 使用 `compileSdk { version = release(37) { minorApiLevel = 1 } }`），Glasmio 图标任务改用 bundled Python 打包精选 SF 资产。
- 自动化验证通过：`./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --console=plain`（退出码 0）；依赖图确认 `io.github.neoruaa.glasmio:*:0.1.4 -> project ':Glasmio-main:*'`。
- Release 构建通过，APK `outputs/0.5.0.16-release/SleepyLiquid-0.5.0.16.apk`，6,266,501 字节，SHA-256 `9077D178D30BDEA04F48D0E5127D1D0A43EF979B4C69DF4825731FC102AA6F99`。zipalign、V2 签名、包身份 code177/version0.5.0.16、arm64-only、LSPosed API 102 元数据、权限最小化检查均通过。R8 资源剔除清单为 `SleepyLiquid-0.5.0.16.resources-removed.txt`。
- 未实机验证：用户明确本轮不出装，手机充电中。设置底栏透明、滑块上下溢出、按压渲染和搜索钮观感待实机确认。

## SleepyLiquid 0.5.0.15 / code 176 — 设置页 Apple 动效与 SF 资产瘦身 — 2026-12-05

- 深色外观按钮修复：`ModuleScreens.kt` 的 `setDark` 现在同时写 `material_mode` 和 `settings_theme`，右上角太阳/月亮切换立即生效，颜色模式选择器与抖音侧玻璃材质同步。
- 底栏 Dock 按压弹性回弹改用 Apple 动量基线（damping 0.8 / response 0.3），仅手势释放带速度时使用；设置页折叠与展开仍走 Material3 motionScheme 临界阻尼弹簧，无过冲。
- `CustomizationScreens.kt` 选项卡与排序页内边距从 20dp 收紧到 16dp，对齐 Glasmio 列表行距；折叠动画参数不变。
- 底栏镜头按压扩张按 Glasmio 源码确认：TabBarIndicator 居中扩 16dp 属原生设计，布局不改。设置页底栏与搜索钮 8dp 间距与 sample 一致，"关于"文字未截断。
- 新增 `glasmio.sfcompose.sourceRoots=douyin-module/src/main;runtime/src/androidMain` 精选打包，SF 符号资产从 8087 个（71MB）降到 110 个（0.7MB），APK 从 76.6MB 回到 6.3MB，符合包体积规范。
- Release 构建通过，APK `outputs/0.5.0.15-release/SleepyLiquid-0.5.0.15.apk`，6,348,421 字节，SHA-256 `FEB615BD4FED333C6AA7E9C6AE88B27EC1DEF2709F63021FCA66FAC93A0C61E6`。zipalign、V2 签名、包身份 code176/version0.5.0.15、arm64-only（2 个 .so）、LSPosed API 102 元数据、权限最小化检查均通过。R8 资源剔除清单为 344 项。
- 用户在充电，本轮未连接 ADB。深色按钮切换、颜色模式选择、底栏按压回弹与镜头不截字、设置页间距观感待实机确认。

## SleepyLiquid 0.5.0.4 / code 165 — Glasmio 底栏镜片与直播半透明 — 2026-12-02

- 底栏四栏布局改用 Glasmio 的 88.25dp 选中宽度，不再使用会把镜片压成窄椭圆的分栏宽度；新增单元测试覆盖四栏镜片宽度与步距。
- 选中内容改为独立透明 source portal，并通过 `nativeControlLens(liftedContent = ...)` 交给 Glasmio 镜片着色器。拖动和按压期间，镜片直接采样底栏源图层，执行原生模糊、折射和选中内容传递。
- 直播场景切换到现有轻量半透明材质，暂停直播 Surface 液态采样；退出直播或切换到普通视频后恢复常规采样。新增面板在直播半透明期间也会立即应用轻量材质。
- 顶栏、右侧组件和评论 Sheet 继续复用现有 Glasmio 组件与 `ModuleGlasmioSurface` / `GlasmioSheetSurface` 路径；本轮未改动设置页。
- 自动化检查通过：`:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug :douyin-module:testDebugUnitTest --offline --no-configuration-cache --console=plain`，114 个任务成功。
- Release 构建通过，APK `outputs/0.5.0.4-release/SleepyLiquid-0.5.0.4.apk`，4,430,745 字节，SHA-256 `33670B1B0AF0E9F28EDEF7B1FBFE4C83ECD57F2F4519486A48B935F7312088EB`。zipalign 16KB、V2 签名、证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`、包身份 code165/version0.5.0.4、arm64-only、LSPosed API 102 元数据、scope `com.ss.android.ugc.aweme` 和权限最小化检查均通过。R8 资源剔除清单为 344 项。
- ADB 未检测到设备，本轮未安装 APK。底栏实际外观、拖动镜片模糊、顶栏/右侧/评论区的 Glasmio 观感、直播半透明切入及退出恢复仍待实机确认；未测量帧率、功耗或温度。

## SleepyLiquid 0.4.3.16 / code 160 — 加号玻璃挖空与底栏角标修复 — 2026-12-01

- 变更：关注加号背后的玻璃挖空从宽触摸目标椭圆改为加号中心圆形区域；底部未读角标识别增加 Tab 包含关系兜底，移除未使用的旧识别函数。
- 自动化检查通过：`:douyin-module:assembleDebug :douyin-module:testDebugUnitTest --offline --no-configuration-cache`。
- Release 构建通过，APK `outputs/0.4.3.16-release/SleepyLiquid-0.4.3.16.apk`，2,802,743 字节，SHA-256 `9D27D771BD3C4B3A7A140719EED97D554EAEBF577D986269DF23147E1E862E1F`。zipalign、V2 签名、证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`、包身份 code160/version0.4.3.16、arm64-only、LSPosed API 102 元数据、scope 和权限检查均通过。R8 资源剔除清单为 335 项。
- 设备验证：待用户实测。请检查普通/直播头像下关注加号不再被玻璃遮住一半，头像液态边框保持圆形；从底栏商城切到朋友后再返回，右上角红点随原生未读状态显示、消失。

## SleepyLiquid 0.4.3.15 / code 159 — 关注浮层裁切修复 — 2026-12-01

- 头像玻璃承载范围加入关注加号完整边界。此前加号常在头像环外露出下半部分，超出侧栏画布时被父容器裁切；现在整颗加号在顶层完整显示。
- 保留 0.4.3.14 的完整圆形头像环、顶层关注浮层和原生点击转发。
- 自动化检查通过：`:douyin-module:assembleDebug :douyin-module:testDebugUnitTest --offline --no-configuration-cache`。Release 构建通过，APK `outputs/0.4.3.15-release/SleepyLiquid-0.4.3.15.apk`，2,802,743 字节，SHA-256 `D4E2EB58F2C718BEFCC6BE7A967DD36E24934D35EEBC3C1346803EEAE64B2603`。zipalign、V2 签名、证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`、包身份 code159/version0.4.3.15、arm64-only、LSPosed API 102 元数据、scope 和权限检查均通过。R8 资源剔除清单为 335 项。
- 本轮未连接测试设备，未安装 APK。加号完整显示、顶层层级、点击关注和滑动切换后的还原仍待实机验证。

---

## SleepyLiquid 0.4.3.14 / code 158 — 头像环与关注顶层浮层 — 2026-12-01

- 头像液态环改为以头像最大边为基准的完整圆形轮廓，不再在关注加号位置挖孔。
- 关注加号复用原按钮 Drawable，按原坐标和透明度渲染在侧栏玻璃顶层；点击转发原生关注。加号隐藏、头像玻璃关闭、面板隐藏或关闭时恢复原生加号。
- 新增侧栏专用承载层，玻璃在底层、关注加号浮层在顶层，不改变视频层和右侧其他控件。
- 保留 0.4.3.13 全区域沉浸、系统手势隐藏、设置主页搜索，以及 0.4.3.12 评论 60Hz 采样和 0.4.3.11 顶栏修复。
- 自动化检查通过：`:douyin-module:assembleDebug :douyin-module:testDebugUnitTest --offline --no-configuration-cache`。Release 构建通过，APK `outputs/0.4.3.14-release/SleepyLiquid-0.4.3.14.apk`，2,802,743 字节，SHA-256 `60D2C904F85A2F451D8EFDCE10FF7B01912FBD68CE2A31486A9B299612ACB2F7`。zipalign、V2 签名、证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`、包身份 code158/version0.4.3.14、arm64-only、LSPosed API 102 元数据、scope 和权限检查均通过。R8 资源剔除清单为 335 项。
- 本轮未连接测试设备，未安装 APK。头像环完整度、加号顶层位置、点击命中、未关注/已关注状态切换、透明度还原和滑动切换恢复均待实机验证。

---

## SleepyLiquid 0.4.3.13 / code 157 — 全区域沉浸与设置搜索 — 2026-12-01

- 底部沉浸不再只绑定首页底部 Dock：页面扫描和评论、输入覆盖期间都会应用沉浸设置。开启底部沉浸后隐藏系统导航手势条，切换为底部上滑临时唤出；关闭后恢复系统导航条和原行为。
- 设置主页顶部新增 Sleepy 玻璃搜索框，只在主页显示。可按分组和常用设置关键词过滤，结果跳转对应设置页；主页常规内容和搜索结果互斥显示。
- 保留 0.4.3.12 的评论 60Hz 动态采样和 0.4.3.11 的顶栏切换修复。
- 自动化检查通过：`:douyin-module:assembleDebug :douyin-module:testDebugUnitTest --offline --no-configuration-cache`。Release 构建通过，APK `outputs/0.4.3.13-release/SleepyLiquid-0.4.3.13.apk`，2,802,743 字节，SHA-256 `E3BB7940A3C9A09D9D7C75C58DC2397874043A5A976B3BCC3A7F13D79A1EFFD4`。zipalign、V2 签名、证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`、包身份 code157/version0.4.3.13、arm64-only、LSPosed API 102 元数据、scope 和权限检查均通过。R8 资源剔除清单为 335 项。
- 本轮未连接测试设备，未安装 APK。系统导航条实际隐藏/恢复、评论页与输入页沉浸、底部上滑临时唤出、设置搜索跳转和功耗表现均待实机验证。

---

## SleepyLiquid 0.4.3.12 / code 156 — 评论背景恢复动态采样 — 2026-12-01

- 恢复评论磨砂背景的持续动态采样，调度频率封顶 60Hz。屏幕刷新率低于 60Hz 时跟随实际刷新率，屏幕刷新率不可用时按 60Hz 调度。
- 保留 0.4.3.11 的顶栏切换修复：频道转场期间继续隐藏原生顶栏，并在每帧重申隐藏状态。
- 新增频率边界单测，覆盖高刷屏封顶、低刷屏跟随与无效刷新率回退。
- 自动化检查通过：`:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug :douyin-module:testDebugUnitTest --offline --no-configuration-cache --console=plain`，125 个 Gradle 任务成功。
- Release 构建通过，APK `outputs/0.4.3.12-release/SleepyLiquid-0.4.3.12.apk`，2,802,743 字节，SHA-256 `F6CA229F771F2C460A1F0699B8B2804B96319FC6E74EDBC02925040F45DA83C7`。zipalign、V2 签名、证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`、包身份 code156/version0.4.3.12、arm64-only、LSPosed API 102 元数据、scope 和权限检查均通过。R8 资源剔除清单为 335 项。
- ADB 当前未发现设备，本轮未安装 APK，也未进行评论动态背景效果、实际采样频率、发热或顶栏切换的实机验证。

---
## SleepyLiquid 0.4.3.11 / code 155 — 顶栏切换闪原生栏 — 2026-12-01

- 修复频道来回切换时原生顶栏闪现：频道项在转场动画中短暂不可见时不再立刻恢复原生栏，而是在 600ms 保持期内继续隐藏并保留玻璃 Dock；转场结束仍不可见才交还原生栏。绘制前同时重申原生栏隐藏，覆盖抖音在动画中改回容器 alpha 的情况。
- 评论磨砂曾在弹窗稳定后采样一次并冻结，失败最多重试 3 次；磨砂评论面板显示期间曾跳过首页部件逐帧绑定、原生填充清理和重复树扫描。0.4.3.12 恢复为动态采样。
- Release 使用 `scripts/build-release.ps1` 构建成功并退出 0：zipalign、APK Signature Scheme v2（证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`）、包身份 `versionCode=155` / `versionName=0.4.3.11`、arm64-only ABI、LSPosed API 102 元数据、scope 与权限最小化检查通过。
- APK `outputs/0.4.3.11-release/SleepyLiquid-0.4.3.11.apk`，2,802,743 字节，SHA-256 `886DD3B46556A17FD9273CFAD45C8204A28A786AA4233314B7C0033AB1A59AC2`。R8 资源剔除清单 `outputs/0.4.3.11-release/SleepyLiquid-0.4.3.11.resources-removed.txt`。
- 已安装到 PDSM00（OPPO，Android 15，抖音 41.3.0 / 410301），包管理器报告 155 / 0.4.3.11。来回切换频道录像对比和评论弹窗帧耗时尚未实机测量。

---
## SleepyLiquid 0.4.3.9 / code 153 — 41.3 顶栏频道绑定 — 2026-11-30

- 修复紧凑顶栏玻璃 Dock 被原生频道容器透明度一同隐藏的问题。频道 Dock 在窗口级宿主绘制，按原生频道 View 的屏幕位置布局，并保留原生点击回调。全部频道隐藏或关闭顶栏时，绑定器隐藏原生绘制，同时保留已解析频道目标供后续恢复。
- 本地 Gradle 检查通过：`:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --offline --no-configuration-cache --console=plain`。Android Host Test 报告包含 5 个测试套件。Release 使用 `scripts/build-release.ps1` 构建成功。
- APK `outputs/0.4.3.9-release/SleepyLiquid-0.4.3.9.apk`，versionName `0.4.3.9`，versionCode `153`，大小 2,786,359 字节，SHA-256 `3A399371E111D28FF4439D1A067731DE7C809A6DFF0DD0B8E2C4D28109F2519E`。V2 签名证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`。zipalign、LSPosed API 102 元数据、scope `com.ss.android.ugc.aweme` 和 arm64 ABI 检查通过。
- R8 未达资源清单为 335 项，位于 `outputs/0.4.3.9-release/SleepyLiquid-0.4.3.9.resources-removed.txt`。ADB 未列出设备，41.3 横滑经过商城、隐藏商城后横滑、调整频道顺序和恢复频道的实机行为尚待确认。

# SleepyLiquid 0.4.3.7 / code 151 — settings entry and version-card placement — 2026-11-30

- Settings root page now uses a right-side “隐藏桌面图标” switch below the restore-defaults card. The separate Launcher Activity Alias keeps LSPosed module settings reachable while the desktop icon is hidden.
- Moved the Douyin version compatibility card above the diagnostics card on the home page.
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --offline --no-configuration-cache --console=plain` passed. Release package identity is `0.4.3.7` / `151`.
- Release APK `outputs/0.4.3.7-release/SleepyLiquid-0.4.3.7.apk` is 2,786,359 bytes, SHA-256 `2554758E37851B7539B1BA18BFE8730EF134695C79942D0B67484D34A035CA54`.
- Release checks passed for R8 resource shrinking, zipalign, APK Signature Scheme v2, signer certificate, arm64-only ABI, permissions and LSPosed API 102 metadata. R8 reported 335 removed resources.
- ADB had no connected device during validation. Switch interaction and the resulting desktop-icon enable/disable remain unverified on a phone.

---
# SleepyLiquid 0.4.3.6 / code 150 — settings entry controls and full-screen double tap — 2026-11-30

- Added an application-entry card on the settings root that hides or restores the desktop icon through a dedicated launcher Activity Alias. The LSPosed module-settings Activity remains available while the desktop icon is hidden. Restoring defaults re-enables the launcher icon.
- Moved the comment-background controls into `玻璃与颜色`, moved the side-action confirmation control into `视频右侧按钮`, and added a `全屏双击` action choice for native like, comment, collect, or share. Custom actions forward the current feed item's native action target. Right-side controls, comment UI, the top bar, and the Dock do not participate in the custom action.
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --offline --no-configuration-cache --console=plain` passed. The Release script passed R8 and resource shrinking, zipalign, APK Signature Scheme v2, the configured signer certificate, package identity, arm64-only ABI, permission, and LSPosed metadata checks.
- Independent APK inspection confirmed package `io.github.cold577.sleepyliquid`, version `0.4.3.6` / code `150`, 16 KB zipalign, V2-only signing with certificate SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`, LSPosed API 102, scope `com.ss.android.ugc.aweme`, and one `arm64-v8a` native library. The Release Manifest contains both the launcher alias with `android.intent.category.LAUNCHER` and `MainActivity` with `de.robv.android.xposed.category.MODULE_SETTINGS`.
- APK `outputs/0.4.3.6-release/SleepyLiquid-0.4.3.6.apk`, 2,802,743 bytes, SHA-256 `E0C8BB560902ED00009ED7F2A0365F8295E235E65AB6312D17CAF3F28AA4D1FD`. The R8 report lists 335 removed resources and is 20,337 bytes.
- ADB reported no connected device during validation. Desktop icon hide/restore, all four full-screen double-tap actions, exclusion of comment, top-bar, Dock, and right-side controls, interaction with side-action confirmation, and runtime power cost have not been verified on a phone.

---
# SleepyLiquid 0.3.126 / code 140 — comment input — 2026-11-29

- Adds a one-shot local Window PixelCopy capture on the home-feed comment button before opening, with cancellation, expiration, and off-thread Gaussian blur for the input background. The input surface uses a white 12% tint, subtle top highlight and rounded outline. Native input controls and actions remain.
- The existing liquid comment sheet tint is reduced locally. Existing 0.3.125 changes for channel and comment appearance settings, page-coordinate composition and follow-button clipping are retained, along with the 0.3.124 comment-dismissal changes.
- Offline `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug` passed. The Release script passed R8, zipalign, V2 signature and certificate, package identity, arm64 ABI, metadata and permission checks.
- APK `outputs/0.3.126-release/SleepyLiquid-0.3.126.apk`, 2,786,359 bytes, SHA-256 `14e6a1e3b8039712884e3539681e024e39e134b3b603ae29ddc108d24b99d0b8`.
- Installed over 0.3.125 on RMX6688, package manager reports 0.3.126 / 140. Window PixelCopy may not include a separate video Surface and is not proven to capture the full composited scene. Capture currently applies only to the home-feed sidebar comment entry. Input layout, navigation overlap, sending, video/image/text background and comment dismissal behavior have not been verified on device. The existing host list spacing and insets are unchanged.

---
# SleepyLiquid 0.3.124 / code 138 — comment exit and sidebar rings — 2026-11-29

- Retain feed panes when comment sampling temporarily takes ownership. The comment presentation gate keeps the home controls hidden while an observed comment container remains visible, and requests a discovery scan after it becomes invisible or detaches. No native navigation visibility or immersive setting is forced.
- Preserve even-odd fill in the avatar and music ring outline and optical profile paths to avoid filling the ring center.
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug` passed offline. The Release script passed R8, zipalign, V2 signature and certificate, package identity, arm64 ABI, metadata and permission checks.
- APK `outputs/0.3.124-release/SleepyLiquid-0.3.124.apk`, 2,786,359 bytes, SHA-256 `2dc9882fa85838906757309dd0ed291ffadadf2f4c06ba4b02b575c8d72fa8fa`.
- Installed over 0.3.123 on RMX6688 with Douyin 41.3.0 / 410301. Package manager reports 0.3.124 / 138. Comment opening, partial collapse, full dismissal animation, rapid reopen, bottom immersion, other overlays and avatar/music appearance remain unverified on device. No power or GPU measurement was taken.

---
# SleepyLiquid 0.3.123 / code 137 — follow-up — 2026-11-29

- Compact top Dock can swipe through channel windows while preserving the saved visible-channel count. Channel taps invoke the host target. Expanded Dock keeps a separate drawer button.
- Comment glass uses its configured video source even when its visible bounds do not overlap the sheet. The host background remains in place if the glass pane cannot be created.
- Private-message banner matching is restricted to the host widget class. Native background, outline and text colors are restored only when still owned by the module. The banner uses a translucent fill; one-shot capture and Gaussian blur are not implemented.
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug` passed offline. `scripts/build-release.ps1` passed the Release build, R8 shrink, zipalign, V2 signature and certificate, package identity, ABI, metadata and permission checks. Scope contents were independently inspected and contain only `com.ss.android.ugc.aweme`.
- APK: `outputs/0.3.123-release/SleepyLiquid-0.3.123.apk`, 2,786,359 bytes, SHA-256 `d70fcfea8712d62a9788454015078ea768c9208d09b2ea3cd1651fd270c08320`. Resource shrink report lists 335 entries.
- No ADB device was connected. None of the new changes were installed or verified on a phone. Verify compact Dock gestures, channel clicks and drawer, comment rendering and restoration, private-message banner appearance, avatar/music rings, friends page bottom overlay, unread indicator and double-tap interaction on Douyin 41.3.0. No performance or thermal measurement was performed.

---
# SleepyLiquid 0.3.122 / code 136 — Douyin module follow-up — 2026-11-29

- Source changes target the feed avatar/music rings, in-process private-message banner, compact top Dock composition, friends/messages page bottom reserve, default channel count 2, and the comment-sheet Sleepy pane. The avatar/music ring path now follows DYLT's z-order model: the sidebar glass is above native children, with the measured 3 dp/7 dp ring expansion; the banner identifies `ImPushNotificationWidget` and removes its native card face before applying the translucent surface.
- `:douyin-module:compileReleaseKotlin` passed with JDK 17, Android SDK 37 and the repository Gradle cache. The Release script passed `assembleRelease`, zipalign, V2 signing, the fixed certificate check, package identity `io.github.cold577.sleepyliquid` / `0.3.122` / `136`, arm64-only native libraries, LSPosed API 102 metadata, permission checks and R8 resource shrinking.
- APK: `outputs/0.3.122-release/SleepyLiquid-0.3.122.apk`, 2,769,975 bytes, SHA-256 `52f3c0162be2c160f639bf4fb5ab8311cecdab5b498e3eab83bd9cf2c4070e1e`. R8 resource report: `outputs/0.3.122-release/SleepyLiquid-0.3.122.resources-removed.txt`.
- No ADB device was connected during this pass. The APK was not installed or visually inspected on a phone. Avatar/music ring visibility, banner targeting and readability, compact Dock touch/drag behavior, friends/messages bottom spacing, comment-sheet sampling, and frame/power cost remain unverified on device.

---# SleepyLiquid 0.3.114 / code 128 — Douyin 41.3.0 Release rebuild — 2026-11-28

- Updated the root Gradle project from 0.3.113 / code 127 to 0.3.114 / code 128. The Release identity assertion and current-version documentation now match the build configuration.
- `scripts/build-release.ps1` passed `assembleRelease`, zipalign, V2 signing, certificate verification for SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`, package identity, API 102 metadata, Douyin-only scope, arm64-only native libraries, permission checks, and R8 resource shrinking. The script now reads `jar.exe` from `JAVA_HOME` and accepts the current `apksigner` signer-certificate output format.
- Installed 0.3.114 over the existing package on the OPPO PDSM00 (`PVPJOZEQRGHQD6G6`). LSPosed 2.1.1 / API 102 reported the module enabled with only `com.ss.android.ugc.aweme` in scope. A clean Douyin cold start loaded the module APK's arm64 native library, reached the Home feed, rendered the glass top and bottom controls, and produced no Douyin or module crash-buffer entry.
- The module settings page reported Douyin 41.3.0 (410301) and a host attach report. The first pre-cold-start launch logged startup-manager blocks for the module SettingsProvider and fell back to cached settings. The clean cold start did not repeat those Provider errors. No frame-rate or power measurements were taken.
- APK: `outputs/0.3.114-release/SleepyLiquid-0.3.114.apk`, 2,769,975 bytes, SHA-256 `d47067cf5d785bf3561d48422fdfb7f3a7f5bea08657f849c343a0a4dbe062b8`.

---
# SleepyLiquid 0.3.113 / code 127 — Douyin 41.3.0 music panel and daily ring — 2026-11-27

- The reported music clip had its ordinary music panel e+_ marked GONE and its sibling music panel still visible. The module now identifies the sibling by its disc hierarchy and hides the complete panel under the existing music switch.
- The reported daily ring remained visible with the avatar hidden in 0.3.112. This release maps the native i_v ring on 41.3.0 and applies the daily suppression when either the daily-entry switch or the avatar hiding switch is enabled.
- Installed 0.3.113 on the OPPO PDSM00. In the Recommendation feed, a laid-out i_v ColorRingView (145 × 145 px) was INVISIBLE while the avatar was GONE. The alternate music panel stayed GONE across the sampled items. On a clip with an independent sibling in the same music frame, that sibling remained visible. The separate four-channel top Dock was visible on the initial and subsequent items. The exact reported works were captured before the update and were not reopened on the final build.
- Runtime assembly, cached host tests, sample Debug and module Debug passed. The signed Release passed R8 shrinking, 16 KB zipalign, APK Signature Scheme v2, arm64-only and LSPosed API 102 metadata with Douyin-only scope. R8 listed 335 removed resources.
- APK: outputs/0.3.113-release/SleepyLiquid-0.3.113.apk, 2,769,975 bytes, SHA-256 c0d936393b1fd8d1b805c01aac2167d93bbca8482bf3a3cf1668d8bb9195ad46.

---

# SleepyLiquid 0.3.109 / code 123 — Douyin 41.3.0 comments and Dock — 2026-11-27

- Compared the supplied DYLT 1.8.5.3 APK and the installed Douyin 41.3.0 / 410301 host. SleepyLiquid applies a translucent tint to the host comment sheet, using the host palette for contrast. The two version-specific video scaling service methods skip requests for the comment panel while the option is enabled. The comment sheet adds no frame capture, blur, or shader.
- On OPPO PDSM00 (Android 15, 1080 × 2400), version 0.3.109 installed over the previous candidate and Douyin reopened with module UI visible. In Recommendation, the same active video surface measured `[0,471][1080,1911]` with the comment sheet visible and again after closing it. View scale remained 1.0 and vertical translation remained 0. The light palette retained the host's dark comment text.
- The Groupon viewport reached y=2400 on first entry and after switching to Messages and back. The Messages frame reached y=2400 after releasing its native 125 px bottom margin. Both scrolling lists retained bottom padding and drew content behind the Dock. The Messages margin and list padding restored on exit in the previous candidate with the same Messages implementation.
- The settings card and four 26 dp sidebar icon styles were visually checked in this iteration. Native Like and Collect actions, the dark comment palette, and long-term power or frame timing were not individually measured on the final APK.
- Gradle runtime assembly, cached host tests (38 tests, no failures), sample Debug and module Debug passed. Release R8, 16 KB zipalign, APK Signature Scheme v2, arm64-only, and LSPosed API 102 metadata with the Douyin-only scope passed. R8 listed 335 unreachable resources.
- APK `outputs/0.3.109-release/SleepyLiquid-0.3.109.apk`, 2,769,975 bytes, SHA-256 `d7476290aef1414b9987961f5603533503cfad1e3c5cf8bea8a8911301dbff1c`.

---

# SleepyLiquid 0.3.99 — Douyin 41.3.0 feed viewport stability — 2026-11-27

- The 0.3.98 report captured a 146 px viewport gap and measured spacer despite a requested spacer height of zero. Both screenshots show the same video and foreground changing vertical position while the Dock stays fixed. The revised implementation anchors the verified Home pager to its parent bottom and hides the native spacer visually while leaving its height to the host. Standard and optimized relative layouts are supported. The Dock keeps its 60 dp default and saved custom values. The existing `X.1U7Q` video producer binding is packaged.
- `./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --offline --no-configuration-cache --console=plain` passed. Host test results were up to date. The Release script passed R8 shrinking, zipalign, the configured V2 signing certificate, package identity, manifest checks, API 102 and Douyin-only scope, and arm64 checks. R8 recorded 335 unreachable resources.
- APK `outputs/0.3.99-release/SleepyLiquid-0.3.99-code113-Douyin41.3.0.apk`, 2,737,207 bytes, SHA-256 `c2ffaa848182f75bc97ff5de9581aff5ae529120392ea361950909bc3607f98c`.
- ADB reported no connected device. Playback stability, visible coverage below the Dock, restoring the native viewport, and pane rendering during consecutive videos require device validation.

---

# SleepyLiquid 0.3.98 — Douyin 41.3.0 feed bottom spacer and playback frames — 2026-11-27

- Restored the default Dock height to 60 dp and retained saved height preferences. The active Home feed now collapses the matching 41.3.0 `BottomSpace` under the viewport, restoring its original height when the scene changes or the Dock is disabled.
- Added the verified 41.3.0 `X.1U7Q` player binding to the existing frame resolver. The throttled runtime report now includes the feed viewport gap, spacer height, and the frame status of each glass pane, with no screenshots or feed text.
- `./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --offline --no-configuration-cache --console=plain` passed. The up-to-date host test results record 38 tests, 0 failures, and 0 errors. Release assembly and R8 shrinking passed through `scripts/build-release.ps1`; the script excludes `lintVitalRelease`.
- The signed Release APK passed zipalign, APK Signature Scheme v2, the configured release certificate, the package identity `io.github.cold577.sleepyliquid` version `0.3.98` / code `112`, Release manifest checks, arm64-only native code, and API 102 metadata with scope `com.ss.android.ugc.aweme`. The APK contains the updated player binding and diagnostic fields. R8 recorded 335 unreachable resources.
- APK `outputs/0.3.98-release/SleepyLiquid-0.3.98-code112-Douyin41.3.0.apk`, 2,737,207 bytes, SHA-256 `3dc3a8af263eee33fe7e66bed806d5aa7ea9f8dffbe60bc7b342b9e1850fd552`.
- ADB returned no connected devices. Device acceptance is pending for the area below the Dock, glass rendering across consecutive Recommendation videos, and restoration when switching away from the Home feed. No runtime power measurements were taken.

---

# SleepyLiquid 0.3.97 — Douyin 41.3.0 navigation and feed video — 2026-11-27

- Navigation keeps its native controls when replacement layout or selection cannot be established. The bottom Dock defaults to 50 dp and its actual bounds drive feed foreground and seek-bar clearance. Mall and Messages keep their native bottom reserve until the corresponding scrolling list can take it over.
- Feed discovery scopes the video producer, photo detection, and sidebar to the centered vertical feed item. Mall, Messages, and Profile prefer their own content roots when selected.
- Runtime assembly, cached host tests, sample Debug assembly, and module Debug assembly passed. The final Release compiled and passed R8 shrinking, zipalign, signature scheme v2, package identity, manifest, API 102 metadata, Douyin-only scope, and arm64 checks. The resource report contains 335 entries.
- APK `outputs/0.3.97-release/SleepyLiquid-0.3.97-code111-Douyin41.3.0-nav-video.apk` is 2,737,207 bytes with SHA-256 `3ca78efa67b63a5fefdf7859f421012176c722906f2952f7fa9b57abbbc2f615`.
- ADB had no connected device at acceptance. Continuous Recommendation video rendering, sidebar positioning, and Mall, Messages, and Profile navigation require device verification.

---

# SleepyLiquid 0.3.96 — Douyin 41.3.0 comment backdrop — 2026-11-27

- Reworked the comment panel background as a host Drawable replacement following the inspected DYLT approach: capture the visible feed `TextureView` on demand, render through an 8dp `RenderEffect` blur, and apply a light/dark translucent tint while preserving the host panel's rounded corners. Sampling is limited to one frame per 100ms at no more than 480x900. The original background is restored and the captured bitmap and scheduled refresh are released when disabled, when the panel closes, or when the target changes. When no readable TextureView is present, the panel uses a translucent fallback.
- The source capture is narrower than DYLT's ancestor-RenderNode recording, which can include non-TextureView sibling content. SurfaceView-only and other non-TextureView scenes use the translucent fallback and need a device-driven follow-up if they occur on the target feed.
- Updated the setting description to match the sampling and blur behavior. This change is limited to the comment panel. Top-bar, bottom Dock, and other-page fixes were not modified or re-verified in this pass.
- Validation command `./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --no-configuration-cache --console=plain` passed. `:runtime:testAndroidHostTest` was up to date. Release packaging and the acceptance checks in `scripts/build-release.ps1` passed for package `io.github.cold577.sleepyliquid`, version `0.3.96` / code `110`, zipalign, APK Signature Scheme v2, the configured release certificate, LSPosed API 102 metadata, the existing `com.ss.android.ugc.aweme` scope, arm64-only native library, and R8 resource shrinking.
- Release APK `outputs/0.3.96-release/SleepyLiquid-0.3.96-code110-Douyin41.3.0-comment-dylt-style.apk`: 2,720,823 bytes; SHA-256 `2b204c76a1b0ac1116b4629a5f242697abc2a69d73a07a157936d40de5fdb544`. R8 reported 335 unreachable resources in `outputs/0.3.96-release/SleepyLiquid-0.3.96-code110-Douyin41.3.0-comment-dylt-style.resources-removed.txt`.
- ADB reported no connected devices during final validation. The Release APK was not installed. The target device's comment-panel appearance, behavior on media without a readable TextureView, setting-off restoration, and runtime cost remain unverified. No Git commit or remote upload was performed.

---

# SleepyLiquid 0.3.93 — Douyin 41.3.0 navigation and comment sampling — 2026-11-26

- Fixed three code paths from the 0.3.92 device report. The comment sheet now retains one Gaussian sampling pane while it covers the home feed, including when global translucent-only mode is enabled. Sampling stops again when the sheet closes. Non-home bottom destinations now select their own content root, and the top glass binding hides the same inferred native channel host used by the renderer.
- Added opt-in feed-layout diagnostics for the selected bottom destination, active content root, visible SurfaceView/TextureView/photo candidates, final pane source, dock binding state, and backdrop layers. No view text or image pixels are recorded. Bottom-tab click diagnostics record whether `performClick()` was accepted.
- Validation command `./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --console=plain` passed. The release script completed with exit code 0.
- Release artifact `outputs/SleepyLiquid-0.3.93-code107-Douyin41.3.0-home-dock-comment-fix.apk`: 2,720,823 bytes; SHA-256 `e4f796fc78c96d07e0a1f2a6b2ec54431c1de242982ef7caf1911a3c9761d300`.
- APK checks passed for package `io.github.cold577.sleepyliquid`, version `0.3.93` / code `107`, zipalign, APK Signature Scheme v2, signer SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`, API 102 Xposed metadata, scope limited to `com.ss.android.ugc.aweme`, arm64-only native library, and R8 resource shrinking. The generated resource-removal report contains 335 entries at `outputs/SleepyLiquid-0.3.93-code107-Douyin41.3.0-home-dock-comment-fix.resources-removed.txt`.
- ADB reported no connected devices. The comment appearance, Mall/Messages/Me destination rendering, top-bar layout, and click behavior remain pending on-device acceptance. The Recommendation page's exact media producer is not established. Use the opt-in feed-layout diagnostic on that page before changing candidate filters. No package installation or remote upload was performed.

---

# SleepyLiquid 0.3.92 — Douyin 41.3.0 home fixes — 2026-11-26

- Scope is limited to the Douyin home feed: video backdrop sampling, bottom Dock behavior, system status-bar integration, and hiding the live-avatar indicator with its author avatar. Search's second-level screen is outside this change.
- The explicit diagnostics export now retains the data needed for these checks: current module and Douyin identity, LSPosed scope/injection errors, bounded app crash context, Dock binding and placement, pane-selected media source and frame publication, background-layer class/visibility/geometry/alpha, system-bar flags/insets, and targeted sidebar visibility. Generic progress-bar candidates, unrelated installed packages, broad log tails, and unfiltered hierarchy nodes are omitted. No screenshots, video frames, view text, or content IDs are exported.
- Validation command `./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --no-configuration-cache --console=plain` passed. Release assembly completed successfully.
- Release artifact `outputs/SleepyLiquid-0.3.92-code106-Douyin41.3.0-home-fixes.apk`: 2,720,823 bytes; SHA-256 `67237618f9a524b5d457319eb444c3dd657aa7180425d890c09a1aea42b62a4a`.
- APK checks passed: package `io.github.cold577.sleepyliquid`, version `0.3.92` / code `106`, zipalign, APK Signature Scheme v2 with the existing certificate `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`, API 102 Xposed metadata, only `com.ss.android.ugc.aweme` scope, arm64-only native library, and R8 removal report with 335 unreachable resources.
- Device verification is pending because ADB currently has no connected device. Install this build, reopen Douyin, enable the targeted layout diagnostic if needed, reproduce one photo and one video feed item, then export a fresh diagnostic ZIP. Video blur, bottom Dock placement, status-bar behavior, live-avatar hiding, and power use are not yet claimed as device-verified.

---

# SleepyLiquid 0.3.90 — Douyin 41.3.0 mapping correction — 2026-11-26

- The supplied diagnostics confirm module 0.3.90/code 104 is loaded in Douyin 41.3.0/code 410301 under LSPosed API 102 and the host resource profile resolves 60/60 entries. The retained runtime report has both navigation panes unmounted. Screenshots show the native right-side controls.
- Compared the 41.3.0 APK resource table and captured bottom navigation hierarchy. Corrected the bottom-controls ID from `cs8` to `cta` (`0x7f0a16c7`), and corrected top icon/left host/right host to `0x7f0abc1e`, `0x7f0abc55`, and `0x7f0abc85`.
- The opt-in feed-layout diagnostic now records candidate sidebar control classes, resource names, bounds, parent IDs, scene membership, selected glyph counts, and top/bottom mount targets. It records no view text or image content.
- Validation command `./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --no-configuration-cache --console=plain` passed. The host-test task was up to date. Release build command `./scripts/build-release.ps1 -OutputPath ./outputs/SleepyLiquid-0.3.90-code104-Douyin41.3.0-mapping-fix.apk` passed with package identity `io.github.cold577.sleepyliquid` / `0.3.90` / code `104`. APK size is 2,704,439 bytes. SHA-256: `0b8e4ea3c9069f78e4eb3154657e8271e67e20b0473a880c3d6b290f9272feca`.
- APK acceptance passed: zipalign, APK Signature Scheme v2, signer SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`, libxposed API 102 metadata, scope limited to `com.ss.android.ugc.aweme`, arm64-only native library, and Release package identity. R8 reported 335 unreachable resources in `outputs/SleepyLiquid-0.3.90-code104-Douyin41.3.0-mapping-fix.resources-removed.txt`.
- The previous APK remains present with its original SHA-256 `3432df0cf40920e7dea2ecc5d5f17d338d5be50ea3845bb70a769ed1d9627525`. No device was connected during this build. The corrected top/bottom panes and feed-sidebar rendering still need on-device verification. The supplied diagnostic did not include the right-side control hierarchy, so their runtime matching remains unconfirmed.

---

# SleepyLiquid 0.3.90 — Douyin 41.3.0 — 2026-11-25

- Source target remains 0.3.90 / code 104. Added a strict 41.3.0 / 410301 resource profile from the supplied APK and inspected device hierarchy. APK SHA-256: `f3f48b0e6ca811bd9ff7775054860f9e09cb47710020aab177efe1828db5cfad`.
- Implemented controls for avatar/music glass outlines, per-item glass and hide switches, native follow-button alpha, comment-panel background alpha, favorite-state glyph restoration, and touch-only double-tap confirmation for like, comment, collect, and share. The module settings use a neutral palette and Gaussian glass configuration.
- Validation command: `./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --no-configuration-cache --console=plain` completed successfully. An initial offline attempt stopped because JUnit 4.13.2 was not cached; the successful retry resolved dependencies online. No test files were added.
- Release build command: `./scripts/build-release.ps1 -OutputPath ./outputs/SleepyLiquid-0.3.90-code104-Douyin41.3.0.apk` completed successfully using the local protected signing material. APK size is 2,704,439 bytes. SHA-256: `3432df0cf40920e7dea2ecc5d5f17d338d5be50ea3845bb70a769ed1d9627525`.
- APK acceptance passed: identity `io.github.cold577.sleepyliquid` / `0.3.90` / code `104`, zipalign, APK Signature Scheme v2, signer SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`, LSPosed API 102 metadata, scope limited to `com.ss.android.ugc.aweme`, arm64-only native library, no ProfileInstaller receiver, and only the package-scoped AndroidX receiver permission. R8 reported 335 unreachable resources in `outputs/SleepyLiquid-0.3.90-code104-Douyin41.3.0.resources-removed.txt`.
- The supplied Douyin APK hash is `f3f48b0e6ca811bd9ff7775054860f9e09cb47710020aab177efe1828db5cfad`. The earlier connected-device capture matched this package; the phone was disconnected during final validation. Attachment, click behavior, selected-star rendering, readability, and power use remain pending. The module was not installed or enabled.

---

# SleepyLiquid 0.3.85 — 2026-11-20

- Signed release 0.3.85 / code 99 assembled, passed APK signature and Xposed metadata checks, and was installed as an in-place update. The installed APK SHA-256 matched `9a4336244f78bf2f0aaa37451090ada65c484c32f8d359c87fe2d47d520b6899`.
- Tests did not measure the new rendering modes on a device. Visual behavior during vertical feed swipes and horizontal Dock drags, frame pacing, and power use still require device observation.

---

# SleepyLiquid 0.3.73 — 2026-11-19

- Added one-tap diagnostic ZIP sharing from Home → Diagnostics, with basic reporting available without Root. See the [diagnostic export and device findings](douyin-module/docs/2026-11-19-0373-diagnostic-export.md).
- Release 0.3.73 / code 87 assembled and matched the existing signing certificate. 16 KiB ZIP alignment verified. APK SHA-256: `330e7f8667216c88a65410c3b592508ca6510a2e11edf6b2df24e46a05644f7d`. The new export flow was not exercised on a phone in this turn.

---

# SleepyLiquid 0.3.72 — 2026-11-19

- Added structural resource and player bindings for the supplied Douyin 41.2.0 / 410201 APK. All 54 role matches have direct ID declarations in paired compiled XML. Resource profiles for 41.0.0 and 41.1.0 remain available.
- Release assembly succeeded. Delivery APK: 0.3.72 / code 86, 26,363,450 bytes, SHA-256 `4de65665cc3372ebf4b60599ca5414dd8def491d12568580aac64f1b5e2c6f6f`. APK Signature Scheme v2, official signer continuity, and 16 KiB ZIP alignment verified.
- No device installation or runtime checks in this turn. DYLT's two listed standard-package builds are mapped; the two Lite builds still require matching APKs. [Compatibility evidence](douyin-module/docs/2026-11-19-0372-douyin-4120.md).

---

# SleepyLiquid 0.3.71 — 2026-11-19

- Added two independent, default-off switches under Settings → Content and entries → Home videos: hide the author's daily-story marker/ring, and hide the bottom-right Listen to Douyin entry.
- Decompiled the supplied 41.1.0 avatar-ring and listen-entry presenters and compared compiled XML with 41.0.0. Five verified semantic roles extend the existing map to 54; unknown resource tables still resolve to zero. The controller uses the existing feed scan and refreshes only tracked targets before draw. No shader, player or sampling changes.
- Release assembly succeeded in 29s; version `0.3.71` / code85. APK v2 signature matches official 0.3.70; 16 KiB ZIP alignment passed. Package is `io.github.cold577.sleepyliquid`, non-debuggable.
- Delivery APK: 26,363,450 bytes; SHA-256 `d6ac5c03828f101fc8db0a841c099f457b83706863364adc1b1e9d1cdab96ed4`. Delivery and build hashes match. ADB covering installation returned `Success`; no settings were cleared.
- No tests or phone UI actions were performed. User acceptance of visibility, rebind and restoration remains pending. The existing Lint Vital exclusion is retained. [Implementation and evidence](douyin-module/docs/2026-11-19-0371-feed-entry-switches.md).

---

# SleepyLiquid 0.3.70 build — 2026-11-18

- Read-only device logs confirm 0.3.69 injected and selected the 41.1.0 feed Surface binding, but both navigation panes were missing and no samples completed. Device view IDs show that the same-name resource migration selected unrelated controls. No phone UI actions were performed.
- Replaced lookup with 49 role mappings from compiled-layout correspondences, with three resource-table identity anchors. Recommendation/collection hiding, the seek bar and chat markers now use the same versioned map. Unrecognized tables do not reuse old IDs.
- Final release assembly succeeded in 15s. Version `0.3.70` / code84, package `io.github.cold577.sleepyliquid`. APK v2 signature and 16 KiB alignment passed; certificate matches official 0.3.68/69 (`44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`).
- Delivery APK: 26,363,450 bytes; SHA-256 `e3f1706480e59b823a3cdf2683296f411d8a5aae8bfe6e687980002580a3b13b`. Copied artifact hash matches the build. ADB covering installation returned `Success`; settings were not cleared. Xposed scope/entry metadata and the shader hash match the source.
- After the user reopened the host, read-only diagnostics report the 41.1.0 table with `resolved=49/49`, both panes visible, all three top parts present, and 3,602 completed producer samples in the retained snapshot. Top and bottom content revisions are nonzero, with zero visible resets. Logs show continuous successful reads. This confirms restored attachment and input publication on this phone; it does not establish visual acceptance, frame-rate guarantees, or every scene.
- No tests were added or run. The existing Lint Vital exclusion remains; no lint success is claimed. Other 41.x channel packages and remaining lag/black-band reports are not established fixed. [Details](douyin-module/docs/2026-11-18-0370-resource-roles.md).

---

# SleepyLiquid 0.3.69 build — 2026-11-18

> Device feedback disproved the same-name resource migration below. This build did not mount either pane on the user's 41.1.0 phone; use the 0.3.70 role correspondence above.

- Inspected the supplied Douyin 41.1.0 / 410101 APK (SHA-256 `ac3291eae4f8f4f218bc657afd93576e2fb31b6334e37b1c63f29ccc3cfb853c`). Both APKs retain the 42 resource entry names used by the adapter; 39 numeric IDs differ. All host-ID references now resolve names with cached integer fields. Updated feed and live Surface binding candidates use inspected classes with type/signature checks.
- Release assembly passed; version `0.3.69` / code83, application ID `io.github.cold577.sleepyliquid`, non-debuggable. V2 signature matches the dedicated official 0.3.68 certificate (`44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`). ZIP alignment, Xposed metadata and shader checks passed. Delivery copy hash matches the build.
- APK SHA-256 `02456dfcaa716ceede383447576a1df32764aa64d6ff25ed365f710ac5a98c9c`; 26,347,070 bytes. No tests or device UI operations were run. The existing Lint Vital exclusion remains.
- 41.1.0 runtime acceptance is pending. The other-device 41.0.0 / 410001 APK and injection logs remain unavailable; this build does not establish a fix for that report or support for all 41.x builds. Existing group-purchase black bands and intermittent Dock lag remain unconfirmed. [Details](douyin-module/docs/2026-11-18-0369-douyin-4110.md).

---

# SleepyLiquid 0.3.68 build — 2026-11-18

- The user's 0.3.67 screenshot shows the Dock still obscures the chat input. A read-only hierarchy inspection of the current chat shows `EditText / msg_et` inside `mxl` and `mwq`; the implementation now recognizes that visible input and also observes `RipsChatRoomFragment` start/stop. Input contents were not read into the report.
- Release assembly and v2 signature verification passed. Version `0.3.68-adapter` / code81 was installed on the connected phone. APK SHA-256 `0963e23c3e86feaa814d877fcc0e97bacb78f420f4933ed24aa659edde3e214b`; size 26,347,074 bytes. Lint Vital retains the earlier exclusion.
- The user will restart Douyin and validate visibility and return behavior. No automated tests or interactive device tests were run. [Details](douyin-module/docs/2026-11-18-0368-chat-dock.md).

---

# SleepyLiquid 0.3.67 build — 2026-11-18

- Release assembly succeeded; version `0.3.67-adapter` / code80, application ID `io.github.cold577.sleepyliquid`. No tests or phone UI operations were run.
- Chat input-panel recognition hides retained homepage glass and its Dock touch carrier, and pauses sampling while covered. Device acceptance is pending.
- Douyin windows, module settings and settings dialogs request 60–120 Hz using supported modes at the current resolution, with a public-API fallback when min/max fields are inaccessible. Sampling follows actual display cadence. Actual rendering FPS is not guaranteed or measured.
- Non-debuggable APK; v2 signature verified with the existing certificate. SHA-256 `c71e3dbc9838b50e93e2ae7551a95c3f051169f4ac6340495210283fe7bdc38a`, size 26,330,690 bytes. Copied APK matches build; shader and Xposed metadata checks passed.
- ADB has no connected device; not installed. Existing Lint Vital exclusion and unresolved group-purchase black bands remain. [Full build record](douyin-module/docs/2026-11-18-0367-chat-and-refresh-range.md).

---

# SleepyLiquid 0.3.66 build — 2026-11-17

- `:douyin-module:assembleRelease --offline --no-configuration-cache --console=plain -x :douyin-module:lintVitalRelease` succeeded with JDK 17 and Android SDK 37. No automated tests or phone UI/performance tests were run, following the user's request to test personally.
- Version `0.3.66-adapter` / code79; application ID `io.github.cold577.sleepyliquid`. APK v2 signature verified with the existing local certificate. Release debugging is disabled.
- APK SHA-256 `5dbc1c1ba85676c9f48d8d65f2a622f3621adb4573ded02b0e626662fc29a48d`, size 26,330,690 bytes. Packaged shader matches the runtime source and Xposed metadata is present.
- The latest composition scheduling, conservative opaque-layer selection and cancellable settling scans require user device validation. No measured speedup or stable 90 FPS claim is made.
- Homepage group-purchase top/bottom black bands remain unresolved. Lint Vital is excluded because PrivateApiDetector crashes parsing the valid host DEX class `X.1E0b`; no lint success is claimed.
- Full change and verification scope: [0.3.66 build record](douyin-module/docs/2026-11-17-0366-latest-frame-publication.md). Historical sections below describe earlier builds.

---

# SleepyDYYT 0.3.38 feed control placement — 2026-11-16

- Integrated the supplied 0.3.37 source bundle. Saved 41.0.0 layout evidence shows the feed pager is hosted beside `bottom_space`; relying on the obfuscated `ABOVE` rule ID could skip the viewport and foreground adjustment.
- The pager now anchors to its observed feed parent; caption/search/action foreground adjustment runs independently of the pager rule mutation. The progress bar has one absolute `ProSeekBarView / weu` placement path after the viewport pass, so a second incremental pass cannot overwrite it.
- `:douyin-module:assembleDebug --offline --no-configuration-cache --console=plain` succeeded on Windows with JDK 17 and Android SDK 37.0.0.
- Version 0.3.38-adapter / code51. APK size 33,827,569 bytes; SHA-256 `a2a3800e042f9d829cee26cfd90f38405251909e75d76d329c4c240dbcc2b203`.
- V2 certificate SHA-256 matches the existing 0.3.29 debug APK: `9f498710716b1b47be509a80b24404f4c5ea08a3dd327a4607e4b6afac000f0c`.
- No test suite run. ADB currently detects no phone; on-device progress placement, caption clearance and seek-touch acceptance remain pending.

---

# SleepyDYYT 0.3.37 stable progress placement — 2026-11-16

- User reports the progress bar still jumps vertically. Changed seek placement from incremental correction based on clipped visible bounds to a stable absolute translation computed from the unshifted screen geometry each scan.
- Exact target: `ProSeekBarView` resource `weu`, translated only as much as needed to keep its bottom 8dp above the Dock top. Original translation is retained for teardown; when Dock geometry changes, the stable target is recomputed without accumulating offsets.
- Based on code46 report: seek bounds [0,2593][1280,2663], Dock [0,2572][1280,2744].
- `:douyin-module:assembleDebug` succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0; metadata confirms code50 / 0.3.37-adapter.
- APK SHA-256: `2f74198a135535dc02ef4847bc9488c014b05b2b0a04aa13cb2fb7b152088e66`.
- Device visual/touch verification pending.

---

# SleepyDYYT 0.3.33 overlay diagnostic build — 2026-11-16

- Direct read-only screen inspection confirms Douyin's accessibility progress bar center at y=2628 in a root [0,0][1280,2800], while the bottom Dock occupies [0,2572][1280,2744]; the bar is within the Dock region. Focus-mode controls also appear at y=2714.
- The progress widget was not included in the prior report because it may be hosted outside VideoViewHolderRootView. This build expands bottom-quarter geometry capture to the whole decor view hierarchy, including narrow classes with `progress`/`seek` in the type name.
- `:douyin-module:assembleDebug` succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0; metadata confirms code46 / 0.3.33-adapter. APK SHA-256: `9ad37b5349f2d4b87d8adac7e76627aa733bfcb91f775e0968ecfc37dd511c78`.
- No content text, frames, captions or IDs are collected. Device install pending.

---

# SleepyDYYT 0.3.32 diagnostic build — 2026-11-16

- User runtime report for code44 had exactly 32 candidates, matching the collector cap, and ended at y=2572 while root bottom was y=2800. This confirms the lowest screen region was omitted from the report.
- `:douyin-module:assembleDebug` succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0. Output metadata confirms versionCode 45 / versionName 0.3.32-adapter. No tests run.
- Device install and expanded report capture pending.
- Collector now focuses on the bottom quarter, allows up to 64 candidates, and includes the Dock bounds and per-candidate overlap flag. It records only view class/resource IDs/geometry/translation, not content text or pixels.
- No visual fix is claimed until the actual seek/progress control is identified from the expanded report.

---

# SleepyDYYT 0.3.31 diagnostic build — 2026-11-16

- User screenshots confirm module connection at 0.3.30/code43 and Douyin 41.0.0; the reported seek-bar offset was not effective.
- `:douyin-module:assembleDebug` succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0. No test suites added or run.
- VersionCode 44 / versionName 0.3.31-adapter. Device install and layout report capture are pending.
- This build adds an in-app report of lower-feed thin/wide view class names, resource IDs, screen bounds and translation only. It does not collect video frames, visible text, captions or content IDs. The report appears on SleepyDYYT Home after a video feed scan and can be copied for diagnosis.
- No new visual offset is claimed; the previous guessed seek-track offset did not take effect and is retained only pending actual control identification.
- Debug APK uses the same local debug signing key used by this phone build environment. Device install and report capture are not yet verified.

---

# SleepyDYYT 0.3.30 current validation — 2026-11-16

- `:douyin-module:assembleDebug` succeeded on ARM64 Ubuntu with JDK 17 and Android SDK 37.0 / Build Tools 37.0.0. No test suites added or run.
- VersionCode 43 / versionName 0.3.30-adapter. APK SHA-256: `eb467d7550060520b5197907a5de1bcadf7aea438bf0931d95dd059f6d53d986`.
- The seek-control name-based offset did not take effect on the user's device; this approach was unverified and is superseded by runtime layout diagnosis.
- Prior 0.3.29 drawer and Dock changes are retained. No stable60FPS claim.
- Historical sections below refer to earlier versions.

---

# SleepyDYYT0.3.28 current validation — 2026-11-16

- `:douyin-module:assembleDebug` succeeded. No test suites added or run.
- Code41 installed preserving preferences; preferences SHA-256 unchanged. Phone Download APK SHA-256 matches the build. Host explicitly launched; these facts do not establish UI acceptance.
- Menu/search restore the pre0.3.26 optical size,8dp inward position,0.72 glyph scale and Sleepy Regular material. The drawer has a circular40dp body inside a48dp touch target; existing channel choices remain in an adjacent independent Dock. Both form the middle group. Its width includes48dp drawer target,8dp spacing and42dp per configured channel.
- Bottom shortcut and detached profile share one Sleepy Pill surface with a subtle separator. Each target remains independent: shortcut is a button; profile retains tab selection semantics and its native callback. Additional enabled publish/profile artwork uses the same accessory group; saved visibility and labels remain inputs. No cross-action sliding selection is introduced.
- Pending: actual circle/choice boundaries and target spacing, scaled/count variants, drawer anchor and full grid, shortcut/profile taps and artwork, font scale, comments, speed-press, live and photo performance acceptance. No stable60FPS claim.
- Historical sections below refer to earlier versions.

---

# SleepyDYYT0.3.27 current validation — 2026-11-16

- Current module:0.3.27-adapter/code40. `:douyin-module:assembleDebug` succeeded. No test suites added or run.
- Installed preserving preferences; package manager confirms code40. Preferences hash unchanged and phone Download APK SHA-256 matches the build. Host explicitly launched; installation does not establish interaction acceptance.
- Top menu, channel Dock and search form a centered group. Side glass is32dp; channel body34dp; drawer icon16dp. Native side-button touch hosts follow the new centers and retain their original transforms for teardown. Saved count, width, scale, hidden items and ordering remain inputs.
- Drawer is144dp wide, with two columns,48dp touch rows and8dp padding; height calculation uses the same constants as Compose. Its left edge follows the top menu and its top follows the channel body. Outside and Back handling retain the existing callbacks.
- A lighter neutral Sleepy Pill supplies the actual top/drawer blur and refraction. Inner chips use a thin outline and quiet selection/press fill, without separate optical layers. Bottom and settings Dock defaults are unchanged.
- Pending: full channel grid on moving light/dark backgrounds, side/row clicks, outside/Back dismissal, increased font size and hidden/count/scale variants. Prior comment, speed-press, live and photo performance acceptance remains pending. No stable60FPS claim.
- Historical sections below describe earlier versions only.

---

# SleepyDYYT0.3.25 current validation — 2026-11-16

- Current module:0.3.25-adapter/code38. `:douyin-module:assembleDebug` succeeded. No test suite was added or run.
- Installed preserving data; package manager confirms code38. Preferences file hash is unchanged across installation. Phone Download APK SHA-256 matches the built artifact. The module activity was launched; these facts do not prove UI behavior.
- Settings color mode, channel mode, bottom icon style and shortcut action use the same Sleepy production Dock as navigation: one shared platter, moving lens and original saved option keys. Four choices remain one row, with no prefixed checkmark competing for label width.
- Inline Docks defer consumption until horizontal drag ownership; a dominant vertical gesture cancels the Dock preview and yields to page scrolling. Main navigation keeps its previous gesture policy. Keyboard and semantic activation still use the same selection callback.
- Pending: actual click/drag/vertical-scroll behavior, text and optical boundaries across font scales/themes, and all0.3.24 device-acceptance items below. No stable60FPS claim.
- The following section is historical0.3.24 evidence, not current0.3.25 runtime acceptance.

---

# SleepyDYYT current validation — 2026-11-16

- Current module: 0.3.24-adapter / code37. `:douyin-module:assembleDebug` succeeded.
- No test suite was added or run. The Impeccable mechanical detector returned an empty finding list for the changed settings screens/buttons; that is not a runtime UI check.
- Installed with `adb install -r`; package manager confirmed code37. The preferences file hash was unchanged across installation. Download copy SHA-256 matches the built APK.
- Relaunched host reported this version with grouped Dock, native destinations 首页/商城/消息/我, and 首页 selected. Source updates were recorded before focus loss paused sampling. These observations prove module loading and source publication, not that the detached profile click works.
- Source correction: the inactive group's selected index stays−1; optical motion alone clamps to a valid position. A detached single item can now reach the callback instead of being suppressed as already selected. Original indices are preserved after filtering and renaming.
- Settings root backdrop provider remains present. Subpages have their own Back/title, hide the app navigation Dock, reserve keyboard/system insets, and show selected controls explicitly. Drawer uses two columns and body bounds rather than optical overflow.
- New preferences: custom round-button image, profile replacement, native current-item quick action, control drop, and bounded height/offset sliders. Defaults preserve existing navigation choices; the new behavioral switches start off.
- Chat/input and comment gating, closing-animation layout freeze, native badge clearing guard and new settings interactions require device acceptance.
- All15 Lucide SVG/vector file hashes match provenance. APK retains the original Lucide license. User images, captures, logs and credentials are excluded from source publication.
- Pending: detached profile click; subpage controls and Back; artwork import/reset; profile replacement; all quick actions; drawer touch/dismissal; chat and comment geometry; long-press speed; multi-photo and live transitions; sustained frame times.
- 60Hz is a scheduling target. No stable60FPS or iOS optical equivalence is claimed. No hosted workflow, tag or Release is created.
- Earlier0.3.22 subpage crash was confirmed as a missing control backdrop. The0.3.23 provider correction is retained; the new user screenshot showed a subpage, but no comprehensive interaction pass was performed.

---

# Initial experimental source validation

Validated on 2026-11-14 before initial public publication:

- JDK 17 target, Android SDK 37, installed Gradle 9.8.2, no project-local SDK paths committed.
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug`: passed.
- Runtime host tests: 38 tests across five classes, zero failures/errors. These cover numerical motion endpoints, parent motion, foreground selection and hysteresis; they do not prove complete visual parity.
- Sample APK installed and launched on a physical PKX110 / Android API 36. Host and installed APK SHA-256 matched. Four synthetic backgrounds (grid, saturated stripes, contrasting blocks, layered hills) were inspected in light and dark themes, with direct and held motion input. The pane visibly responds to the recorded background. A dark-theme title contrast issue found during inspection was fixed and the sample rebuilt.
- Imported runtime manifest: all 34 source/resource hashes match the recorded Sleepy commit. Official backdrop baseline: 30 of 34 files unmodified; four locally documented adaptations.
- Source scan excludes credentials, developer-local paths, build outputs, APKs and device captures.

The initial build exposed and corrected a graphics-layer CompositingStrategy import in the independent backend. The app still uses its separate existing backend. No iOS native equivalence, every-frame timing match, full production-control extraction, API 26 device acceptance, package release or Maven distribution is claimed.

No hosted workflow is configured for this initial source publication. Contributors can run the focused commands in README and CONTRIBUTING; a successful source build is separate from device optics acceptance.
# SleepyLiquid 0.3.94 — Comment panel translucent-only — 2026-11-27

- Changed the comment panel to a fixed translucent tint with no backdrop capture or blur. The panel starts in lightweight mode, and the video sampler pauses while comments cover the feed, then resumes when the panel closes. The settings description now reflects that behavior.
- Static JADX inspection of the supplied `DYLT.apk` (package `io.github.xzdw.dylt`, version `1.8.5.3`) found its comment adapter installs a custom `GlassDrawable` as the panel background and applies `RenderEffect` blur to native and Compose input-bar targets. The local change uses the existing lightweight material path rather than copying DYLT code. Static inspection does not establish the APK's runtime behavior.
- Validation command `./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --no-configuration-cache --console=plain` passed. Release build and acceptance script `./scripts/build-release.ps1 -OutputPath ./outputs/SleepyLiquid-0.3.94-code108-Douyin41.3-comment-translucent.apk` passed after adding the configured JDK `bin` directory to `PATH`.
- Release artifact `outputs/SleepyLiquid-0.3.94-code108-Douyin41.3-comment-translucent.apk`: 2,720,823 bytes; SHA-256 `a9dfbc50b19a223e6d947073127aae82d0e782c88abe3ccd89cfea3dec938310`.
- APK checks passed for package `io.github.cold577.sleepyliquid`, version `0.3.94` / code `108`, zipalign, APK Signature Scheme v2 and the existing release certificate, LSPosed API 102 metadata, scope limited to `com.ss.android.ugc.aweme`, and arm64-only native library. The R8 resource-removal report contains 335 entries at `outputs/SleepyLiquid-0.3.94-code108-Douyin41.3-comment-translucent.resources-removed.txt`.
- No Android device was connected during final validation. The APK was not installed, and the translucent appearance still needs on-device confirmation.

# SleepyLiquid 0.3.93 — Douyin 41.3.0 navigation and comment sampling — 2026-11-26

## SleepyLiquid 0.3.100 / code 114 — Douyin 41.3 navigation and settings

- Checked the 41.3 APK layout for the destination host and native bottom line. The previous diagnostic's latest snapshot was the Recommended feed with a 146 px viewport gap. The other destinations are represented by screenshots.
- The adapter now selects the active destination and its visible list for backdrop sampling. Insets are moved only on matched page geometry. The existing Dock dimensions and the native home BottomSpace height are retained.
- Updated home top-channel binding and scoped glass to recognized profile-header actions. Restored the original purple settings backdrop and kept optical rendering enabled on the settings navigation Dock while switching pages.
- The existing Gradle validation command passed with 38 runtime host tests in the available reports, zero failures or errors. Release packaging passed R8, resource shrinking, zipalign, APK v2 certificate and package identity checks. APK inspection confirmed modern libxposed API 102, the single Douyin scope, and arm64-v8a only. R8 reported 335 unreachable resources.
- APK: outputs/0.3.100-release/SleepyLiquid-0.3.100.apk (2,737,207 bytes), SHA-256 16a8293e42028c5bc50ab2861d38c59a8e7eb9c41b41d018ad0fdd21442e56da.
- ADB detected no device. On-device rendering, residual edges, top action coverage, and power remain unverified. The diagnostic export includes bounded recent destination states.

## SleepyLiquid 0.3.101 / code 115 — Translucent comment readability

- The translucent comment panel applies white text to its native text views and an off-white hint to the input. The sampled backdrop uses a fixed dark tint. Closing the comments or disabling translucency restores the stored colors of views still styled by the module.
- While the panel is visible, the status bar uses the dark-mode icon appearance. Dismissal restores the previous appearance flag. The status bar layout uses the existing inset policy.
- Gradle validation and Release packaging succeeded. The existing runtime host reports show 38 tests with zero failures or errors. Release validation passed R8, resource shrinking, zipalign, v2 signature, and package identity checks. The APK contains libxposed API 102 metadata, the single Douyin scope, and only arm64-v8a native code. The resource removal report lists 335 entries.
- APK `outputs/0.3.101-release/SleepyLiquid-0.3.101.apk` is 2,753,591 bytes. SHA-256 `a2a8c2a81470dcfbc4d8296170ee44f4bd0e8dd57cfff39744d8f2e1a7ab030b`.
- ADB listed no device. Comment contrast, scrolling, and restoration after dismissal still require device verification.

## SleepyLiquid 0.3.102 / code 116 — Douyin 41.3.0

- The 12:31 diagnostic from 0.3.101 showed frames for the two home top buttons and an ambiguous-selection fallback for the channel Dock. The binding now deduplicates native channel views by label, checks the host's styled selection when the exact selection is unavailable, and retains the channel Dock without a selected lens when it cannot identify one selected label.
- The message and group-buy screenshots show their lists ending within the Dock area. The supplied diagnostic captured only the home destination. The adapter now locates the visible group-buy branch and maps the alternate 41.3 bottom destination host. It transfers matching nested bottom margins or padding into the active list and records the remaining visible gap per destination.
- The comment panel uses a softly blurred media snapshot and a translucent gray gradient with white text. It can read a SurfaceView or TextureView, keeps a translucent fallback if no frame is available, and drops the prior repeated capture loop. A successful snapshot stays fixed while the panel is open. The status-bar behavior carries over from 0.3.101.
- Gradle validation and Release packaging passed. The existing host reports show 38 tests, zero failures or errors. APK checks passed for V2 signing, zipalign, LSPosed API 102, Douyin-only scope, and arm64-v8a. The resource removal report contains 335 entries.
- APK `outputs/0.3.102-release/SleepyLiquid-0.3.102.apk` is 2,753,591 bytes. SHA-256 `aea66a0e0662d8f606b864824c461aebd09f309e58aaccb6ff3636ffc55615af`.
- ADB listed no device. The rendered panel, channel selection and page edges still require on-device validation.

## SleepyLiquid 0.3.103 / code 117 — Douyin 41.3.0

- Retains the attached home title and navigation binding across incomplete layout scans. The existing pre-draw callback suppresses host alpha changes on the compact row while the replacement Dock owns it.
- Recognizes Friends as a Dock destination or home channel. The selected page can transfer a Dock-sized margin, padding, fixed frame height, or explicit bottom clip into scrollable padding. The runtime report records the chosen path and remaining visible gap.
- The comment sheet uses a bounded, static media snapshot over its entire rounded background with a 10% white layer and a 1 px light inner edge. It styles the verified 41.3.0 composer only within the active comment sheet.
- Runtime and Debug validation passed. The existing runtime host reports contain 38 tests with zero failures and errors. Release passed R8, resource shrinking, APK v2 verification, 16 KB native alignment, API 102 metadata, Douyin-only scope and arm64-v8a checks. R8 listed 335 unreachable resources.
- APK: outputs/0.3.103-release/SleepyLiquid-0.3.103.apk (2,753,591 bytes). SHA-256: fdd105ee9d13e6221b0fe3326b7da49ae63e8237ef2e20f53223587af3327a69.
- The attached report is from 0.3.102 on RMX6688. ADB did not list a device during 0.3.103 packaging. On-device validation of comment contrast, top Dock stability, bottom coverage and power is pending.

## SleepyLiquid 0.3.104 / code 118 — Douyin 41.3.0

- The comment sheet reads the intersecting rectangle from the current player Surface with PixelCopy at half resolution or lower. It uses a texture-backed Android RenderEffect with a 10 dp target radius and a low-amplitude displacement. It caps active reads at about 12 Hz, slows to about 6 Hz during vertical comment gestures when the saver is enabled, and stops publishing unchanged frames. Inactive frame content gets occasional bounded probes while playback callbacks continue. Closing the sheet stops scheduling and releases its renderer and output Surface. An unavailable Surface leaves the tinted panel available.
- The horizontal Dock option holds the lower Dock background cache during a horizontal drag. It leaves the independent comment Surface scheduler in its current state. The native top tab row stays in place, and the separate four-dot action opens the channel drawer.
- The music hide option targets the verified feed music root and uses GONE. Sidebar actions remain native. Like appearance observes the native ImageView. For 41.3.0, collectible state follows the feed presenter’s two native selection UI-binding methods. Native animations remain visible during playback.
- Gradle runtime and Debug build checks passed. The existing runtime host reports contain 38 tests with zero failures and errors. The Release script passed R8 and resource shrinking, package identity, the existing certificate with APK Signature Scheme v2, LSPosed API 102 metadata, Douyin-only scope, and arm64-v8a packaging. The APK passed an additional 16 KB zipalign check. R8 listed 335 unreachable resources.
- APK: outputs/0.3.104-release/SleepyLiquid-0.3.104.apk (2,769,975 bytes). SHA-256: b06098e99ce289373be9018e1708687b24b87ebf4c500ef7b101be6f7c893818.
- ADB listed no device. Live comment synchronization, gesture isolation, album container visibility, native selection transitions, top-tab stability, residual destination bottom fills, and GPU/power behavior remain to be checked on a 41.3.0 device. The supplied earlier diagnostic recorded the Home destination.

## SleepyLiquid 0.3.105 / code 119 — Douyin 41.3.0 — 2026-11-27

- Restored the home top glass menu/search buttons and the compact channel capsule plus four-dot drawer. Native navigation continues through the original click handlers. Incomplete channel discovery leaves native tabs visible.
- Refined the four feed-side glass silhouettes and retained native action state and animations. Verified the 41.3 listen entry layout IDs 0x7f0a6a90 and 0x7f0a6a9a. Both listen and music-panel hide options default to on and hide their own roots with GONE.
- Removes the verified opaque dark bottom_space fill only near the active Group Buy/Friends Dock, restoring it when the page changes. The Settings navigation backing renders a bounded dark alert material, and the bottom-Dock settings use the existing Sleepy liquid controls.
- Gradle runtime assembly, runtime Android host tests, sample Debug and module Debug succeeded with --offline --no-configuration-cache --console=plain. Cached host-test reports contain 38 tests with zero failures, errors or skips.
- Release built via scripts/build-release.ps1 with R8, native strip and resource shrinking. Verified the existing V2 signer, the 16 KB zip alignment, package io.github.cold577.sleepyliquid, version 0.3.105 / code 119, API 102 LSPosed metadata, the R8-mapped DEX entry, Douyin-only scope and a single arm64-v8a library. R8 listed 335 unreachable resources.
- APK outputs/0.3.105-release/SleepyLiquid-0.3.105.apk, 2,769,975 bytes. SHA-256 de2f8e3c89e6a9954549039320eede8742c229a365e89ab8ab3b21267e529a89. The resource list is alongside the APK.
- ADB listed no connected device. The target-device layout, control interactions and rendered appearance, frame times, and power remain unverified. Local delivery only.

## 0.3.127 / code 141 — 41.3.0 音乐面板

- 在 RMX6688 的抖音 41.3.0 / 410301 上读取到音乐封面容器 `st1`（0x7f0a7cc8）位于音乐面板 `e+_`（0x7f0a2710）内，父容器为 `5=7`。修正资源映射和封面容器自身作为候选时的父层识别。
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug` 离线通过。Release 构建、资源收缩、zipalign 和 V2 签名脚本检查通过，作用域为抖音。
- APK SHA-256 为 BA2A5AE1E84CE0B61FBD50F49DFA6FDCF88DCC3D70623CEF48884A8950A8D8BF，大小 2,786,359 字节。
- 构建后设备断开，覆盖安装和音乐面板隐藏、开关恢复的真机验证待执行。包包含本工作区中此前尚未提交的改动。

## 0.3.128 / code 142 — 评论采样与消息页

- 评论背景单面板采样完成后，在页面和面板位置仍匹配时立即提交新帧，减少等待下一次采样的延迟。采样上限保持 15 Hz，实际延迟和功耗尚未测量。
- 消息页适配在宿主替换视口布局参数或初次进入兜底路径时重新检查边距。移除私信通知横幅玻璃实现及其设置项。
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug` 离线通过。Release 脚本的 R8、资源收缩、zipalign、V2 签名、包身份和 ABI 检查通过，scope 内容为 `com.ss.android.ugc.aweme`。R8 报告列出 335 项不可达资源。
- APK `outputs/0.3.128-release/SleepyLiquid-0.3.128.apk` 为 2,786,359 字节，SHA-256 `67395B57612FFA62F5E3FD5E4F3D6A4C0CDB90EC8463E9D6D46A3120A67186E6`。
- ADB 未检测到设备，评论背景延迟、输入栏样式、消息页白块及音乐盒隐藏尚未真机验证。包包含此前工作区未提交的改动。

## 0.3.129 / code 143 — 评论磨砂与消息页

- 评论背景默认选择磨砂，保留已保存的用户选择。磨砂采样宽度上限为 320 像素，减少缓冲像素与重复唤醒，最高采样频率保持 15 Hz；采样细节可能降低。设置页说明液态观感仍需优化。
- 消息页布局尚未就绪时避免缓存通用视口路径，后续检查已验证的 41.3 消息页边距。间歇白块的具体触发原因仍需真机确认。
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug` 离线通过。Release 脚本的 R8、资源收缩、zipalign、V2 签名、包身份和 ABI 检查通过，scope 内容为 `com.ss.android.ugc.aweme`。R8 报告列出 335 项不可达资源。
- APK `outputs/0.3.129-release/SleepyLiquid-0.3.129.apk` 为 2,786,359 字节，SHA-256 `9ABCDC10D9C58833F640DDA9AAC01B8DADDD89E2A724A222C1CA9A3A67840BE1`。
- ADB 未检测到设备。实际延迟、温度、画质、消息页白块和音乐盒隐藏仍待真机检查。包包含工作区此前未提交的改动。

## 0.4.3.1 / code 145 — 顶栏角标和消息页

- 消息页 41.3 视口匹配改用宿主底边和视口边距，适配设备上 Dock 顶部与消息视口底部不重合的情况。紧凑顶栏频道不再绘制未读角标，底栏未读提示保留。
- 0.4.3 / code 144 的自动化验证与 Release 签名检查通过并成功安装，首页玻璃可见；消息页修改尚未实机验证。0.4.3.1 Release 构建、R8、zipalign、V2 签名、包身份及 ABI 检查通过，scope 为 `com.ss.android.ugc.aweme`。覆盖安装成功，包管理器报告版本 0.4.3.1 / 145。
- APK `outputs/0.4.3.1-release/SleepyLiquid-0.4.3.1.apk` 为 2,786,359 字节，SHA-256 `37DE61C25F030ED09524A39F77FA1274486EB9045B868AD6D558ECD01CCBE271`。
- 0.4.3.1 顶栏角标、消息页白块与其他变更尚未实机验收，实际性能及温度未测量。安装包包含工作区此前未提交的功能改动。

## 0.4.3.2 / code 146 — 首页入口隐藏

- 按抖音 41.3.0 设备层级修正“听抖音”入口资源 ID，并加入相关搜索与章节/下一章入口的匹配，分别由现有隐藏开关控制。
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug` 离线通过。Release 构建、R8、zipalign、V2 签名、包身份与 ABI 检查通过，scope 为 `com.ss.android.ugc.aweme`。
- APK `outputs/0.4.3.2-release/SleepyLiquid-0.4.3.2.apk` 为 2,786,359 字节，SHA-256 `8EAA62D44C1E1886B0FE9B791F10A417CFE808589687DCE5AF718FF8637B899F`。
- 已覆盖安装于 RMX6688 并重启抖音，用户反馈“ok了”。未逐项记录其他作品的常规合集入口及开关关闭后的恢复结果。

## 0.4.3.3 / code 147 — 隐藏侧栏后的快捷操作

- 底栏快捷操作查找当前视频的原生互动目标时，允许进入由模块隐藏的互动控件及其子树，不改变控件的可见性。
- 两份 Android 17 诊断记录的抖音 41.3.0 版本代码为 410300，资源锚点被识别为 41.2.0，因此现有适配器拒绝加载。此前提供的抖音 41.3.0 APK 副本为 410301，无法据此确认 410300 完整映射。另一份诊断在导出时已切到 41.2.0，缺少适配器运行记录。
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug` 离线通过。Release 构建、R8、zipalign、V2 签名、包身份及 ABI 检查通过，scope 为 `com.ss.android.ugc.aweme`。
- APK `outputs/0.4.3.3-release/SleepyLiquid-0.4.3.3.apk` 为 2,786,359 字节，SHA-256 `24CB3B6FFC12D3FD014BFD524DA3B231834B70D4890D876A7B936F6119657F34`。
- ADB 未检测到设备，隐藏控件后的快捷点击尚未真机验证。410300 适配仍需该版本 APK 或设备数据。

## 0.4.3.4 / code 148 — 41.3 系列兼容

- 允许 41.3 系列在已识别的 41.2 或 41.3 资源配置上尝试加载，旧配置中的角色逐项校验资源名称。410301 专用混淆类 Hook 和资源路径保持版本范围。410300 的完整功能仍需设备验证。
- 三份 NX702J Android 14 诊断显示底栏处于半透明省电状态，旧报告未区分常驻半透明与滑动省电。新诊断记录这两项设置和实际暂停原因。
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug` 离线通过。Release 的 R8、zipalign、V2 签名、包身份、ABI 和抖音作用域检查通过。
- APK `outputs/0.4.3.4-release/SleepyLiquid-0.4.3.4.apk` 为 2,786,359 字节，SHA-256 `C989803470F044194C07F96007E63276C07F5603DC6977068F81D6A9AAEAF549`。
- ADB 未检测到设备。Android 17 的 410300 接入与各控件行为、快捷按钮和第三台手机实际渲染仍需验证。

## SleepyLiquid 0.5.0.36 / code 197 — Apple/Glasmio 右侧控件 — 2026-12-13

- 右侧点赞、评论、收藏、分享的原生图标形状保留为 1:1 前景，玻璃主体改为 Glasmio 圆形控件表面，移除旧轮廓玻璃和双层描边。头像、音乐、关注加号与整体缩放逻辑不变。
- 固定复合构建同步到 Glasmio 0.1.6，依赖坐标从 0.1.4 更新为 0.1.6；底栏适配新的 NavigationTabMotion 停止回调和 gestureModifier(highlight) 接口。Windows 构建的 SFCompose 资产任务通过构建参数指定 Python 3.12。
- 最终验证命令 `./gradlew.bat :douyin-module:testDebugUnitTest :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --console=plain` 退出码 0，构建耗时 5m 23s，277 个任务；模块 25 项测试全部通过，0 失败、0 错误、0 跳过。PR CI 的 Unit tests 与 Assemble debug APK 均通过。
- ADB 当前未接入设备；右侧控件视觉、始终半透明、按压反馈、底栏切换流畅度、玻璃渲染、帧率、功耗和温度仍需真机验收。

## SleepyLiquid 0.5.0.37 / code 198 — 图标轮廓玻璃控件 — 2026-12-13

- 右侧点赞、评论、收藏、分享直接使用原生抖音轮廓作为精确玻璃轮廓；旧的圆角玻璃容器与圆形回退表面移除。原生图标遮罩继续保留 1:1 形状并驱动玻璃主体与边缘高光，数量文字仍由宿主渲染。
- 收藏改为有棱角的五角星轮廓；宿主按视图帧率投票后立即重申固定 120Hz 窗口请求，用于避免新播放 Surface 把信息流拉回 60Hz。
- 固定 Glasmio 0.1.6 材质与 `RegularSmall` 控件规则保持不变；头像、音乐、关注加号与右侧共用缩放逻辑不变。
- 最终验证命令 `./gradlew.bat :douyin-module:testDebugUnitTest :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --console=plain` 退出码 0，构建耗时 16s，277 个任务；PR CI 仍需通过。
- ADB 当前未接入设备；五角星棱角、图标轮廓玻璃观感、始终半透明、按压反馈、120Hz 显示频率、底栏切换流畅度、帧率、功耗和温度仍需真机验收。
- Release 构建必须报告 `0.5.0.37` / code `198`，并通过固定签名证书 SHA-256 校验。

## 0.4.3.5 / code 149 — 41.2 评论结构兜底与首页控件修复

- 评论区 Header、Sheet 和输入容器在资源 ID 不可用时改用 `CommentNestedLayout` 父子结构定位。诊断摘要记录 `resolver` 与实际控件 ID，便于后续判断资源映射或结构兜底是否生效。
- 移除个人主页顶部“添加/新访客、搜索、菜单”额外玻璃绑定，避免主页顶部出现需求范围之外的玻璃部件。
- 右侧互动控件被模块设为 `GONE` 后，底栏快捷动作可在当前作品内寻找对应原生控件及其可点击子项并转发原生点击；查找不缓存作品或控件，跨作品不命中。
- 41.3 系列继续允许已校验的 41.2 或 41.3 资源档案加载。评论和控件兜底只使用当前宿主树，未知资源 ID 不与相邻版本等同。
- `:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug` 离线通过，Kotlin 编译无新增警告。Release 的 R8、资源瘦缩、zipalign、V2 签名、包身份、arm64 ABI、权限和 LSPosed `com.ss.android.ugc.aweme` 作用域检查通过。
- APK `outputs/0.4.3.5-release/SleepyLiquid-0.4.3.5.apk` 为 2,786,359 字节，SHA-256 `20070CE4497DD9EEED0772F2E08B79D20A802F912A39D2FA06C9B641CBFEC435`。
- R8 剔除资源清单为 335 项，报告文件 20,337 字节。APK 仅包含 `lib/arm64-v8a` 原生库，未发现测试、AndroidTest 或 `.git` 条目。
- ADB 未检测到设备。评论区结构兜底、个人主页顶部玻璃移除和隐藏右栏后的快捷按钮尚未实机验证；抖音 41.2.0 / 410201、41.3.0 / 410300 和第三台 Android 17 设备的表现仍需用户测试。
# SleepyLiquid 0.5.0.0 / code 161 — Glasmio 0.1.4 大版本迁移 — 2026-12-01

- 变更：本地 `:backdrop` 模块和私有 Sleepy AGSL 着色器路径移除；backdrop 捕获、模糊、折射、鲜艳度与 runtime shader 生命周期切换到 Maven Central 的 Glasmio 0.1.4。设置开关和滑块通过现有模块 API 使用 `GlasmioSwitch` / `GlasmioSlider`，Dock 旧内容着色器移除并保留几何放大回退。抖音采样、资源发现、生命周期恢复、隐藏控件、动作转发、角标和设置持久化保持不变。
- 自动化检查通过：`:runtime:testAndroidHostTest :douyin-module:assembleDebug :douyin-module:testDebugUnitTest :sample:assembleDebug`。
- Release 构建通过，APK `outputs/0.5.0.0-release/SleepyLiquid-0.5.0.0.apk`，3,431,321 字节，SHA-256 `7E13EFF9CF8DEC11514FBB3C9D867FDA7D770C17C9A26FDECDD1C44EE38E4E6E`。zipalign、V2 签名、证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`、包身份 code161/version0.5.0.0、arm64-only、LSPosed API 102 元数据、scope `com.ss.android.ugc.aweme` 和权限最小化检查均通过。R8 资源剔除清单为 345 项。
- ADB 未检测到设备，本轮未安装 APK。Glasmio 材质观感、设置开关/滑块手势、Dock 选中透镜、页面切换和实际功耗/温度均待实机验证。

# SleepyLiquid 0.5.0.11 / code 172 — Glasmio Dock 与设置页收尾 — 2026-12-04

- 单频道顶栏在抽屉开启时允许以未选中态呈现，绘制时移除无效抽屉格且不为抽屉预留宽度。多个可见频道继续使用 Glasmio 风格的独立抽屉与频道 Dock。设置页底部导航保留 Glasmio 主 Dock，并将搜索移动到独立搜索圆钮，搜索展开共用 Dock 的过渡进度。
- 设置主页按“外观材质 → 界面布局 → 内容显示 → 交互体验 → 全局重置”分组，分组列表、标题、设置行和开关行使用 Glasmio 组件。深色背景继续使用项目原有紫色主题。设置列表底部保留 Dock 区域，Dock 选中色使用中性玻璃底和蓝色内容。
- 自动化验证通过：`:runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug :douyin-module:testDebugUnitTest --offline --no-configuration-cache --console=plain`。
- Release 构建和独立验收通过。APK `outputs/0.5.0.11/SleepyLiquid-0.5.0.11.apk`，4,558,233 字节，SHA-256 `8A721C33ED2EFB54415452AE5297F1A824A0B4BB6515E787971B8EDE31436E3C`。R8 未引用资源清单包含 344 项。
- 包身份为 `io.github.cold577.sleepyliquid`、versionName `0.5.0.11`、versionCode `172`。zipalign 和 APK V2 签名通过，证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`。APK 仅包含 `lib/arm64-v8a`，LSPosed API 为 102，`scope.list` 只有 `com.ss.android.ugc.aweme`，没有额外运行时权限。
- ADB 设备列表为空，未安装或操作手机。单频道顶栏、搜索圆钮、设置滚动与搜索跳转、抖音 41.3 页面渲染、长时间温度和实际帧率仍需实机验收。
# SleepyLiquid 0.5.0.18 / code 179 — 单频道顶栏与 Glasmio 抽屉选中态 — 2026-12-05

- 单频道紧凑顶栏保留独立频道抽屉，频道 Dock 宽度收窄为 76dp，和 40dp 顶部材质高度对齐。多频道顶栏继续使用可伸缩 Dock。
- 频道抽屉的单项行改为 44dp 全宽 Glasmio 行式选中材质，选中态使用低透明度强调色和 16dp 连续圆角，不再绘制窄的居中选中胶囊。多项频道仍使用双列 Glasmio Dock。
- 评论 Sheet 的半屏与全屏形状统一由当前高度决定。半屏保留设备底部圆角，全屏移除底部圆角，评论输入栏继续使用低透明度圆角半透明背景。
- 底部 Dock 的 Sleepy 材质底色和 haze 降低，窗口最高刷新率请求为 120Hz。为限制 Surface 读取成本，静止时背景采样上限为 60Hz，Dock 手势期间最高 90Hz，评论面板采样最高 60Hz。动画由系统显示刷新节奏驱动，显示刷新率不等于背景采样率或实测帧率。
- 自动化验证：`./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug :douyin-module:testDebugUnitTest --offline --no-configuration-cache --console=plain` 通过。运行库主机测试通过，模块 Debug 编译和单元测试通过。Glasmio SFCompose 资产打包使用工作区 Python，保留 110 个名称、113 个 payload，总计 714,726 字节。
- Release 验收：`./scripts/build-release.ps1 -OutputPath ./outputs/0.5.0.18-release/SleepyLiquid-0.5.0.18.apk` 通过。APK 身份为 `io.github.cold577.sleepyliquid`、versionName `0.5.0.18`、versionCode `179`，大小 6,266,501 字节，SHA-256 `60A093E4D1311FFF3895FDC78FEF474166139413D1EA6D5F294034D68B0C1606`。zipalign、APK Signature Scheme v2、证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`、arm64-only、LSPosed API 102 元数据、抖音单作用域和权限检查通过。R8 未引用资源清单为 344 行。
- Release 构建过程曾因损坏的 `.cxx` 配置状态出现 `EOFException`，仅重建了 Glasmio 模块的可生成 CMake 状态后重试通过。工作区保留了一个被忽略的 `.cxx` 状态备份目录，不属于源码交付范围。
- ADB 当前未列出设备，单频道顶栏尺寸、抽屉选中态、实际显示/渲染帧率、透明观感、功耗和温度仍待实机验证。

## SleepyLiquid 0.5.0.28 / code 189 — 右侧图标 70% 默认大小与 Glasmio 构建 — 2026-12-06

- 点赞、评论、收藏、分享四个操作图标默认值改为 70%，玻璃底板按同一图标缩放并保持同心。旧配置中缺失或为 100% 的值执行一次迁移，其他自定义百分比保留。侧栏承载区域同时纳入缩小后的底板，避免边缘裁切。
- “关于”页加入 Glasmio 0.1.4、Apache-2.0 许可和 Lingion 特别致谢。README、NOTICE、Release 构建说明和 SOP 的版本基线同步到 `0.5.0.28` / `189`。
- 自动化验证通过 `:douyin-module:testDebugUnitTest :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --offline --no-configuration-cache --console=plain`，退出码 0。模块 24 项、运行库 38 项测试通过，失败、错误、跳过均为 0。模块测试使用 JDK 21，Android Release 使用 JDK 17。
- Release 脚本产物 `outputs/0.5.0.28-release/SleepyLiquid-0.5.0.28.apk` 为 6,303,548 字节，SHA-256 `00BF26548729FE4B0886002C90DFB56FF4DF4F142E5E2BE20FD647BB8EAE3B4A`。包身份 `io.github.cold577.sleepyliquid`、versionName `0.5.0.28`、versionCode `189`。
- 独立验收确认 zipalign 16KB、APK Signature Scheme v2、证书 SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96`、arm64-v8a-only、LSPosed API 102、`scope.list` 仅含 `com.ss.android.ugc.aweme`，权限只剩包级动态接收器权限。APK 不含测试、AndroidTest、`.git` 或临时构建目录。R8 未引用资源清单为 344 行。
- ADB 设备列表为空，本轮未安装或操作手机。70% 图标、玻璃底板、顶底栏动效、评论面板、直播/图文场景、实际帧率、功耗和温度仍待真机验收。

## SleepyLiquid 0.5.0.38 / code 199 — 恢复圆角收藏星形 — 2026-12-13

- 收藏控件恢复上一版圆角厚玻璃五角星轮廓，不再使用直边几何五角星；CPU 裁剪与 Glasmio 精确轮廓继续使用同一图标专属路径。
- 原生遮罩捕获、独立玻璃主体、120Hz 投票拦截、右侧缩放和 Glasmio 0.1.6 材质规则保持不变。
- 自动化验证通过：\./gradlew.bat :douyin-module:testDebugUnitTest :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --console=plain\ 退出码 0，35s，277 个任务；PR CI 仍需通过。
- ADB 当前未接入设备；圆角星观感、始终半透明、按压反馈、120Hz 显示频率、底栏切换流畅度、帧率、功耗和温度仍需真机验收。
- Release 构建必须报告 \ .5.0.38\ / code \199\，并通过固定签名证书 SHA-256 校验。

## SleepyLiquid 0.5.0.39 / code 200 — 右侧玻璃渲染热修 — 2026-12-13

- 设备确认 0.5.0.38 的右侧玻璃层存在但未显示；日志缺少崩溃，定位为 DrawScope.drawImage 重载在设备执行路径未解析，导致 NoSuchMethodError 并使 Compose 绘制失败。
- 热修改为显式 dstOffset / dstSize 调用，保留圆角收藏星、遮罩、120Hz 投票拦截和 0.5.0.38 行为。
- 自动化验证通过：\./gradlew.bat :douyin-module:testDebugUnitTest :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --console=plain\ 退出码 0，277 个任务；PR CI 仍需通过。
- ADB 当前已连接真机；热修后需安装验证右侧玻璃显示、轮廓观感、120Hz 显示频率和底栏切换流畅度。
- Release 构建必须报告 \ .5.0.39\ / code \200\，并通过固定签名证书 SHA-256 校验。
