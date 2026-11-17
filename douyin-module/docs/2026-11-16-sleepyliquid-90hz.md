# SleepyLiquid 0.3.53 / code66

## Requested scope

- Try a 90Hz glass update target for fast feed swipes.
- Make the avatar at the former publish-button position circular.
- Repair intermittent home-feed shortcut forwarding.
- Refine the profile-page bottom layout and footer clearance.
- Rename the app and installed package to SleepyLiquid / `io.github.cold577.sleepyliquid`.

## Implementation

- VideoSampler uses an 11.11ms target interval on Choreographer. Existing producer identity checks, two pending reads, and one retained completed frame remain in place. Capture ticks and producer publications are reported separately.
- Module Compose views request 90Hz on API35+. Host and settings windows request a supported 90Hz display mode at the current resolution. No system-wide refresh preference or video playback speed is changed. The original window preference is restored when the adapter/activity is destroyed.
- Accessory actions render as independent circular Sleepy glass surfaces, with a 10dp gap between groups and the existing spring press motion.
- Native shortcuts inspect the current visible pager item at tap time. They no longer retain a scanned video holder or permanently cache a missing target. One animation-frame retry covers a native holder being rebound. Shortcut presentation changes refresh the binding immediately. Shortcuts are limited to the native home destination.
- The exact profile RecyclerView contract gets bottom scroll padding for the native navigation area, floating Dock, and a 12dp gap. No player/comment geometry is changed.
- The installed applicationId and provider authority use the new package. Internal Kotlin namespace and Xposed entry class remain stable. Resource loading and provider lookup use BuildConfig.APPLICATION_ID.

## Device migration

The old appearance preferences and private avatar were backed up to `outputs/sleepyglass-before-rename.tgz` before installation. They were restored to the new app's private directory with the new UID and SELinux category. The old package was no longer installed by the time of verification. The user confirmed enabling the new module in LSPosed.

Before provider/runtime updates, restored preference SHA256:
`12a77eea4c6aaa45a6e15116f092748f5b6ce8e0f6dc738c8ebb4fe246adf322`

Restored avatar SHA256:
`0655d960b7714d1cded8aa01cb8fbe58c72f22f6b00e2a6a5c467e46f54f0e82`

## Build and verification

- `:douyin-module:assembleDebug --offline --no-configuration-cache --console=plain`: BUILD SUCCESSFUL, 20 seconds.
- Manifest inspection: SleepyLiquid, `io.github.cold577.sleepyliquid`, 0.3.53-adapter/code66.
- APK SHA256: `eebe5deed66b4c22acbfae91d8f0d45a68d3a5ae646d8ecb0cf8525fd792a3ca`.
- Installed base.apk SHA256 equals the delivered APK.
- Signing certificate SHA256 unchanged: `9f498710716b1b47be509a80b24404f4c5ea08a3dd327a4607e4b6afac000f0c`.
- Three Xposed metadata entries contain no CR bytes.
- APK installed on RMX6688 and copied to `/sdcard/Download/SleepyLiquid-0.3.53-debug.apk`.
- Fresh host runtime reports 0.3.53-adapter; screenshots show the circular avatar separated from the shortcut. Restored hidden entries, custom color, artwork revision, and shortcut preference were readable from the new package.
- No automated tests were added or run.

## Limits

The observed display policy still capped the host at 60Hz despite the 90Hz requests. Do not claim 90 displayed FPS. Capture Hz, publication Hz, changed-input Hz, display mode, and frame durations measure different things. Rare shortcut failures and profile-footer behavior require focused interaction verification; screenshots alone cannot prove them fixed.
