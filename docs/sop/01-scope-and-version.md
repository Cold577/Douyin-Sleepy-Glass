# SOP 01：任务范围与版本确认

## 目的

开始改代码或打包前确认目标产物对应的源码、版本号与宿主范围，保证交付来自当前 Kotlin/Gradle 工程。

## 步骤

1. 在仓库根目录检查 `git status --short --branch`、`git log -1 --oneline` 和 `git diff --stat`。记录现有修改与未跟踪文件，后续只处理本次授权范围内的文件。
2. 确认本次使用根目录 Kotlin/Gradle 工程。当前源码版本为 `0.5.0.36`、`versionCode 197`。版本配置位于 `douyin-module/build.gradle.kts`，Release 包身份断言由 `scripts/build-release.ps1` 从 Gradle 配置读取。
3. 每次制作新的对外交付更新包时，递增版本名末段小版本号和 `versionCode`，两者都必须高于上一个已交付版本。不得将同一版本身份用于包含新源码的更新包。仅对完全相同源码重新构建且不作为新更新交付时，沿用原版本身份。
4. 写明本次目标版本名、versionCode、applicationId、宿主应用包名和版本、功能范围及验收场景。抖音标准版目前的作用域为 `com.ss.android.ugc.aweme`。其他包名或渠道包需要单独的兼容证据。
5. 确认版本配置、Release 身份断言和实际目标一致。不要只改版本字符串来声称恢复了未包含在当前源码中的实现。

## 完成条件

任务记录已列明源码基线、目标包身份、宿主版本和验收方式。未提交改动已识别且没有被误纳入工作范围。
