# 0.3.64：滑杆端点返回与设置页绘制

## 用户反馈

2026-11-17 15:54 截图与复现说明：拖到滑杆端点后反向移动，内部折射滞后；设置页切换卡顿。
用户自行实机验收，本轮不操作手机，不添加或运行测试套件。

## 源码发现与修改

### 滑杆

- 原实现从按下点计算整个手势的原始值，超出端点的距离没有限制，反向需要退回这段距离。
- 原先视觉位置与整数业务值共用刻度，再经过 FollowSpring 跟随，形成量化跳步和位置滞后。
- 改为逐事件增量映射，端点外最多累积对应 24dp 手指距离；光学位置在业务刻度之间连续变化。
- GlassControlMotion 新增默认关闭的 directDragPosition 策略，仅设置滑杆启用；触摸输入仍走原有时间戳驱动，升起、形变、松手与外部修改保留 Sleepy 弹簧。
- 数值回调、无障碍及键盘取整方式保持原规则，参数仅在结束时持久保存。

### 设置页面与背景

- AnimatedContent 原先同时保留进出两个实时玻璃页面；改为单个 keyed 页面，沿用 Sleepy content 家族 .97 → 1 fastSpatial 入场，不保留出页玻璃树。快速导航时旧入场协程随页面释放。
- 以缓存的画刷直绘普通页面渐变底色，移除没有玻璃效果却仍使用离屏节点的全屏 drawPlainBackdrop。
- layerBackdrop 增加默认关闭的 drawRecordedContent 选项：对普通可见源先录制一次，再显示该录制；避免同一节点先直接绘制、再录制时重复调用内容绘制。
- 仅设置页场景、底色、卡片材质与设置滑杆轨道启用；抖音自定义采样源及其他原有调用保留旧路径。
- 页内滚动与入场显式通知 Dock 重新采样，沿用 0.3.63 的全高视口与滚动末尾避让空间。

以上是代码路径的工作量削减；不等同于已测得的 GPU 帧耗时或整机帧率提升。

## 构建

- 0.3.64-adapter / code77；applicationId 不变。
- 使用 Release 构建，debuggable=false，不做代码混淆，避免改动反射／Xposed 入口；沿用本地已有签名，支持覆盖安装。
- 初次离线 Release 构建缺少 lint-gradle 32.5.1，联网解析后编译通过。
- 随后的 Release Lint 在 PrivateApiDetector 解析 DEX 混淆名 X.1E0b 时崩溃（不是合法 Java 源码类型名）。未改宿主绑定，也未全局关闭检测器；本次构建命令排除 lintVitalRelease。

```powershell
./gradlew.bat :douyin-module:assembleRelease --offline --no-configuration-cache --console=plain -x :douyin-module:lintVitalRelease
```

最终构建成功；APK 包名、版本、非调试标志、签名、打包 shader 与复制哈希核对记录见 outputs/SleepyLiquid-0.3.64-build.json。
没有运行设备帧分析、自动化测试或安装；不声明已达到“提升 200%”。端点反向触感、页面动画与切换前后设置状态由用户确认。
