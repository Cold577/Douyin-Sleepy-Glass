# 0.3.17 渲染更新记录

## 来源

- PR：lingion/sleepy #427，head `e6b69c2592824f9ebba016a15635449141d5b078`（分支位于 Kerry1020/sleepy）。2026-11-15 核对时为 open，未合并。
- 独立库：Kerry1020/sleepy-liquid-glass，main `c7501ef0660aa1bbacb2cbee4f576aac4f8e4bc0`。
- 独立库自身记录 sourceBaseCommit `386d4c09a78234c4bc04507f6ef4952d856de3f4`；本模块对最新 PR head 的六个变更生产文件另做内容比对，忽略 CRLF 后一致。
- 旧运行库清单保存在 `provenance/runtime-import-before-sleepydyyt-0.3.17.json`；当前清单记录 runtime 生产文件 SHA256。下载过程以 Git blob SHA1 校验独立库文件。

## 接入

1. 同步 AGSL、样式、shader binding、输入 blur/geometry 与 backdrop recording 的生产更新。输入 blur 区分 Android radius 与 Gaussian sigma，并保留实际 raster origin、clamp 和 padding。
2. 顶栏保持菜单、频道、搜索三个独立 Regular 部件；底栏使用 Pill 与 DockPlatterShape 的实际光学轮廓。
3. 设置卡片用 Sheet 与方向性 rim；浅色 blur radius10，按密度换算输入 sigma，跟随 Sleepy 应用 wrapper。
4. 设置底栏 Pill 独立记录托盘材质，Lens 选中态读取“原背景 + 托盘”。标签和选中透镜不进入托盘录制，避免反馈采样。
5. 不额外启用实验 Dock tone/rim 开关；保留上游工厂默认值。面板横向采样系数属于实验参数，不声明物理等效。
6. 原生页面透明处理、系统手势区沉浸、逐项栏目隐藏、独立 producer 缓冲和过期帧丢弃均保留。

## 当前验证与限制

- `:douyin-module:assembleDebug --console=plain` 成功；没有新增或运行测试套件。
- 当前手机未连接，0.3.17 未安装，未作真机视觉或帧率验收。
- 0.3.16 真机证据只作为上个版本基线，不充当新材质效果证据。
- 连续多图、直播连麦、亮暗主题、开关恢复和稳定60FPS仍待确认。
- 独立 Kyant 后端与 SleepDown 专用后端不同；不声明 iOS 原生或 Sleepy 应用的视觉1:1。
- 第三方原字节保留；Kyant `internal/Shaders.kt` 继承的空白行尾空格有记录，未为格式检查修改来源。
