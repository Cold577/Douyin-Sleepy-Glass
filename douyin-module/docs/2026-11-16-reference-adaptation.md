# 0.3.24 reference adaptation

The supplied DYLT package is 1.7.8.1/code20, SHA-256
`dc98838e5fc4fcb5475f9d5ad8af07e68a296c6fdfdef1b3adcb3647e046ae99`.
The local public source snapshot is 1.7.4/code18 at
`b98d35f566782aa22c8bc8dcac971fa6b09d4337`. They are different versions.
Package/class inventory and the older source were consulted for behavior;
they do not establish that all attachment methods behave identically.
No DYLT renderer or implementation was imported. Private screenshots are not included.

## User reference mapping

| Reference | Implementation |
| --- | --- |
| Compact channel drawer | Two columns, 48dp touch targets and a 6dp row gap; anchor uses the actual channel body rather than optical overflow. |
| Bottom layout settings | Separate subpage title/Back, purple glass palette, selected controls, icon/text/group styles, image picker, profile substitution, quick action, control drop, height and offset sliders. |
| Chat page covered by home Dock | Native lower-half EditText and observed CommentNestedLayout gate the module presentation without destroying home panes. |
| Subpage Back and options covered by navigation | Root glass source retained, duplicate Back/title removed, module navigation hidden on subpages, content reserves keyboard/system insets. |
| Detached “我” does not respond | Input selection retains −1 for inactive groups; local indices map to the native profile target even after entry filtering/renaming. |

## Boundaries

- Glass is rendered by the pinned Sleepy library and its Compose controls. The settings slider uses Material gesture/accessibility handling and a Sleepy-rendered thumb.
- Host actions are real native clicks, with no business API or synthetic success state. Action IDs come from the existing 41.0.0 device contract: like 2131374302, comment 2131371378, collect 2131371037, share 2131401927.
- Input detection is based on visible native views. Other custom chat/input containers and closing animations still need on-device acceptance.
- Badge caches belong to each native target; zero readings require a three-read/1.5s clearing guard. The module ignores the intentional alpha-zero navigation owner when reading native badge descendants.
- The image picker accepts at most 12MB, decodes a first-frame thumbnail with longest side128px, and transfers at most96KiB through the UID-scoped settings provider only when its revision changes. It supports a chosen static image, not animated button artwork.
- Feature switches default off for control drop, profile substitution and quick actions; saved navigation preferences remain unchanged.
- Compilation and installation do not verify frame rate, comment/media geometry, drawer touch behavior or native destinations. See VALIDATION.md for actual evidence.
