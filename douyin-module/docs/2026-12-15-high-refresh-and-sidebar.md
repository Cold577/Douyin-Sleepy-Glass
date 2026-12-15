# 0.5.0.40 高刷、底栏与右侧控件验证

构建日期为 2026-12-15。包名为 `io.github.cold577.sleepyliquid`，版本号为 `0.5.0.40`，`versionCode` 为 `201`。

## 自动化检查

使用 JDK 21、Android SDK 37.1、Gradle 9.8.2 执行以下命令，退出码为 0。

```powershell
./gradlew.bat :douyin-module:testDebugUnitTest :runtime:testAndroidHostTest :runtime:assemble :sample:assembleDebug :douyin-module:assembleDebug --offline --no-configuration-cache --console=plain --max-workers=2 '-Pkotlin.compiler.execution.strategy=in-process'
```

- 模块 35 项、运行库 38 项测试通过，失败、错误与跳过均为 0。
- 定向测试覆盖刷新档位、低刷投票与四个图标的统一尺寸、计数间距和原生回退。
- 运行库、演示应用和模块 Debug 构建通过。

## Release APK

- `scripts/build-release.ps1` 完成 `assembleRelease`、R8 混淆和资源缩减，按脚本配置跳过 `lintVitalRelease`。
- `SleepyLiquid-0.5.0.40.apk` 大小为 6,405,948 字节。SHA-256 为 `A43FDAA1E6104D3223D0C523C68539A16D7971E8F5C39B4323704F7FC8A6DFA7`。
- 16 KB 对齐、V2 签名、证书指纹、包身份、arm64-v8a、权限与 LSPosed 元数据校验通过。`scope.list` 只有 `com.ss.android.ugc.aweme`。

## 待实机核对

- 检查抖音 41.3.0 / 410301 的连续刷视频、底栏反复切换、评论和弹窗打开后窗口显示的实际刷新率。
- 检查底栏的跟手、回弹、松手后的玻璃背景更新，以及中途取消手势时原生选中项与透镜是否对齐。
- 检查右侧四个控件在浅色和深色视频上是否可见、收藏星是否等大，并检查原生计数、点赞和收藏状态。
