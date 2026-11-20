# SleepyLiquid 0.3.81: live preview and supported builds

## Observations

- On the connected RMX6688, Douyin 41.2.0 / 410201 loaded module 0.3.80 / 94 in main process 24354. The live-preview `SurfaceRenderView` was matched to the `X.0CTX` player. `live-client-main` repeatedly returned `PixelCopy.ERROR_SOURCE_NO_DATA` (`3`); one isolated 10 s window reported `completedSamples=20` and `unavailableReads=20`.
- Static inspection of the supplied APK, using the reduced analysis APK with SHA-256 `fa5ea2a430219d1c3653508d9c8faf67c2c015c510623f4c0ce82a3bfef8ea14`, showed `X.0CTX.getBitmap()` delegates to `VeLivePlayer.snapshot`. Evidence ID: `ev_c01766e4dfe34fae4cd1a87650b240fdd4d467c0d4590afcddf0dfc5a2055246`.

## Changes and acceptance

- Added the observed live-preview engine to the existing background snapshot path. Results are discarded if the originating client or player changed. Only source-no-data and timeout copy errors can trigger the snapshot fallback.
- Home and About now share the same list of adapted ordinary Douyin builds: 41.0.0 / 410000, 41.1.0 / 410101, 41.2.0 / 410201. Device attachment and scenario verification remain separate. Lite is out of scope.
- Release compilation and packaging passed. APK signature matches 0.3.80, archive entries are readable, and the three Xposed metadata entries use LF. Device installation reported version 0.3.81 / 95 and verified the installed APK SHA-256 `91E0A51A9D1398CD04B0EAAE644A925288A4A870E558363FC2229F647C66EF35`.
- The host stayed on PID 24354 immediately after installation. Acceptance requires a fresh host process logging `module=0.3.81/95`, `live player frame fallback active engine=X.0CTX` and successful live-frame samples. Visible glass quality remains a separate user check.
