# SleepyDYYT Implementation Plan

**Goal:** 将现有独立模块设置软件改为 SleepyDYYT，提供真实能力开关与 Sleepy 玻璃导航。

**Architecture:** 保持原包名、Provider 和 Sleepy PR427 运行库。Compose 负责主页、设置、关于；独立 GlassNavigation 使用同一 LayerBackdrop 的真实背景渲染底部玻璃与选中态。宿主只读取设置与报告有限运行状态，不引入网页组件库。

**Tech Stack:** Kotlin、Compose Material3、Sleepy liquidGlass、受限 ContentProvider。

## Global Constraints

- 不引入 DYLT，不添加未实现能力的入口，不硬编码激活状态。
- 保留现有栏目偏好、包名及作用域。
- 不新增或运行测试套件；构建 APK 并做可用的现场核对。
- 原 UI 阶段直接实施；用户后续明确授权新建独立 GitHub 仓库保存源码，发布至 Cold577/SleepyDYYT 的 main。

## 执行顺序

- [x] ModuleSettings.kt：新增 TOP_GLASS、BOTTOM_GLASS、IMMERSIVE_NAVIGATION（默认 true），Appearance 用命名参数读取；增加有界 report_runtime，仅允许抖音调用，Provider 自身写入报告时间。
- [x] DouyinAdapter.kt / SystemNavigationLayout.kt：按设置创建或关闭 glass panes，关闭时恢复 native fills 和布局；沉浸关闭只在已应用时 restore，避免反复重置窗口。报告实际模块版本与挂接部件，不把挂接报告等同于视觉验收。
- [x] MainActivity.kt / ModuleAppState.kt：系统边到边及真实状态加载；SharedPreferences 监听、onResume 刷新设备及目标包信息。
- [x] ModuleScreens.kt / ModuleUiComponents.kt：shadcn 风格信息层级、原生控件和三页内容，字体缩放下可滚动，保留逐项隐藏及诊断选项。
- [x] GlassNavigation.kt：drawPlainBackdrop(sampled, shape) { liquidGlass(context, material) } 渲染整体托盘；选中胶囊调用 tinted Sleepy material，不增加循环动画。语义包含选中状态及至少48dp触摸高度。
- [x] AndroidManifest.xml / build.gradle.kts：名称 SleepyDYYT，0.3.16-adapter/code29，使用同一debug签名。
- [x] assembleDebug，核对输出元数据、APK许可和签名；ADB 有设备时安装并查看真实设置界面，无设备如实记录。
- [x] README / HANDOFF / package_development.py：更新交付说明及未验证边界，输出APK、源码、许可证、构建记录。

## 核对边界

构建成功仅证明可编译打包。设备不可用时不宣称真机安装或玻璃视觉验收；连续多图、直播连麦与稳定60FPS仍需现场核对。

## 实施记录

0.3.16 已构建、安装并确认主页底栏玻璃、关于页与真实宿主报告。设置栏目完整页、深色和开关恢复仍待现场核对。0.3.17 更新核心与设置材质后已构建，手机离线，尚未安装。
