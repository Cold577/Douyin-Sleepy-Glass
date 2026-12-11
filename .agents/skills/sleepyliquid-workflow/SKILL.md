---
name: sleepyliquid-workflow
description: Use when changing, validating, building, packaging, or publishing the SleepyLiquid 0.3.90 code 104 Kotlin/Gradle project. Routes work through the repository SOPs.
---

# SleepyLiquid Repository Workflow

Use this skill for repository work that changes project code or documentation, verifies Douyin integration, builds an APK, or publishes source.

## Confirm the project baseline

Read `docs/sop/README.md` and `docs/sop/01-scope-and-version.md` first. The project baseline is `0.5.0.30` / code `191` using libxposed API 102. Confirm the requested version against `douyin-module/build.gradle.kts` and the Release identity assertion in `scripts/build-release.ps1`.

For every new externally delivered update APK, increment the final version-name component and `versionCode` beyond the last delivered build. Never reuse a version identity for changed source. Keep the Gradle version and Release script assertion synchronized, then verify the built APK identity.

Check the working tree before edits and preserve unrelated user changes. Read `CONTRIBUTING.md` and the relevant module documentation before changing behavior.

## Route by task

- Feature implementation or host adaptation: follow `docs/sop/02-implementation.md`, then `docs/sop/03-validation.md`.
- Automated or device verification: follow `docs/sop/03-validation.md` and record outcomes in `VALIDATION.md` or the relevant module record.
- Root Gradle Release APK: follow `docs/sop/04-release-build.md` and `docs/sop/05-apk-acceptance.md`. The script identity assertion must match the intended Gradle version.
- Git submission or remote publication: follow `docs/sop/06-source-publication.md` and applicable commit or release policy.

## Evidence and reporting

Use the repository's commands and source configuration as the authority. Report which checks actually ran, the exact version and artifact identity, and any remaining device or remote validation. A successful compile does not establish runtime behavior, frame rate, power use, or compatibility on untested devices.
