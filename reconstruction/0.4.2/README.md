# SleepyLiquid 0.4.2 APK 重建源码

本目录由已发布的 SleepyLiquid 0.4.2 APK 使用 APKTool 3.0.3 解码生成，包含 smali、资源、assets 与原始 APK 元数据。它是可构建的 APK 重建，不是原始 Kotlin 源码快照。

基线包为 `io.github.cold577.sleepyliquid`，版本 `0.4.2`，`versionCode 116`，`minSdk 33`，`targetSdk 35`。基线 SHA-256 为 `645B72EE82973C7993A3FCCD188642A3D605F8161D05B47A256BF17D6EE4C1C6`。

使用 JDK 17 与 [APKTool 3.0.3](https://github.com/iBotPeaches/Apktool/releases/tag/v3.0.3) 在仓库根目录运行以下命令。

```sh
java -jar /path/to/apktool_3.0.3.jar b reconstruction/0.4.2 -o SleepyLiquid-0.4.2-rebuilt-unsigned.apk
```

Windows 上检出较长的 smali 路径前，可为 Git 启用 `core.longpaths`。

重建 APK 未签名。原始发布签名密钥不包含在仓库中，因此重建包不能覆盖安装到使用原始发布签名的应用上。基线 APK 本身未放入此源码目录。

JADX 反编译输出有 44 个方法恢复失败，未作为源码提交。仓库根目录的 Gradle Kotlin 工程仍是 0.3.90 / code104。此目录是 0.4.2 的独立基线重建。

此提交只完成基线源码重建。handoff 中另列的界面和滚动性能改动尚未应用。
