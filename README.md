<div align="center">

<h1>SleepyLiquid</h1>

<p><strong>抖音 · 液态玻璃模块</strong></p>

<p>把 Glasmio 的液态玻璃材质带进抖音：顶栏、底栏、右侧操作、头像、评论面板与设置界面共用一套玻璃语言。</p>

<p>
  <a href="docs/release-notes-v0.5.0.37.md"><img src="https://img.shields.io/badge/version-0.5.0.37-7C3AED?style=flat-square" alt="Version"></a>
  <a href="https://github.com/Cold577/Douyin-Sleepy-Glass/releases/latest"><img src="https://img.shields.io/badge/release-download-16A34A?style=flat-square&logo=github" alt="Release"></a>
  <a href="https://github.com/Cold577/Douyin-Sleepy-Glass/actions/workflows/ci.yml"><img src="https://github.com/Cold577/Douyin-Sleepy-Glass/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="#兼容性"><img src="https://img.shields.io/badge/Android-13%2B-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android"></a>
  <a href="#兼容性"><img src="https://img.shields.io/badge/LSPosed-API%20102-1E88E5?style=flat-square" alt="LSPosed"></a>
  <a href="#构建"><img src="https://img.shields.io/badge/Kotlin-2.4.21-7F52FF?style=flat-square&logo=kotlin&logoColor=white" alt="Kotlin"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0-blue?style=flat-square" alt="License"></a>
</p>

<p><code>0.5.0.37 / code 198</code> · <code>io.github.cold577.sleepyliquid</code></p>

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

SleepyLiquid 是一个面向抖音 Android 标准版的独立 LSPosed 模块。它不修改抖音安装包，而是通过宿主适配层识别当前页面的顶栏、底栏、右侧操作和媒体区域，再用 Glasmio 0.1.6 在上面绘制液态玻璃材质。

- **跟着内容变化**：背景来自当前视频、图片或页面区域，不是固定壁纸。
- **原生交互保留**：菜单、频道、底栏、点赞、评论、收藏、分享等真实动作仍由抖音原生控件处理。
- **独立实现**：宿主适配代码为本项目编写，不包含 DYLT 的代码、接口或渲染模块。
- **边界清楚**：不包含 SleepDown 专用后端，也不声明与 iOS 原生液态玻璃逐帧或逐像素等效。

模块不申请网络权限，设置、图标和诊断文件只保存在本机。

## 功能

| 区域 | 能力 |
|---|---|
| **顶栏** | 菜单、搜索、频道胶囊；紧凑与单频道布局；频道抽屉、逐项隐藏、排序和入口保留 |
| **底栏 Dock** | 图标＋文字、仅图标、仅文字、分组四种样式；跟手拖动、弹簧回弹、高度与边距调节；未读红点；自定义按钮图片；发布圆钮替换为个人主页 |
| **右侧操作** | 头像液态环与关注加号；点赞、评论、收藏、分享用圆形玻璃控件承载原生图标；70%–130% 缩放，默认 70% |
| **评论面板** | 磨砂、液态、半透明、不透明四种背景；半屏与全屏圆角；输入栏圆角半透明 |
| **沉浸显示** | 状态栏和底部手势区独立开关；底部上滑可临时唤出系统导航 |
| **内容入口** | 推荐条、合集、听抖音、音乐面板、作者日常等入口可独立隐藏或保留 |
| **设置** | Glasmio 风格列表与底栏；主页搜索；外观材质、界面布局、内容显示、交互体验、全局重置分组；撤销与恢复默认 |
| **诊断** | 宿主接入状态、抖音版本识别、可选本地诊断导出、第三方许可查看 |

顶栏保留菜单与搜索。频道抽屉开启时，紧凑 Dock 或单频道布局的首格可以打开抽屉；多频道分离布局提供独立的抽屉圆钮。底部快捷动作与独立个人入口合用一个胶囊，同时保留各自点击目标。

## 0.5.0.37 更新

本版把右侧操作控件迁移到 Glasmio 0.1.6 的 iOS 控件规则：

- 移除每个原生图标轮廓上的玻璃主体和双层描边，恢复 1:1 原生图标形状。
- 行动图标玻璃改用图标自身轮廓的独立控件表面，具备完整玻璃渲染、阴影和 Glasmio 按压反馈。
- 收藏改为有棱角的五角星轮廓；宿主按视图投票帧率后立即重申 120Hz 请求。
- 底栏手势适配 Glasmio 0.1.6 的点击判定与高亮手势接口。
- 头像液态环、头像挖空、关注加号和 70%–130% 整体缩放保持不变。

