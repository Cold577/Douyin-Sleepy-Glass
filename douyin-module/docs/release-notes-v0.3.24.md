# SleepyDYYT0.3.24

## Added

- Bottom layout: custom round-button image and reset, profile replacement, native like/comment/collect/share shortcut, control drop, height and offset sliders.
- Purple settings palette, independent subpage headers/Back, selected glass options and keyboard-safe content spacing.

## Changed and fixed

- Detached profile input retains its inactive selection and forwards the original native tab index after entry filtering.
- Subpages hide the app Dock. Channel drawer uses two columns and anchors below the actual channel capsule.
- Home glass is suppressed behind detected native input/comment surfaces; layout writes wait through comment closing. Unread dots use a per-target clearing guard.

## Verification and limits

- Debug build succeeded; installed preserving data; package manager reports code37. Phone APK hash matches. Host loaded this version in grouped mode.
- Interaction and visual acceptance remain pending, including the detached profile click. No test suites were added or run. Stable60FPS is not verified.
- APK SHA-256: `e82bd69bc80422816890af0ce6e05de183abc832bcb997df04e79a8dd912de4d`

---

# SleepyDYYT0.3.24

## 新增

- 底栏布局：自定义圆钮图片与恢复默认、个人主页替换、原生点赞／评论／收藏／分享快捷动作、整页下移、高度及下边距滑块。
- 紫色设置主题、独立二级页标题与返回键、玻璃选项选中态和键盘避让。

## 调整与修正

- 分出的“我”保留未选中状态，入口隐藏后仍按原生索引转发点击。
- 二级页收起软件底部导航。频道抽屉改为两列，定位在频道胶囊下方。
- 检测到原生输入／评论覆盖层时收起主页玻璃；评论关闭动画期间暂缓布局写入。未读红点按各入口独立去抖。

## 构建与边界

- Debug构建成功，保留数据安装后包管理器报告code37，手机APK哈希一致；宿主已加载新版分组模式。
- 分组“我”的点击等交互及视觉效果待实际验收；没有新增或运行测试套件，未验证稳定60FPS。
- APK SHA-256：`e82bd69bc80422816890af0ce6e05de183abc832bcb997df04e79a8dd912de4d`
