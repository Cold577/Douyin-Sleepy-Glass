# SleepyDYYT

抖音独立液态玻璃模块。作者：**cold577 / Sleepy**。

使用 Compose 与 Sleepy 液态玻璃运行库；宿主适配独立编写，不包含 DYLT 的代码、接口或渲染模块。当前开发版 **0.3.24-adapter / code37**，包名 `io.github.cold577.sleepydouyin`。

## 功能

- 抖音顶栏菜单、频道、搜索分为三个独立玻璃部件；中间四点按钮打开频道抽屉，支持展开、折叠、隐藏、逐项保留和独立排序。
- 抖音底部导航使用 Sleepy Dock，支持跟手交互、文字／图标／图文／分组、高度与边距调节；按实际部件下面的页面、视频或图片区域采样。
- Dock 默认图文，使用 Lucide 简约线性矢量图标，未读消息显示小红点；已明确保存的导航样式继续保留。
- 设置软件包含主页、设置、关于；卡片使用 Sheet，底栏使用 Pill，选中态使用 Lens。
- 顶栏、底栏、手势区沉浸可独立开关；保留原生点击与已有栏目设置。
- 设置包含玻璃颜色、模糊、折射、顶底栏布局、入口保留、标签修改；包含真实宿主接入报告、可选本地诊断与第三方许可查看。
- 二级设置页使用独立标题和返回按钮，一级页底栏在二级页收起；玻璃选项有着色选中态。
- 底栏支持自定义按钮图片、将发布圆钮改为个人主页、当前作品快捷动作（点赞／评论／收藏／分享）与整页下移；高度和下边距支持滑块。图片存入模块私有目录，不上传。

## 安装与构建

适配目标：抖音 **41.0.0 / 410000**。模块最低 Android 13（API33），需要支持 libxposed API102 的 LSPosed 环境；KSU 本身不提供应用内 hook。

需要 JDK17、Android SDK37。设置 `JAVA_HOME` 与 `ANDROID_HOME`，在根目录运行：

```powershell
./gradlew.bat :douyin-module:assembleDebug --console=plain
```

产物：`douyin-module/build/outputs/apk/debug/douyin-module-debug.apk`。
安装后在 LSPosed 启用模块，作用域选择抖音，然后重新启动抖音。
本地 debug 签名密钥不入库；其他电脑构建的 debug APK 可能不能直接覆盖现有安装。

## 渲染来源与验证

2026-11-15 审阅 Sleepy PR #427 head `3a759662a87c087796d14459cb3182ac542e2c93`，独立库固定 `c7501ef0660aa1bbacb2cbee4f576aac4f8e4bc0`；Dock / Toggle 的生产源固定 `e6b69c2592824f9ebba016a15635449141d5b078`，有明确记录的模块宿主适配，非逐字节副本。

0.3.24 修正分组单项的未选中状态被当作已选中而吞掉点击的问题；分组按真实的“我”入口对应。频道抽屉改为紧凑两列，定位使用胶囊边界。增加覆盖输入页时隐藏主页玻璃、评论动画期间冻结布局写入与未读红点去抖。编译、安装与真机交互验收分别记录在 VALIDATION.md，未据编译结果声称全部场景已通过。

0.3.23 修正二级菜单共同的返回按钮缺少 `LocalSettingsControlBackdrop` 而闪退的问题；本版保留页面级背景和卡片内背景的分层。

0.3.22 于 2026-11-16 离线构建，随后已传到手机下载目录并保留数据覆盖安装，包管理器确认 code35；随后用户反馈二级菜单闪退，日志确认 `Card material backdrop is required`，已由 0.3.23 替代。源码修正设置子页导航，并避免评论或倍速临时失焦／底栏隐藏时恢复视频视口；此前 0.3.21 的倍速诊断确认了视口恢复触发的位移，但不能证明本版已修好全部图片／视频场景。菜单点击、抽屉、评论位移、长按倍速、光学端点和消息红点仍需实机确认。没有新增或运行测试套件；60Hz 是调度目标，稳定60FPS、多图连续切换和直播连麦未完成验收。

后端来自独立库的 Kyant 适配，不包含 SleepDown 专用后端，不声明 iOS 原生光学等效。

- [适配功能与边界](douyin-module/README.md)
- [本轮渲染更新](douyin-module/docs/2026-11-15-renderer-update.md)
- [运行库原说明](README-library.md)
- [固定来源与文件哈希](provenance/runtime-import.json)
- [验证记录](VALIDATION.md)

## 许可

GPL-3.0；第三方部分保留各自许可及原作者说明。详见 [LICENSE](LICENSE)、[NOTICE.md](NOTICE.md)、`third-party/notices`。本仓库未配置 CI，未创建 Release；本地 APK、设备日志、私人截图和密钥不作为源码上传。
