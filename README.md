<div align="center">

<h1>SleepyLiquid</h1>

<p><strong>抖音 · 液态玻璃模块</strong></p>

<p>为抖音的顶栏、底栏、头像和评论区加入 Glasmio 液态玻璃，右侧操作使用半透明轮廓。</p>

<p>
  <a href="#本次更新"><img src="https://img.shields.io/badge/source-0.5.0.60-7C3AED?style=flat-square" alt="Source version"></a>
  <a href="https://github.com/Cold577/Douyin-Sleepy-Glass/releases/latest"><img src="https://img.shields.io/badge/release-download-16A34A?style=flat-square&logo=github" alt="Release"></a>
  <a href="https://github.com/Cold577/Douyin-Sleepy-Glass/actions/workflows/ci.yml"><img src="https://github.com/Cold577/Douyin-Sleepy-Glass/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="#兼容性"><img src="https://img.shields.io/badge/Android-13%2B-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android"></a>
  <a href="#兼容性"><img src="https://img.shields.io/badge/LSPosed-API%20102-1E88E5?style=flat-square" alt="LSPosed"></a>
  <a href="#构建"><img src="https://img.shields.io/badge/Kotlin-2.4.21-7F52FF?style=flat-square&logo=kotlin&logoColor=white" alt="Kotlin"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0-blue?style=flat-square" alt="License"></a>
</p>

<p><code>0.5.0.60 / code 221</code> · <code>io.github.cold577.sleepyliquid</code></p>

</div>

