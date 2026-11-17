# Feed Dock transparency and comment return

## 0.3.48 / code 61

Retain the established feed viewport during the host's comment open/close animation. The presentation gate hides the glass and freezes feed layout mutations; it no longer restores pager rules while the comment sheet is visible. The host continues to own the comment transform. Full restoration remains limited to feature disable and adapter teardown.

Installed and loaded on the connected phone. User confirmed the comment-return issue was resolved. A photo comment-return capture compared the central content region after approximately 400ms and 1600ms: 24,525 sampled pixels, none with summed RGB change above 6. This is one scene's settled-layout evidence, not a full animation/performance test.

## 0.3.49 / code 62

The host bottom Dock and its accessory group share a lighter Sleepy Pill profile: tint alpha .08 dark / .14 light, blur 3, haze .24, haze blur 8, neutral contrast and brightness. The host navigation selection uses a translucent .12 foreground fill instead of the opaque secondary container. The main Dock receives the same explicit material as its accessories, avoiding the default .72/.88 backing fallback.

The icon-only host destinations use 20dp icons; icon-and-label mode uses 19dp. Accessory icons are capped at 21dp, with 48dp action cells. The main Dock's maximum destination extent is 74dp; the shared app Dock keeps its existing default. Existing configured height and destination callbacks are retained.

Validation: offline `:douyin-module:assembleDebug --no-configuration-cache --console=plain` succeeded; `git diff --check` passed; Impeccable's mechanical detector reported no findings. No test suite was added or run. Device disconnected before installation; visual acceptance of this material remains pending.

APK: `SleepyDYYT-0.3.49-debug.apk`, SHA-256 `482f42b2b0a99a23480305cacf0c19f3e50829eaca924e5f793829864b07c23b`.

## 0.3.50 / code 63

The menu, channel group and search now receive the same PaneAppearance instance. Its media fallback is disabled for this top group: native channel foreground supplies the appearance rather than three independently sampled video crops. All three parts use hostTopGlassStyle (Sleepy Pill), replacing the side buttons' separate Regular profile. Native side icons follow that same appearance before drawing, including the explicit light/dark material override; their original filters are restored on teardown.

Side glyph alignment measures the drawable's alpha centroid once per drawable/bounds and maps it through the ImageView matrix, padding and host transforms into the corresponding circle center. Cached measurements avoid per-frame bitmap work; original glyph translations and scale are restored on teardown. The native parent touch targets retain their existing placement.

Includes the 0.3.49 bottom material and sizing changes. Offline assembleDebug succeeded; git diff --check passed; the scoped Impeccable detector reported no findings. No test suite was added or run. ADB has no connected device, so installation and visual confirmation of both top themes and optical centering remain pending.

APK: `SleepyDYYT-0.3.50-debug.apk`, SHA-256 `e8f656dd700e6787de364b6bb5be392166e3605c9af9a2e9dc39d45e6db5e588`.

### Device follow-up

Installed 0.3.50 on RMX6688 (`C6HMSCOBZPMZPBEY`) and copied the APK to Download. The installed base.apk SHA-256 equals the delivered APK; package manager reports versionCode 63, and the fresh host runtime reports 0.3.50-adapter. All three top parts are visible with material=dark, and top/bottom bindings report state=dock. The captured host log contains no FATAL EXCEPTION or discover failed entries. This covers the captured session only.

The clean screenshot shows white side icons and channel text together, with the menu/search glyphs centered in their circles. Light-scene inversion has not been visually confirmed. The screenshot's lower native scene is black, so it cannot establish the Dock's transparency over a detailed background. Evidence in workspace outputs: `sleepy350-home-clean.png`, `sleepy350-runtime.json`, `sleepy350-device-verification.json`, `sleepy350-host-logcat.txt`.
