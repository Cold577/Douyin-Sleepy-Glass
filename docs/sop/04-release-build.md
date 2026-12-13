# SOP 04：Gradle Release 构建

## 构建前检查

1. 确认需求对应的源码线、版本名与 versionCode，并完成 [验证 SOP](03-validation.md) 中适用的检查。新的对外交付更新包必须递增版本名末段小版本号和 `versionCode`，且不得复用已交付过的版本身份。
2. 检查 `douyin-module/build.gradle.kts` 中的包名、版本、API、ABI、Release 混淆和资源瘦身配置。
3. 将 `douyin-module/build.gradle.kts` 中的版本名与 `versionCode` 更新为本次目标值。`scripts/build-release.ps1` 从 Gradle 配置读取包身份断言。当前源码版本为 `0.5.0.38`、`199`。构建后确认 APK 实际包身份与 Gradle 配置完全一致。
4. 使用 JDK 17、Android SDK 37 和 Android Build Tools。签名材料保存在仓库外。不要把密码、密钥或签名文件写入脚本、日志或 Git。
5. 当前 Gradle 签名配置的 key alias 固定为 `sleepyliquid`。运行脚本时让 `SLEEPYLIQUID_SIGNING_ALIAS` 与该值一致。
6. 确认根目录 `gradle.properties` 保留 `glasmio.sfcompose.sourceRoots` 精选源码目录。缺失该配置时 Glasmio 图标任务会打包完整 SF Symbols 目录，APK 体积会从约 6MB 膨胀到约 80MB。新增图标后需确认该图标落在已列出的源码目录内，否则补充目录并重新构建。

## 构建步骤

Release 配置、受保护的密码输入和工具路径示例见 [`docs/release-build.md`](../release-build.md)。配置环境后从仓库根目录执行：

```powershell
./scripts/build-release.ps1 -OutputPath ./outputs/SleepyLiquid-release.apk
```

脚本会离线执行 `:douyin-module:assembleRelease`，再进行 zipalign、APK V2 签名和验证。输出目录同时包含 R8 未达资源清单 `<apk-name>.resources-removed.txt`。

## 完成条件

构建脚本退出码为 0，APK 与资源清单均存在，且 [APK 验收 SOP](05-apk-acceptance.md) 中的产物核验全部通过。保存 APK 的 SHA-256 与文件大小。
