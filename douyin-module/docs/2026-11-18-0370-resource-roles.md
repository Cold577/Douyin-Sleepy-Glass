# SleepyLiquid 0.3.70 — resource roles in obfuscated APKs

## Observed failure

Read-only diagnostics on the user's RMX6688 show SleepyLiquid 0.3.69 / code83 and Douyin 41.1.0 / 410101. LSPosed injected the module, the new `X.1I4H` Surface contract was selected, and the adapter attached. Discovery repeatedly reported `top=false bottom=false`, with zero completed samples. The glass settings were enabled. This isolates the observed failure to host control discovery before rendering.

The live view hierarchy identifies the bottom panel as `a99`, its controls as `cuj`, and its backdrop as `cez`. The top container is `2rx`, channel scroll is `lrp`, and label is `4+3`. The 0.3.69 migration incorrectly looked for old obfuscated names that still exist but belong to other controls. Merely comparing resource names cannot establish compatibility.

## Changes

- Replace same-name lookup with separate role IDs for each inspected resource table. Three independent package/name/ID anchors identify the table before host mutations. Unknown tables return missing IDs, without using unrelated controls.
- Retain all 42 prior roles and add the three chat-input roles, recommendation row/owner, collection row and seek bar: 49 total. The action shortcuts, native backgrounds, photo/live sources, article controls and navigation use these same role definitions.
- Match 21,792 unique pairs of compiled XML structures across the supplied APKs. Tags, nesting, Android attribute identities and scalar values participate in matching; references are projected by node/attribute position. The 48 exact-layout roles have one unambiguous destination each. The letterbox container uses a separately reviewed pair with identical ordered anchors and one inserted sibling.
- Save each mapping with its source layout evidence in `douyin-41-resource-map.json`. Selected top/bottom roles also agree with the device hierarchy. Static agreement is distinct from runtime rendering confirmation.
- Log the selected resource profile and include resolved-role counts in the module diagnostic JSON.

The shader, glass material parameters, player ownership, signing identity, user settings and app package remain unchanged.

## Local evidence

The incoming analysis directory contains `layout-contract-candidates.json`, `all-resource-correspondence.json`, the XML parser/matcher, `host-view-ids-0369.txt`, `render-0369-failed.json` and focused module logs. APKs and captured view data are kept outside the repository. This document does not contain chat text or content IDs.

## Acceptance boundaries

The signed release assembled successfully in 15s and was installed with `adb install -r` (`Success`). Version/code, certificate, 16 KiB alignment, Xposed metadata, delivery-copy digest and shader digest were checked. The user reopened Douyin. Read-only logs and render diagnostics confirm profile `41.1.0/410101`, all 49 role IDs resolved, both panes visible and source publication restored (3,602 completed reads in the retained snapshot, nonzero top/bottom revisions, zero visible resets). This is a runtime attachment/input confirmation; visual acceptance remains with the user.

No automated tests or phone UI actions are performed. Build and artifact checks are recorded separately. User acceptance is required for video, photos, live, articles, comments, chat and navigation. No general support claim is made for all 41.x channel builds or the unavailable 410001 APK. Existing intermittent Dock lag and group-purchase black bands are not claimed fixed by this patch.
