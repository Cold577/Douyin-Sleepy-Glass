# SleepyLiquid 项目 SOP

本目录记录从需求确认到源码发布的可重复流程。所有开发与 Release 构建流程以根目录 Kotlin/Gradle 工程为准，并将实际命令、版本与验证结果写入本次记录。

## 工作流

1. [任务范围与版本确认](01-scope-and-version.md)
2. [功能实现与代码变更](02-implementation.md)
3. [编译、测试与设备验证](03-validation.md)
4. [Gradle Release 构建](04-release-build.md)
5. [APK 验收与交付](05-apk-acceptance.md)
6. [源码提交与远端发布](06-source-publication.md)

## 当前项目基线

- 根目录 Kotlin/Gradle 工程当前为 `0.5.0.38`、`versionCode 199`，包名为 `io.github.cold577.sleepyliquid`，使用现代 libxposed API 102。
- Release 脚本当前从 Gradle 配置读取 `0.5.0.38` 和 `199` 作为包身份断言。版本更新时必须同步 Gradle 配置并验证输出包身份。

## 变更记录

功能与性能验证写入 `VALIDATION.md` 或对应的 `douyin-module/docs/` 记录。记录实际构建版本、设备与宿主版本、测试场景、APK SHA-256，以及尚未执行或未通过的检查。不得将编译通过写成设备验证通过。
