# SOP 05：APK 验收与交付

## 目的

确认 Release APK 的身份、签名、LSPosed 元数据和 ABI 与目标版本一致，再提供可追溯的交付物。

## 验收步骤

1. 确认 APK 路径、大小和 SHA-256。与目标 versionName、versionCode 和 applicationId 对照。
2. 确认 `scripts/build-release.ps1` 自动验证通过，并完成人工元数据核对。
   - APK zipalign 检查通过。
   - APK Signature Scheme v2 验证通过，证书 SHA-256 与脚本固定值一致。
   - 包名、`versionName` 和 `versionCode` 与脚本断言一致。
   - 三个 LSPosed 元数据文件 `META-INF/xposed/module.prop`、`java_init.list` 和 `scope.list` 均存在。打开 `scope.list` 确认其中只有 `com.ss.android.ugc.aweme`。
   - APK 中有 `arm64-v8a` 库，且没有 `armeabi-v7a`、`x86` 或 `x86_64` 库。
   - Release Manifest 不含 ProfileInstaller 接收器，权限符合脚本检查。
3. 检查脚本生成的 `.resources-removed.txt`。该清单来自 R8 的 `resources.txt`，只记录构建工具判定不可达的资源。
4. 若需要设备验收，先确认设备安装环境和签名连续性，再按 [验证 SOP](03-validation.md) 执行。保存安装与运行证据。
5. 交付时提供 APK 路径、版本、SHA-256、大小和自动化或设备验收状态。将设备日志和私有诊断资料单独保管。

## 完成条件

产物身份与请求一致，构建脚本全部断言通过，哈希已记录。尚未进行的设备验证清楚标记为待验证。
