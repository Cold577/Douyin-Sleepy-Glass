param(
    [string]$OutputPath = (Join-Path $PSScriptRoot '..\outputs\SleepyLiquid-release.apk')
)

$ErrorActionPreference = 'Stop'
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$outputFullPath = [IO.Path]::GetFullPath($OutputPath)
$removedResourcesReport = [IO.Path]::ChangeExtension($outputFullPath, '.resources-removed.txt')
$buildTools = $env:ANDROID_BUILD_TOOLS
$signingStore = $env:SLEEPYLIQUID_SIGNING_STORE
$signingAlias = if ($env:SLEEPYLIQUID_SIGNING_ALIAS) { $env:SLEEPYLIQUID_SIGNING_ALIAS } else { 'sleepyliquid' }

if (-not $env:SLEEPYLIQUID_SIGNING_PASSWORD) { throw 'Set SLEEPYLIQUID_SIGNING_PASSWORD.' }
if (-not $env:SLEEPYLIQUID_SIGNING_KEY_PASSWORD) { $env:SLEEPYLIQUID_SIGNING_KEY_PASSWORD = $env:SLEEPYLIQUID_SIGNING_PASSWORD }
if (-not $signingStore -or -not (Test-Path -LiteralPath $signingStore -PathType Leaf)) { throw 'Set SLEEPYLIQUID_SIGNING_STORE to the release keystore.' }
if (-not $buildTools -or -not (Test-Path (Join-Path $buildTools 'zipalign.exe')) -or -not (Test-Path (Join-Path $buildTools 'apksigner.bat')) -or -not (Test-Path (Join-Path $buildTools 'aapt.exe'))) { throw 'Set ANDROID_BUILD_TOOLS to an Android build-tools directory.' }

New-Item -ItemType Directory -Force -Path (Split-Path -Parent $outputFullPath) | Out-Null
Remove-Item -LiteralPath $outputFullPath, $removedResourcesReport -Force -ErrorAction SilentlyContinue

& .\gradlew.bat :douyin-module:assembleRelease --no-configuration-cache --console=plain -x :douyin-module:lintVitalRelease
if ($LASTEXITCODE -ne 0) { throw "Gradle Release build failed with exit code $LASTEXITCODE." }

$builtApk = Join-Path $repoRoot 'douyin-module\build\outputs\apk\release\douyin-module-release.apk'
if (-not (Test-Path -LiteralPath $builtApk -PathType Leaf)) { throw 'Gradle did not produce the expected Release APK.' }

$zipalign = Join-Path $buildTools 'zipalign.exe'
$alignedApk = Join-Path ([IO.Path]::GetDirectoryName($outputFullPath)) 'aligned-release.apk'
& $zipalign -P 16 -f 4 $builtApk $alignedApk
if ($LASTEXITCODE -ne 0) { throw "zipalign failed with exit code $LASTEXITCODE." }

$apksigner = Join-Path $buildTools 'apksigner.bat'
& $apksigner sign --ks $signingStore --ks-key-alias $signingAlias --ks-pass env:SLEEPYLIQUID_SIGNING_PASSWORD --key-pass env:SLEEPYLIQUID_SIGNING_KEY_PASSWORD --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled false --out $outputFullPath $alignedApk
if ($LASTEXITCODE -ne 0) { throw "apksigner failed with exit code $LASTEXITCODE." }
Remove-Item -LiteralPath $alignedApk -Force -ErrorAction SilentlyContinue

& $zipalign -P 16 -c 4 $outputFullPath
if ($LASTEXITCODE -ne 0) { throw 'Release APK is not zipaligned.' }

$signatureText = (& $apksigner verify --verbose --print-certs $outputFullPath 2>&1) -join "`n"
if ($LASTEXITCODE -ne 0 -or $signatureText -notmatch 'Verified using v2 scheme \(APK Signature Scheme v2\): true' -or $signatureText -notmatch '(?m)^(?:V2 Signer: certificate|Signer #1 certificate) SHA-256 digest: 44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96$') { throw 'Release APK V2 signature verification failed.' }

$aapt = Join-Path $buildTools 'aapt.exe'
$badgingText = (& $aapt dump badging $outputFullPath 2>&1) -join "`n"
$expectedIdentity = Get-Content -LiteralPath (Join-Path $repoRoot 'douyin-module\build.gradle.kts') -Raw |
    Select-String -Pattern "versionCode\s*=\s*(\d+).*?versionName\s*=\s*`"([^`"]+)`"" -CaseSensitive |
    Select-Object -First 1
if (-not $expectedIdentity -or -not $expectedIdentity.Matches.Success) { throw 'Release identity is missing from build.gradle.kts.' }
$expectedVersionCode = $expectedIdentity.Matches.Groups[1].Value
$expectedVersionName = $expectedIdentity.Matches.Groups[2].Value
if ($LASTEXITCODE -ne 0 -or $badgingText -notmatch "package: name='io\.github\.cold577\.sleepyliquid' versionCode='$expectedVersionCode' versionName='$([regex]::Escape($expectedVersionName))'") { throw 'Release APK package identity verification failed.' }

$jar = Join-Path $env:JAVA_HOME 'bin\jar.exe'
if (-not (Test-Path -LiteralPath $jar -PathType Leaf)) { throw 'JAVA_HOME does not contain bin\jar.exe.' }
$entries = & $jar tf $outputFullPath
if ($entries -notcontains 'META-INF/xposed/module.prop' -or $entries -notcontains 'META-INF/xposed/java_init.list' -or $entries -notcontains 'META-INF/xposed/scope.list') { throw 'LSPosed metadata files are missing.' }
if (($entries | Where-Object { $_ -match '^lib/(armeabi-v7a|x86|x86_64)/' }).Count -gt 0) { throw 'Release APK contains a non-arm64 native library.' }
if (($entries | Where-Object { $_ -match '^lib/arm64-v8a/' }).Count -eq 0) { throw 'Release APK is missing the required arm64-v8a native library.' }
$manifestDump = (& $aapt dump xmltree $outputFullPath AndroidManifest.xml 2>&1) -join "`n"
if ($LASTEXITCODE -ne 0 -or $manifestDump -match 'androidx\.profileinstaller\.ProfileInstallReceiver') { throw 'Debug-oriented ProfileInstaller receiver is present in the Release manifest.' }
$permissionsText = (& $aapt dump permissions $outputFullPath 2>&1) -join "`n"
if ($LASTEXITCODE -ne 0 -or $permissionsText -notmatch "uses-permission: name='io\.github\.cold577\.sleepyliquid\.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION'" -or $permissionsText -match "uses-permission: name='(?!io\.github\.cold577\.sleepyliquid\.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION)[^']+'") { throw 'Unexpected permission is present in the Release manifest.' }

$resourceReport = Join-Path $repoRoot 'douyin-module\build\outputs\mapping\release\resources.txt'
if (-not (Test-Path -LiteralPath $resourceReport -PathType Leaf)) { throw 'R8 resource shrink report is missing.' }
$removed = Get-Content -LiteralPath $resourceReport | Where-Object { $_ -match ' is not reachable\.$' }
Set-Content -LiteralPath $removedResourcesReport -Value $removed -Encoding utf8

Get-FileHash -LiteralPath $outputFullPath -Algorithm SHA256
Get-Item -LiteralPath $outputFullPath | Select-Object FullName,Length
Get-Item -LiteralPath $removedResourcesReport | Select-Object FullName,Length



