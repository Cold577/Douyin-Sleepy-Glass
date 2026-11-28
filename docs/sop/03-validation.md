# SOP 03：编译、测试与设备验证

## 目的

分别验证可编译性、自动化测试和真实设备上的 LSPosed 行为，并记录每一类证据。

## 自动化验证

在仓库根目录使用 JDK 17 和已配置的 Android SDK 运行项目贡献指南中的检查，并编译模块调试变体。

```powershell
./gradlew.bat :runtime:assemble :runtime:testAndroidHostTest :sample:assembleDebug :douyin-module:assembleDebug --console=plain
```

保存完整命令与退出码。失败时记录首个根因和受影响任务，不把部分任务成功描述为整套验证通过。

## 设备验证

1. 记录设备型号、Android 版本、LSPosed 版本、抖音包名和版本、SleepyLiquid APK 版本与签名状态。
2. 在 LSPosed 中启用模块，并将作用域设为 `com.ss.android.ugc.aweme`。安装后按 LSPosed 要求重启抖音进程。
3. 按功能需求逐项检查正常路径、关闭或恢复路径、前后台切换和相关页面切换。涉及触控的变更同时检查原生点击是否仍然可用。
4. 发生闪退或异常时，保存对应时间段的崩溃堆栈或诊断导出，并记录复现步骤。不要用 APK 成功安装替代运行验证。
5. 对帧率、耗电、内存或长期稳定性，只在执行了相应测量后报告数值或结论。渲染调度频率不等于屏幕实际帧率。

## 验收记录

将结果写入 `VALIDATION.md` 或功能对应的 `douyin-module/docs/` 记录。列出版本和设备、测试场景、结果、证据文件位置及未完成项。分别标记自动化验证与人工设备验证。
