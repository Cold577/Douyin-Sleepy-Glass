# 0.5.0.41 底栏拖动与抖音小版本适配

模块包名为 `io.github.cold577.sleepyliquid`，`versionCode` 为 `202`。宿主作用域为抖音正式版 `com.ss.android.ugc.aweme`。

## 接入条件

| 核验结果 | 首页行为 |
| --- | --- |
| 41.0.x–41.3.x 的数字版本命中相应资源档案 | 沿用相应版本的适配 |
| 候选版本的数字资源不同，运行时找到唯一的原生底栏和有效导航目标 | 使用半透明底栏，点击与拖动仍转发到原生标签 |
| 底栏结构不完整、标签无法确认或版本超出候选范围 | 使用原生界面 |

候选构建按 `versionName` 家族、资源锚点和运行时结构识别。同名版本的不同 `versionCode` 均可核验。41.3.x 继续允许匹配原有的 41.2 资源档案。依赖 410301 字节码的收藏状态与评论动效仍按精确构建和资源档案启用。

## 自动化验证

JDK 21、Android SDK 37.1 下执行以下命令，退出码为 0。模块 39 项、运行库 38 项测试通过，失败、错误和跳过均为 0。新增测试覆盖版本家族、资源档案复用、底栏接入选择和原生标签校验。

```powershell
./gradlew.bat :douyin-module:testDebugUnitTest :runtime:testAndroidHostTest :runtime:assemble :sample:assembleDebug :douyin-module:assembleDebug --offline --no-configuration-cache --console=plain --max-workers=2 '-Pkotlin.compiler.execution.strategy=in-process'
```

## 验证场景

- 在抖音底栏的图文、文字、图标和分组模式向左右拖动。透镜应跟手，松手后只切换一次。点按、垂直移动、拖出、系统取消和辅助功能点击都需要复核。
- 用已有档案、同名不同版本码、资源 ID 改变、原生底栏结构改动四类宿主检查首页报告。资源不同且结构确认时检查半透明底栏和原生导航，结构不完整时检查原生底栏能否操作。
- 在评论、聊天遮挡和回到首页时检查底栏显隐。真机拖动与各渠道安装包的接入结果待复核。
