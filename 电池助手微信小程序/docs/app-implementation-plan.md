# Android 与 macOS 电池采集程序实现计划

## 目标

实现两个客户端：

- Android App：扫描蓝牙列表，选择电池设备，连接后每 1 分钟读取电池信息。
- macOS 程序：连接同一类 BLE 电池设备，后台定时读取并保存日志。

待读取字段：

- 总压
- 单体电压列表
- 最高/最低单体电压
- 压差
- SOC/剩余电量百分比
- 剩余容量
- 电流
- 温度
- 循环次数
- 保护/告警状态

## 架构

```text
apps/
  android/
  macos/
packages/
  protocol/
    decoder-tests/
captures/
  raw/
  normalized/
templates/
```

核心原则：把 BLE 传输和协议解析分开。

```text
BLE Transport
  scan/connect/discover/subscribe/write/read
        |
        v
Protocol Adapter
  command builder + frame decoder
        |
        v
Battery Reading
  normalized JSON / SQLite / CSV
```

## 数据模型

```json
{
  "timestamp": "2026-06-15T20:30:00+08:00",
  "deviceName": "BMS-XXXX",
  "deviceId": "redacted",
  "totalVoltageV": 53.21,
  "currentA": -8.42,
  "socPercent": 78,
  "remainingAh": 82.4,
  "cellVoltagesMv": [3321, 3320, 3318],
  "maxCellMv": 3321,
  "minCellMv": 3318,
  "deltaMv": 3,
  "temperaturesC": [27.5, 28.0],
  "cycleCount": 123,
  "rawFrames": ["..."]
}
```

## Android 方案

推荐：Kotlin 原生。

关键 API：

- `BluetoothLeScanner`
- `ScanCallback`
- `BluetoothGatt`
- `BluetoothGattCallback`
- `discoverServices()`
- `setCharacteristicNotification()`
- 写 CCCD 启用 notify/indicate
- `writeCharacteristic()`

权限：

- Android 12+：
  - `BLUETOOTH_SCAN`
  - `BLUETOOTH_CONNECT`
  - `ACCESS_FINE_LOCATION` 视扫描方式和系统要求而定
- Android 11 及以下：
  - `BLUETOOTH`
  - `BLUETOOTH_ADMIN`
  - `ACCESS_FINE_LOCATION`

定时：

- 前台连接页：`Coroutine` + `delay(60_000)`。
- 后台稳定采集：`ForegroundService`，显示常驻通知。
- 长期离线任务：不要指望普通后台任务稳定保持 BLE 连接。

## macOS 方案

推荐两条路线：

1. Swift + CoreBluetooth：适合做正式 GUI / 菜单栏 App。
2. Python + `bleak`：适合先做命令行验证和协议解析。

Swift 关键对象：

- `CBCentralManager`
- `CBPeripheral`
- `CBService`
- `CBCharacteristic`
- `scanForPeripherals`
- `connect`
- `discoverServices`
- `discoverCharacteristics`
- `setNotifyValue(true, for:)`
- `writeValue(_:for:type:)`

macOS 注意点：

- App 需要蓝牙权限描述。
- 后台常驻建议做菜单栏 App 或 LaunchAgent。
- macOS 不适合作为首轮底层抓包平台，首轮协议发现优先用 Android HCI snoop。

## 协议适配器

确认协议后实现统一接口：

```text
BatteryProtocol
  buildInitialCommands()
  buildPollCommands()
  decodeNotification(bytes)
  decodeReadResponse(bytes)
```

解析器必须用抓到的 hex 帧做单元测试：

```text
input:  A5 5A ...
expect: socPercent = 78, deltaMv = 3
```

## 最小里程碑

| 阶段 | 产物 |
| --- | --- |
| M1 | Android HCI 日志 + Wireshark 证据表 |
| M2 | 得到 service/characteristic/command/notify 映射 |
| M3 | Python bleak 命令行验证读取一次 |
| M4 | Android App 原型：扫描、连接、读取、展示 |
| M5 | macOS 菜单栏或 CLI：每 1 分钟采集 |
| M6 | 数据存储、导出 CSV/JSON、断线重连 |

