# Sleepy 玻璃验证页

版本 0.2.0。Android 13 / API 33 起。包名：`io.github.kerry1020.sleepyrenderprobe`。

此应用使用 Compose 自绘背景和 Sleepy runtime，不包含抖音 Hook。它验证独立库的官方 Kyant 后端路径；结果不代表 Sleepy App 定制后端或抖音的视频采样路径通过。

## 使用

1. 默认背景静止。先观察固定区域，再切换“玻璃：开／关”，比较相同位置的细纹、色块边界和边缘高光。
2. 轮换四种背景和浅深主题，分别观察 Regular 和 Pill。Pill 涉及独立雾化输入预处理。
3. 播放背景，观察区域内外是否同时更新；暂停后可重复同一帧的开关对照。“复位背景”停止动画并恢复原位置。
4. 记录 `GlassProbe` 与 `LiquidGlassEffect` 日志。平台支持 RuntimeShader 不代表 shader 本次没有降级；画面与日志都需要检查。

动画仅在 Activity STARTED 且用户选择播放时提交 frame callback。Canvas 在独立 graphicsLayer 中；`notifyBackdropDraw` 在 source 完成录制后通知，消费者只订阅。没有全屏截图轮询。

## 构建

在项目根目录设置 Java 17 的 JAVA_HOME 和 Android SDK 37 的 ANDROID_HOME，然后运行：

```powershell
.\gradlew.bat :render-probe:assembleDebug --console=plain
```

输出：`render-probe/build/outputs/apk/debug/render-probe-debug.apk`。2026-11-15 已完成该版本构建；尚未安装到用户手机，没有实机渲染或流畅度结论。

## 依据

源码固定于 Sleepy PR #427 head `95701c7dad24e23ffd5207c1ee6d99019df76329` 的 runtime 与独立库 backend。具体 API 参见 `BackdropContentSignal.kt`、`LayerBackdropModifier.kt`、`LiquidGlassEffect.kt` 与 `LiquidGlassStyle.kt`；未修改这些实现。
