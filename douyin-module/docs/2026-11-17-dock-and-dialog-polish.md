# SleepyLiquid 0.3.56 / code69

## Changes

- Dock drag follow spring is firmer, so the lens tracks the finger while keeping a soft arrival.
- Host panes sample their backdrop in auto mode and switch glass text between light and dark with hysteresis.
- All current module dialogs use one Sleepy glass dialog shell.
- Channel order pages support long-press drag handles; restoring the original order stays at the bottom.
- Auto color mode is marked as the recommended setting.

## Verification

- Build: `:douyin-module:assembleDebug --offline --no-configuration-cache --console=plain` succeeded.
- APK SHA-256: `f70323ccf0d0bf10c860e439079a3e4be0255562a0024490e25fefb850af0fd6`.
- Signature certificate SHA-256 matches 0.3.55.
- APK installed on RMX6688 and copied to `/sdcard/Download/SleepyLiquid-0.3.56-debug.apk`.
- No automated tests were run; on-device drag feel and appearance changes still need user review.

## Follow-up audit (0.3.57 work)

The 0.3.56 statement that all module dialogs shared the glass shell was incorrect: numeric input still invoked Material AlertDialog. The drag page did not yet animate row placement, and the slider remained mostly Material. Those controls are replaced in 0.3.57. The shared Dock spring is restored to Sleepy coefficients; background-copy queue latency is handled in the host sampler. Refer to the 0.3.57 verification record for measured coverage.