> 独立 LSPosed 模块，与抖音、字节跳动无隶属关系。使用前请阅读[免责声明](#免责声明)。

## 界面预览

<p align="center">
  <a href="docs/images/sleepyliquid-home.jpg"><img src="docs/images/sleepyliquid-home.jpg" width="24%" alt="SleepyLiquid 首页：模块已接入与抖音版本适配"></a>
  <a href="docs/images/sleepyliquid-material.jpg"><img src="docs/images/sleepyliquid-material.jpg" width="24%" alt="材质页：玻璃外观与渲染功耗"></a>
  <a href="docs/images/sleepyliquid-settings.jpg"><img src="docs/images/sleepyliquid-settings.jpg" width="24%" alt="设置页：外观材质与界面布局"></a>
  <a href="docs/images/sleepyliquid-about.jpg"><img src="docs/images/sleepyliquid-about.jpg" width="24%" alt="关于页：版本、作者与 Glasmio 致谢"></a>
</p>

<p align="center"><sub>0.5.0.30 模块设置界面实机截图 · realme RMX6688 · Android 17 (API 37) · LSPosed 已确认接入</sub></p>

> 四张图依次为首页、材质、设置和关于页，点击可查看原图。截图只展示模块设置与接入状态；抖音内的玻璃效果会随视频、图片、页面颜色和当前布局变化，请以实际设备为准。

## 简介

SleepyLiquid 是一个面向抖音 Android 标准版的独立 LSPosed 模块。宿主适配层识别当前页面的导航、右侧操作和媒体区域，支持 Glasmio 0.1.8 液态玻璃、半透明控件和沉浸布局。

- **跟着内容变化**：背景来自当前视频、图片或页面区域，不是固定壁纸。
- **原生交互保留**：菜单、频道、底栏、点赞、评论、收藏、分享等真实动作仍由抖音原生控件处理。
- **独立实现**：宿主适配代码为本项目编写，不包含 DYLT 的代码、接口或渲染模块。
- **边界清楚**：不包含 SleepDown 专用后端，也不声明与 iOS 原生液态玻璃逐帧或逐像素等效。

模块不申请网络权限，设置、图标和诊断文件只保存在本机。

## 功能

| 区域 | 能力 |
|---|---|
| **顶栏** | 菜单、搜索、频道胶囊；紧凑与单频道布局；频道抽屉、逐项隐藏、排序和入口保留 |
| **底栏 Dock** | 图标＋文字、仅图标、仅文字、分组四种样式；图文整体缩放、跟手拖动、弹簧回弹、高度与边距调节；未读红点；自定义按钮图片；发布圆钮替换为个人主页 |
| **右侧操作** | 头像与音乐玻璃环。点赞、评论、收藏、分享共用统一图标尺寸，可在 70%–130% 间缩放，默认 70% |
| **评论面板** | 默认液态；仍可选磨砂、半透明或不透明；半屏到全屏保留同一圆角轮廓 |
| **分享面板** | 竖屏「分享给」使用圆角分组、明暗配色和附言输入区；保留抖音的原生发送操作 |
| **沉浸显示** | 状态栏和底部手势区独立开关；底部上滑可临时唤出系统导航 |
| **高刷新率** | 抖音前台页面和弹窗请求设备支持的同分辨率最高 120 Hz 档位，宿主更新窗口刷新策略后会重提 |
| **内容入口** | 推荐条、合集、听抖音、音乐面板、作者日常等入口可独立隐藏或保留 |
| **设置** | Glasmio 风格列表与底栏；主页搜索；外观材质、界面布局、内容显示、交互体验、全局重置分组；撤销与恢复默认 |
| **Liquid Glass 演示页** | 材质页最顶部的独立入口，复刻 Glasmio 示例的 Liquid Glass 页面（预览卡片、可滚动内容、搜索胶囊与通透度滑杆） |
| **颜色模式** | 最透（不染色、不取色）、自动（跟随页面明暗并柔和过渡）、浅色、深色、自定义 |
| **诊断** | 宿主接入状态、抖音版本识别、可选本地诊断导出、第三方许可查看 |

顶栏保留菜单与搜索。频道抽屉开启时，紧凑 Dock 或单频道布局的首格可以打开抽屉；多频道分离布局提供独立的抽屉圆钮。底部快捷动作与独立个人入口合用一个胶囊，同时保留各自点击目标。

## 本次更新

- 材质页「Liquid Glass」入口只保留标题，去掉副标题与多余说明。
- 颜色模式新增「最透」档并放在「自动」左侧：不自动取色、不做明暗反转、不染色，只保留最通透的玻璃材质。
- 「自动」颜色模式的明暗切换改为柔和过渡：玻璃、文字、顶栏图标随明暗因子渐变，不再生硬跳变。
- 材质页最顶部新增「Liquid Glass」独立演示页，按 Glasmio 0.1.8 示例逐项复刻：大标题折叠、圆角预览卡片（Apple Park 图片与文案、下拉 240 dp 解锁彩蛋）、搜索胶囊与通透度滑杆；滑杆直接写回「玻璃通透度」，与抖音玻璃共用同一设置。
- 同步 Glasmio 0.1.8，并新增「玻璃通透度」设置。作品分享和评论分享保留原生交互，新增圆角分组、材质联动和明暗适配。
- Dock 支持 85%–110% 的宽度调节。消息和商城的列表覆盖到 Dock 后方才采样，否则使用轻量半透明。
- 分享页返回或切应用回来时，底栏先恢复控件，再继续采样；同一套原生标签可快速复用，换了容器仍先验证。首页右侧轮廓不等待视频采样，消息列表不显示首页右侧按钮。
- 把刷新率和渲染诊断与界面恢复隔开，不再把未设置的刷新率数值写成无效 JSON。
- 诊断包加入短时事件时间线，可对照消息预览退出、底栏拒绝或回挂、首页换页和用户滑动。Root 授权时额外尝试读取抖音 Java／原生崩溃栈、无响应主线程栈和系统退出原因。
- 从消息分享的视频或图片退回列表时，先保留抖音原生底栏，确认当前底栏和标签稳定后再替换。消息列表保留原生布局，模块底栏使用轻量半透明材质。
- 首页滑动、图文切页和底栏回挂期间不改播放器视口。
- 信息流里的「拍同款」按实际可用宽度校正横向越界，保留原生按钮和点击。
- 自动颜色模式下，抖音的顶栏、底栏和频道抽屉共用浅深色判断，各处仍采样自己的背景。
- 抖音底栏默认沿用模块设置的 58 dp 高度及图文尺寸基准。调整高度不再纵向拉伸图文，仍可单独等比缩放底栏元素。
- 自定义玻璃底色和选中强调色只影响抖音；未设置强调色时用灰色。模块软件右上角可独立切换 Glasmio 明暗主题，两种主题均保留蓝色选中态。
- 固定浅色使用较薄的浅色染层，保留黑边和其他背景细节。取帧缺口的底色由宿主画面决定。
- 按住或横拖抖音底栏时，玻璃背景持续采样。整页扫描仍在松手后执行。
- 材质页新增「玻璃更新频率」，可选跟随全局刷新率、60、90 或 120 Hz。
- 深色固定为黑色底色，浅色固定为浅色底色。
- 抖音底栏可横向拖动并在松手时切换到目标标签，点击继续转发到原生标签。
- 41.0.x–41.3.x 的小版本和同名不同 `versionCode` 构建按资源档案核验。资源变化时，能核对原生导航结构的首页可启用半透明底栏。
- 模块首页区分进程未回报、已注入等待界面和已接入兼容底栏。

当前源码的验证见 [面板与底栏适配记录](douyin-module/docs/2026-12-16-glasmio-sheets.md)。从上一正式版升级，见 [v0.5.0.60 更新日志](docs/release-notes-v0.5.0.60.md)。

## 兼容性

| 项目 | 要求 |
|---|---|
| Android | 13+（API 33） |
| 框架 | LSPosed，libxposed API 102 |
| 作用域 | 仅 `com.ss.android.ugc.aweme` |
| ABI | arm64-v8a |
| 抖音 | 正式版 41.0.x–41.3.x，接入能力取决于资源档案或原生导航结构 |
| 极速版 | 尚未适配 |

已核对资源档案的构建为 41.0.0 / 410000、41.1.0 / 410101、41.2.0 / 410201、41.3.0 / 410301。其他小版本命中相应档案时沿用完整适配。仅通过底栏结构核验时，只启用半透明底栏，其余控件沿用抖音界面。KernelSU / APatch 环境仍需 LSPosed 或兼容的 libxposed 框架。

## 安装

从 [GitHub Releases](https://github.com/Cold577/Douyin-Sleepy-Glass/releases/latest) 获取最新已发布的 APK 和 `sha256sums.txt`。页面顶部版本号对应当前源码，已发布版本以 Releases 页面为准。

1. 安装 APK。
2. 在 LSPosed 中启用 **SleepyLiquid**，作用域只勾选抖音。
3. 完全退出抖音后重新打开；必要时先强制停止抖音。
4. 从桌面图标或 LSPosed 的模块设置进入 SleepyLiquid。

模块设置首页会显示接入状态、设备信息和抖音版本。若顶栏或底栏没有出现：

- 查看模块首页的接入状态和抖音 `versionCode`；
- 确认 LSPosed 作用域只选了抖音；
- 重新打开抖音，或在有 Root 授权时使用设置页的「重启抖音」；
- 仍无法识别，或出现跳视频、闪退时，尽快在模块设置 → 诊断 → 导出诊断包。无需开启诊断图片；如能附上故障现象和大概时间，更容易对照。

## 设置说明

| 页面 | 内容 |
|---|---|
| **首页** | 接入状态、设备与系统、抖音版本适配、打开抖音 / 重启抖音 |
| **材质** | 玻璃外观（液态玻璃 / 磨砂玻璃 / 高斯模糊）、颜色模式、玻璃底色和选中强调色取色、玻璃更新频率、模糊半径、折射强度、边缘色散、滑动省电、始终半透明、评论区背景 |
| **设置** | 顶栏与频道、底栏 Dock、视频右侧按钮、内容入口、桌面图标、诊断 |
| **关于** | 版本、作者、Glasmio 来源、第三方许可 |

修改后返回抖音即可生效；涉及布局或频道的选项可能需要重新进入抖音或切换页面。

## 构建

需要 JDK 17、Android SDK 37。

调试包：

```powershell
./gradlew.bat :douyin-module:assembleDebug --console=plain
```

产物位于 `douyin-module/build/outputs/apk/debug/douyin-module-debug.apk`。

Release 包需要本机外置签名材料，并设置：

```powershell
$env:JAVA_HOME = 'C:\Android\jdk-17'
$env:ANDROID_HOME = 'C:\Android\Sdk'
$env:ANDROID_BUILD_TOOLS = 'C:\Android\Sdk\build-tools\37.0.0'
$env:SLEEPYLIQUID_SIGNING_STORE = 'C:\keys\sleepyliquid-release.p12'
$env:SLEEPYLIQUID_SIGNING_ALIAS = 'sleepyliquid'
$env:SLEEPYLIQUID_SIGNING_PASSWORD = '<keystore password>'
$env:SLEEPYLIQUID_SIGNING_KEY_PASSWORD = '<key password>'
./scripts/build-release.ps1 -OutputPath ./outputs/SleepyLiquid-release.apk
```

签名密码只通过环境变量传入，不要写入脚本或提交到仓库。

Release 默认执行 R8 混淆、资源瘦身、arm64 ABI 限定、zipalign、V2 签名、证书与模块元数据校验。完整步骤见 [Release 构建规范](docs/release-build.md)。

[`reconstruction/0.4.2`](reconstruction/0.4.2/README.md) 是从已发布 0.4.2 APK 解码得到的重建源码，包含可重建的 smali 与资源，不是原始 Kotlin 快照；日常开发请使用根目录 Gradle 工程。

## 持续集成与发布

- [`CI`](.github/workflows/ci.yml) 在 PR、`main` 推送和手动触发时运行模块与运行库测试，并上传 Debug APK。
- [`Release`](.github/workflows/release.yml) 由 `vX.Y.Z` tag 触发：复用 CI 测试，校验 tag、版本号和更新记录，再构建签名 APK、生成 `sha256sums.txt` 并创建 GitHub Release。
- Release 签名使用仓库 Actions secrets：`SLEEPYLIQUID_SIGNING_STORE_BASE64`、`SLEEPYLIQUID_SIGNING_PASSWORD`、`SLEEPYLIQUID_SIGNING_KEY_PASSWORD`。密钥和密码不进入版本库。

## 项目结构

| 路径 | 说明 |
|---|---|
| `douyin-module/` | LSPosed 入口、抖音宿主适配、采样与设置界面 |
| `runtime/` | 模块与示例使用的 Sleepy 运行库源码 |
| `Glasmio-main/` | 固定版本的 Glasmio 0.1.8 复合构建 |
| [`reconstruction/0.4.2/`](reconstruction/0.4.2/README.md) | 已发布 0.4.2 APK 的重建源码 |
| `docs/` | 更新记录、构建规范、SOP 与兼容性记录 |
| `scripts/` | Release 构建与验收脚本 |
| `VALIDATION.md` | 构建、测试与真机验证记录 |

## 验证状态

- 当前源码版本为 `0.5.0.43` / code `204`，包名为 `io.github.cold577.sleepyliquid`。
- 设置界面已在 realme RMX6688 / Android 17 上完成实机截图；抖音内的视觉、交互、帧率、功耗和温度验收仍待补充。
- 本次验证见 [0.5.0.43 验证记录](douyin-module/docs/2026-12-15-glass-light-transmission.md)，频率与颜色模式见 [0.5.0.42 验证记录](douyin-module/docs/2026-12-15-glass-updates-and-colors.md)，早期验证见 [VALIDATION.md](VALIDATION.md)。

玻璃更新频率控制抖音内的背景采样节奏。实际画面更新取决于屏幕刷新、片源帧率和取帧耗时。窗口刷新请求和玻璃更新频率各自独立。

本仓库只保留源码、文档和公开截图；本地 APK、设备日志、私人截图和签名材料不进入版本库。

## 来源与致谢

- **Lingion / Sleepy**：宿主适配基础与液态玻璃运行代码。
- **NEORUAA / Glasmio 0.1.8**：液态玻璃渲染、光学效果、导航与设置组件，Apache-2.0。
- **Lucide**：底栏与设置线性图标。
- **FLClash / Flutter**：运行库中相关着色器、几何与弹簧物理的参考来源。
- **Cold577**：抖音宿主适配与模块维护。

第三方许可与固定来源见 [NOTICE.md](NOTICE.md)、[README-library.md](README-library.md) 和 `third-party/notices`。

## 许可

本项目按 GPL-3.0 分发。第三方组件保留各自许可与署名；使用或分发修改版时请保留 [LICENSE](LICENSE) 与 [NOTICE.md](NOTICE.md)。

## 免责声明

SleepyLiquid 与抖音、字节跳动及其关联公司无隶属关系。使用 LSPosed 修改宿主应用可能违反服务条款，或带来账号、稳定性和数据风险；请自行评估，并在可恢复的环境中测试。
