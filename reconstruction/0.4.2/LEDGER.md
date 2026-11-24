# 0.4.2 Reconstruction Ledger

| Stage | Assertion | Command or evidence | Expected | Actual | Result |
| --- | --- | --- | --- | --- | --- |
| P0 | Baseline identity | SHA-256 of supplied APK | `645B72EE82973C7993A3FCCD188642A3D605F8161D05B47A256BF17D6EE4C1C6` | Exact match | PASS |
| P0 | APK signature | `apksigner verify --print-certs` | Valid signature | Certificate SHA-256 `44502dd8dd59ff9b940775ee72806af578430b9d3a520d2e2c3dfb0d9e21ee96` | PASS |
| P1 | Static package inventory | JADX headless package inspection | Package and version available | `io.github.cold577.sleepyliquid`, `0.4.2`, code `116`, 7,715 classes | PASS |
| P1 | Java decompilation | JADX CLI 1.5.1 | Record partial failures | 8,335 Java files emitted; 44 errors reported | PARTIAL |
| P1 | Buildable reconstruction | APKTool 3.0.3 decode | Manifest, three smali roots, resources available | 17,528 decoded files copied, excluding generated `build/` | PASS |
| P4 | Clean-clone build | APKTool 3.0.3 from published commit `0f8c85f8931592d1a20cd584b3ea76eb3370042f` | APK builds from committed source | Two outputs, each 26,722,390 bytes; SHA-256 `0499F065AEFE03046099A1937C6535C7E6BF65DA1A581813434D773605DC9977` and `EAD0538D532A6C05566DC8E4672CBF017466487A9310D5F1D4A1C50A73CB13C4`; all 152 ZIP entry payloads match | PASS |
| P4 | APK container | JDK `jar tf` | ZIP entries readable | Exit code `0`; `classes.dex`, `classes2.dex`, `classes3.dex` present | PASS |
| P4 | Embedded app metadata | SHA-256 of `META-INF/com/android/build/gradle/app-metadata.properties` | Rebuilt file matches baseline APK | Baseline and rebuilt SHA-256 `4FBA9DFD465556C229688A6273A575C63DABEE0FCC9C76DEC5958EBD096964C2` | PASS |
| P4 | Package metadata | Android SDK 37 `aapt dump badging` | Baseline package metadata preserved | Package `io.github.cold577.sleepyliquid`, version `0.4.2`, code `116`, min SDK `33`, target SDK `35` | PASS |
| P4 | Signature parity | `apksigner` | Release certificate retained | Rebuilt output is unsigned; release key unavailable | NOT RUN |
| P5-P6 | Device install and runtime | Not requested; no device evidence supplied | N/A | Not run | NOT RUN |

The APKTool output is a reconstruction from the shipped APK. It does not recover the original Kotlin source or establish runtime behavior. APKTool writes current ZIP-entry timestamps, so complete APK SHA-256 values can vary between builds even when entry payloads match.