完整说明见 [v0.5.0.37 更新记录](docs/release-notes-v0.5.0.37.md)，更早的版本节点见 [0.4.3.16 → 0.5.0.28 更新日志](docs/changelog-0.4.3.16-to-0.5.0.28.md)。

## 兼容性

| 项目 | 要求 |
|---|---|
| Android | 13+（API 33） |
| 框架 | LSPosed，libxposed API 102 |
| 作用域 | 仅 `com.ss.android.ugc.aweme` |
| ABI | arm64-v8a |
| 抖音 | 41.0.0 / 410000、41.1.0 / 410101、41.2.0 / 410201、41.3.0 / 410301 |
| 极速版 | 尚未适配 |

抖音 41.3 系列依赖设备实际资源表。41.3.0 / 410301 已加入资源档案与控件映射，设备行为仍需按实际机型确认；同名渠道包、OEM 定制版或资源表不同的构建可能需要单独的兼容档案。KernelSU / APatch 本身不提供应用内 Hook，仍需 LSPosed 或兼容的 libxposed 环境。

## 安装

从 [GitHub Releases](https://github.com/Cold577/Douyin-Sleepy-Glass/releases/latest) 获取最新 APK；发布页同时提供 `sha256sums.txt`。

1. 安装 APK。
2. 在 LSPosed 中启用 **SleepyLiquid**，作用域只勾选抖音。
3. 完全退出抖音后重新打开；必要时先强制停止抖音。
4. 从桌面图标或 LSPosed 的模块设置进入 SleepyLiquid。

模块设置首页会显示接入状态、设备信息和抖音版本。若顶栏或底栏没有出现：

- 确认抖音版本在支持列表内；
- 确认 LSPosed 作用域只选了抖音；
- 重新打开抖音，或在有 Root 授权时使用设置页的「重启抖音」；
- 仍无法识别时，在设置页开启诊断并导出本地记录。

## 设置说明

| 页面 | 内容 |
|---|---|
| **首页** | 接入状态、设备与系统、抖音版本适配、打开抖音 / 重启抖音 |
| **材质** | 玻璃外观（液态玻璃 / 磨砂玻璃 / 高斯模糊）、颜色模式、模糊半径、折射强度、边缘色散、滑动省电、始终半透明、评论区背景 |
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
| `Glasmio-main/` | 固定版本的 Glasmio 0.1.6 复合构建 |
| [`reconstruction/0.4.2/`](reconstruction/0.4.2/README.md) | 已发布 0.4.2 APK 的重建源码 |
| `docs/` | 更新记录、构建规范、SOP 与兼容性记录 |
| `scripts/` | Release 构建与验收脚本 |
| `VALIDATION.md` | 构建、测试与真机验证记录 |

## 验证状态

- 当前源码版本：`0.5.0.37` / code `198`，包名 `io.github.cold577.sleepyliquid`。
- 0.5.0.37 已通过 Glasmio 0.1.6 下的运行库与模块测试、Debug APK 构建；Release 签名与包身份验收在合并后由 Release workflow 执行。
- 设置界面已在 realme RMX6688 / Android 17 上完成实机截图；抖音内的视觉、交互、帧率、功耗和温度验收仍待补充。
- 完整记录见 [VALIDATION.md](VALIDATION.md)，来源固定信息见 [provenance/runtime-import.json](provenance/runtime-import.json)。

这里的 60 Hz、90 Hz、120 Hz 指背景采样上限或窗口刷新请求，不代表实测稳定帧率。

本仓库只保留源码、文档和公开截图；本地 APK、设备日志、私人截图和签名材料不进入版本库。

## 来源与致谢

- **Lingion / Sleepy**：宿主适配基础与液态玻璃运行代码。
- **NEORUAA / Glasmio 0.1.6**：液态玻璃渲染、光学效果、导航与设置组件，Apache-2.0。
- **Lucide**：底栏与设置线性图标。
- **FLClash / Flutter**：运行库中相关着色器、几何与弹簧物理的参考来源。
- **Cold577**：抖音宿主适配与模块维护。

第三方许可与固定来源见 [NOTICE.md](NOTICE.md)、[README-library.md](README-library.md) 和 `third-party/notices`。

## 许可

本项目按 GPL-3.0 分发。第三方组件保留各自许可与署名；使用或分发修改版时请保留 [LICENSE](LICENSE) 与 [NOTICE.md](NOTICE.md)。

## 免责声明

SleepyLiquid 与抖音、字节跳动及其关联公司无隶属关系。使用 LSPosed 修改宿主应用可能违反服务条款，或带来账号、稳定性和数据风险；请自行评估，并在可恢复的环境中测试。
