# Android Kotlin 常驻 BMS 电量仪表盘

这是根据反编译出的 uni-app BMS 业务逻辑重建的原生 Android Kotlin 示例。它不是原 APK 的 Java 源码，而是把可见业务协议迁移成更适合“长期显示电量”的 Android 架构。

## 功能

- 扫描有名称的 BLE 设备。
- 连接后查找 UUID 包含 `FFE0` 的 service。
- 按 characteristic properties 选择 notify/write 特征值。
- 开启 notify 后每 1 秒轮询 BMS 数据。
- 解析 `0x3A` 主遥测、`0x07` 告警、`0x83` 保护参数、`0xCA` 累计充放电、`0x18` 蓝牙编号。
- Activity 使用 `FLAG_KEEP_SCREEN_ON` 保持屏幕常亮。
- `BmsForegroundService` 使用 `foregroundServiceType="connectedDevice"`，通知栏显示 SOC、总压、电流和连接状态。
- 通用 Android 使用 `SYSTEM_ALERT_WINDOW` + `TYPE_APPLICATION_OVERLAY` 做顶部伪灵动岛胶囊，连接后在挖孔附近显示 SOC、电压、电流。

## 文件

- `app/src/main/java/com/qingfeng/bms/BmsProtocol.kt`：BMS 协议、CRC、分包组包与电量计算。
- `app/src/main/java/com/qingfeng/bms/BleRepository.kt`：Android BLE 扫描、连接、FFE0 service、notify、分片写入。
- `app/src/main/java/com/qingfeng/bms/BmsForegroundService.kt`：常驻连接、1 秒轮询、通知栏。
- `app/src/main/java/com/qingfeng/bms/DynamicIslandOverlay.kt`：通用 Android 顶部伪灵动岛浮窗。
- `app/src/main/java/com/qingfeng/bms/MainActivity.kt`：大字 SOC 仪表盘、设备列表、扫描/断开按钮。
- `app/src/main/AndroidManifest.xml`：蓝牙、通知、前台服务权限。

## 运行

1. 用 Android Studio 打开本目录。
2. 如本机 SDK 不是 35，可在 `app/build.gradle.kts` 调整 `compileSdk` / `targetSdk`。
3. 真机运行，授予蓝牙和通知权限。
4. 点击“浮窗权限”，在系统设置中允许“显示在其他应用上层”。
5. 点击“扫描”，选择 BMS 蓝牙设备。
6. 连接成功后，通知栏和顶部伪灵动岛胶囊会同步显示 BMS 电量。

## 电量计算来源

主遥测包 `0x3A` 的 SOC 不是按电压估算，而是直接来自 BMS：

```text
SOC = readU16(bytes, 7)
remainingAh = readU16(bytes, 9) / 100
totalVoltage = readU16(bytes, 3) / 100
rawCurrent = readU16(bytes, 13)
```

容量估算：

```text
currentCapacity = remainingAh / SOC * 100
designCapacity = currentCapacity / (healthPercent / 100)
```

电流方向：

```text
rawCurrent == 0              -> 静止
0 < rawCurrent < 25536       -> 充电，rawCurrent / 100 A
rawCurrent >= 25536          -> 放电，(rawCurrent - 65536) / 100 A
```

## 限制

- `POLL_COMMANDS` 的读帧按可见协议族重建。原 APK 完整命令表来自混淆模块 `f641/cm`，如果目标设备不响应，需要用真机抓包或设备协议替换读命令模板。
- 第一版只建议读数据，不建议直接开放保护参数写入、MOS 开关、清告警等控制命令。
- 通用 Android 的伪灵动岛是系统悬浮窗，不是真正的系统状态栏/厂商灵动岛；它通常位于状态栏下方或顶部附近，具体位置受系统和厂商限制影响。
- 小米 HyperOS 的“小米超级岛”是另一条厂商官方能力，需要开发者平台申请、场景审核和机型支持；本目录当前先实现通用 Android fallback。
- 厂商省电策略仍可能影响长时间运行；正式产品应增加断线重连、省电白名单提示和低亮度防烧屏模式。
