# 0.5.0.30 后续：帧率与底栏渲染

## 问题

- 抖音在 120Hz 设备上仍停在 60Hz。
- 底栏 Dock 的镜片动画和玻璃背景有明显卡顿。

## 定位

- `GlassFrameRate` 把隐藏的 `preferredMinDisplayRefreshRate` 设为 60，
  `preferredMaxDisplayRefreshRate` 设为屏幕最高档，形成的是 **60–120Hz 范围**。
  Android 的显示策略可以在满足范围的前提下选择 60Hz，因此“请求最高 120Hz”
  并不等于“固定 120Hz”。
- Dock 手势期间的背景采样上限是 90Hz，低于 120Hz 屏幕的显示节奏；
  镜片位置按显示帧推进，但玻璃背后的视频帧仍以 90Hz 到达，视觉上会落后。
- Dock 的 `drawPlainBackdrop` 使用全分辨率效果纹理。胶囊本身以模糊为主，
  全分辨率 RenderEffect 在镜片移动时会和合成竞争。

## 改动

- 窗口的 min/max 刷新率都固定到当前分辨率下的最高支持档位，不再保留 60Hz 下限。
  API 35+ 同时继续对 DecorView 调用 `setRequestedFrameRate`。
- `GlassFrameRate` 在窗口有焦点时每秒复核一次。宿主在播放器绑定 Surface 后重写
  `WindowManager.LayoutParams` 时，模块会重新写回固定档位。
- Dock 手势期间及松手后 450ms 内，背景采样上限降到 30Hz，之后回到 60Hz。
  镜片仍按显示帧绘制，但玻璃背后的画面更新会变慢；此取舍尚未实机测量。
- Dock 玻璃效果纹理按 0.72 倍采样；轮廓、边框和内容仍按原分辨率绘制。
- 诊断 JSON 增加 `frameRate` 段：显示模式、支持的最高刷新率、窗口首选值、
  hidden min/max 和 API 35 的 View 请求值。

## 边界

- OEM 的“应用刷新率白名单”、省电模式和温度策略仍可能覆盖应用请求；
  诊断里的 `supportedMaxHz` 与 `displayHz` 可以区分“请求失败”和“系统拒绝”。
- 固定 120Hz 会增加功耗和发热。若设备策略拒绝，模块无法绕过系统级限制。
- 本轮没有连接设备，未测量抖音内实际显示 Hz、掉帧率、功耗或温度；
  需要在 RMX6688 上安装后查看设置页导出的诊断 JSON。
