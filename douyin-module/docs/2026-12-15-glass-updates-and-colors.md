# 0.5.0.42 玻璃更新频率与颜色模式

`io.github.cold577.sleepyliquid` · `0.5.0.42` · `versionCode 203`

- 按住或横拖抖音底栏时持续按选定频率取帧。页面扫描留到松手之后，确认切页时仍给新页面留出短暂的稳定时间，快速再按时立即结束这段等待。
- 「材质 → 渲染与功耗 → 玻璃更新频率」默认跟随当前显示刷新率。60、90、120 Hz 档位各有固定的调度目标。错过显示时序时跳过过期采样，采样结果只在统一的帧回调中发布。
- 「材质 → 玻璃材质 → 颜色模式」中的深色以黑色底色处理玻璃，浅色使用固定浅色，只有自动模式读取画面明暗来选择材质配色。固定色仍允许背景透出。评论面板文字随已选明暗调整。

选定频率是玻璃背景调度目标。实际完成率取决于显示时序、片源、玻璃所处页面和设备负载。省电、始终半透明及直播场景继续采用各自的渲染策略。

## 自动化验证

JDK 21、Android SDK 37.1 下，模块 44 项与运行库 38 项测试通过。运行库、示例与模块 Debug 构建通过。频率用模拟显示时钟验证，覆盖 120 Hz 屏上的三档目标、60 Hz 屏上的可用显示时序，以及长时间漏帧后跳过过期采样。

```powershell
./gradlew.bat :douyin-module:testDebugUnitTest :runtime:testAndroidHostTest :runtime:assemble :sample:assembleDebug :douyin-module:assembleDebug --offline --no-configuration-cache --console=plain --max-workers=2 '-Pkotlin.compiler.execution.strategy=in-process'
```

## 实机待核对

- 动态视频上分别长按、左右拖动、松手、取消和迅速再次按下，观察底栏背景与透镜。
- 对照浅色和深色视频，核对自动、浅色、深色三档和评论区文字可读性。
- 使用 60、90、120 Hz 档位时核对目标、实际背景采样率及底栏动画。以抖音进程中的诊断数值为准。
