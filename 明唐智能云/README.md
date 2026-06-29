# 明唐 BMS 电池监控

本目录包含从二维码到 APK/H5 的接口分析，以及一个读取本人授权设备电池数据的最小工具。

## 先配置

复制配置示例：

```bash
mkdir -p ~/.config/mt-battery-monitor
cp tools/config.example.json ~/.config/mt-battery-monitor/config.json
```

填入自己的账号、设备号或已有 `sid/userkey`。不建议把真实配置提交或发送给别人。

## 命令行测试

```bash
/usr/bin/python3 tools/mt_battery_api.py login
/usr/bin/python3 tools/mt_battery_api.py device-info
/usr/bin/python3 tools/mt_battery_api.py realtime
/usr/bin/python3 tools/mt_battery_api.py snapshot
/usr/bin/python3 tools/mt_battery_api.py snapshot --with-graph
```

`snapshot` 会输出归一化字段，例如 `soc_percent`, `lat`, `lng`, `voltage_v`。需要压差 `delta_mv` 和单体电压 `cell_v` 时使用 `snapshot --with-graph` 或 `graph`。

当前本机配置已完成登录和设备自动发现，配置文件在：

```bash
~/.config/mt-battery-monitor/config.json
```

权限已设为 `600`。不要把这个文件发给别人。

## macOS 统一 GUI + 菜单栏

推荐使用统一入口。一个进程同时显示菜单栏和桌面悬浮窗，避免重复轮询真实 API：

```bash
swiftc macos/MingTangBatteryApp.swift -o work/MingTangBatteryApp
work/MingTangBatteryApp
```

运行后：

- 菜单栏显示电量和压差，例如 `97% Δ4mV`
- 桌面右上角显示电量、压差、电压、容量、GPS 坐标和更新时间
- 菜单提供 `刷新`、`自动刷新`、`显示/隐藏悬浮窗`、`打开地图`、`退出`
- 自动刷新支持 `5 秒`、`10 秒`、`30 秒`、`1 分钟`、`5 分钟`，选择会保存到系统 `UserDefaults`
- 正式运行会调用真实 API：`/usr/bin/python3 tools/mt_battery_api.py snapshot --with-graph`
- 如果手机端登录导致 Mac 会话失效，客户端会自动重新登录、更新 `sid/userkey` 并重试一次读取

停止：

```bash
pkill -f '/Users/g/Desktop/明唐智能云/work/MingTangBatteryApp'
```

## macOS 菜单栏旧入口

```bash
swift macos/MingTangBatteryMenu.swift
```

运行后菜单栏显示电量和压差，例如 `97% Δ4mV`。点开菜单可以看到电量、压差、电压、容量、GPS 坐标和更新时间，并可用“打开地图”跳到 Apple Maps。默认每 10 秒刷新一次。

也可以编译成可执行文件：

```bash
swiftc macos/MingTangBatteryMenu.swift -o work/MingTangBatteryMenu
work/MingTangBatteryMenu
```

## macOS 桌面悬浮窗

```bash
swiftc macos/MingTangBatteryWidget.swift -o work/MingTangBatteryWidget
work/MingTangBatteryWidget
```

悬浮窗默认在屏幕右上角，每 10 秒刷新，显示电量、压差、电压、容量、GPS 坐标和更新时间。

## Android 顶部显示

普通 Android App 不能直接改系统状态栏文字，只能通过前台服务的常驻通知显示。`android/BatteryMonitorService.kt` 是不依赖 OkHttp 的最小实现，可放入 Android Studio 项目后接入 `SharedPreferences("mt_bms")` 配置。

真正把文字写进系统状态栏通常需要系统权限、厂商定制 ROM 或 root，不建议走这条路。
