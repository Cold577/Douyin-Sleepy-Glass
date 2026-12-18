# LSPosed Release Build

This repository contains two build lines. The root Kotlin project uses modern libxposed API 102 and the pinned Glasmio 0.1.7 composite build. Read the current APK version from `douyin-module/build.gradle.kts`. The `reconstruction/0.4.2` tree is a separate APKTool reconstruction of `0.4.2` / code `116` and uses its own build instructions.

## Gradle configuration

`douyin-module/build.gradle.kts` enables `isMinifyEnabled = true`, `isShrinkResources = true`, the optimized Android R8 defaults, and the local ProGuard rules. The application ABI filter is `arm64-v8a`. Release builds are not debuggable. The Android Gradle Plugin runs `stripReleaseDebugSymbols` for packaged native libraries.

## Manifest and LSPosed metadata

The app requests no runtime or network permissions. AndroidX contributes a package-scoped dynamic receiver permission during manifest merging. The app removes the optional `ProfileInstallReceiver` from the final manifest.

Modern libxposed API 102 discovers the module through `META-INF/xposed/module.prop`, `java_init.list`, and `scope.list`. The entry list names `io.github.cold577.sleepydouyin.DouyinModule`, and scope contains only `com.ss.android.ugc.aweme`. The module extends `XposedModule` and gates setup on the exact host package and first-package callback. This is the API 102 entry path used by the current project.

## Core and shrinking rules

Release logging routes diagnostic detail through `BuildConfig.DEBUG`, which R8 can remove from the Release variant. The ProGuard rules retain the public Xposed module constructor and adapt the class name inside `java_init.list` when obfuscation changes it. Activity lifecycle, player dispatcher, and chat lifecycle hook registrations remain in place. Release removes diagnostic logging and its event counter only. Other code and resources remain eligible for shrinking.

The launcher/settings activity, settings providers, diagnostics FileProvider, and Compose UI are runtime features of this module. They are retained. There is no test Activity or debug build component in the Release APK.

## Build command

In PowerShell, configure the JDK, SDK, build-tools, and external signing key. Read the password interactively so it is not stored in shell history.

```powershell
$env:JAVA_HOME = 'C:\Android\jdk-17'
$env:ANDROID_HOME = 'C:\Android\Sdk'
$env:ANDROID_BUILD_TOOLS = 'C:\Android\Sdk\build-tools\37.0.0'
$env:SLEEPYLIQUID_SIGNING_STORE = 'C:\keys\sleepyliquid-release.p12'
$env:SLEEPYLIQUID_SIGNING_ALIAS = 'sleepyliquid'
$securePassword = Read-Host 'Signing password' -AsSecureString
$passwordPointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($securePassword)
try {
    $env:SLEEPYLIQUID_SIGNING_PASSWORD = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($passwordPointer)
    $env:SLEEPYLIQUID_SIGNING_KEY_PASSWORD = $env:SLEEPYLIQUID_SIGNING_PASSWORD
    ./scripts/build-release.ps1 -OutputPath ./outputs/SleepyLiquid-release.apk
} finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($passwordPointer)
    Remove-Item Env:SLEEPYLIQUID_SIGNING_PASSWORD,Env:SLEEPYLIQUID_SIGNING_KEY_PASSWORD
}
```

The build script runs `:douyin-module:assembleRelease`, aligns the APK, signs it with V2, verifies the release certificate and package identity, verifies the LSPosed metadata and native ABI layout, and writes the SHA-256. It also exports R8's unreachable-resource report beside the APK as `<apk-name>.resources-removed.txt`.

## Removed resources

The unreferenced source vector `douyin-module/src/main/res/drawable/ic_sleepydyyt.xml` was removed after the R8 report marked it unreachable. The app icon PNGs were replaced with WebP versions. The checked build's R8 report listed 335 unreachable resource entries, including transitive AndroidX and Material resources. For each build, the generated resource report lists every resource R8 determines unreachable.
