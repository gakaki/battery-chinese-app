# 轻风BMS业务流程图与协议说明

本文档根据反编译出的 uni-app JS 业务逻辑整理。业务主线来自 `analysis/formatted-webpack-modules/bc66.js`，可读重建源码在 `reconstructed/uniapp-bms/` 与 `reconstructed/wechat-bms/`。JADX 反编译出的 Java 侧主要是 DCloud/uni-app 蓝牙桥接壳层，没有发现 BMS 协议解析类。

## 1. 总体架构

```mermaid
flowchart TD
  A["BMS 页面 onShow"] --> B["初始化 BleClient"]
  B --> C["扫描有名称 BLE 设备"]
  C --> D["用户选择设备或按缓存名称自动连接"]
  D --> E["createBLEConnection"]
  E --> F["查找 UUID 包含 FFE0 的 service"]
  F --> G["选择 notify/write characteristic"]
  G --> H["notifyBLECharacteristicValueChange 开启通知"]
  H --> I["1 秒轮询 POLL_COMMANDS"]
  I --> J["writeBLECharacteristicValue 发送读命令"]
  J --> K["BMS notify 返回分片"]
  K --> L["20 字节分片组包"]
  L --> M["parsePacket 按 w[2] 包型解析"]
  M --> N["更新 SOC/电压/电流/温度/单体电压/告警"]
  N --> I
  N --> O["断开: 停定时器 + closeBLEConnection + closeBluetoothAdapter"]
```

源码锚点：

- 原始页面脚本：`analysis/formatted-webpack-modules/bc66.js`
- uni-app 重建页面：`reconstructed/uniapp-bms/pages/bmsIndex/bmsIndex.vue`
- uni-app BLE 封装：`reconstructed/uniapp-bms/utils/bleClient.js`
- uni-app BMS 协议：`reconstructed/uniapp-bms/utils/bmsProtocol.js`
- 微信小程序页面：`reconstructed/wechat-bms/pages/bms/index.js`
- 微信小程序 BLE 封装：`reconstructed/wechat-bms/utils/bleClient.js`

## 2. 扫描与选择设备

```mermaid
flowchart LR
  A["点击蓝牙 / onShow 自动连接"] --> B["openBluetoothAdapter"]
  B --> C["startBluetoothDevicesDiscovery powerLevel=high"]
  C --> D["onBluetoothDeviceFound"]
  D --> E["getBluetoothDevices"]
  E --> F["过滤空名称和未知设备"]
  F --> G["deviceList"]
  G --> H{"是否有 autoConnectDeviceName"}
  H -->|"是"| I["优先匹配 autoConnectDeviceId"]
  I --> J["找不到时按名称包含匹配"]
  H -->|"否"| K["显示选择设备弹层"]
  J --> L["connectDevice"]
  K --> L
```

原始 app 的流程是 `onShow -> bluetooth -> openBluetoothAdapter -> startBluetoothDevicesDiscovery -> onBluetoothDeviceFound -> getBluetoothDevices`。重建版中：

- uni-app：`clickBluetoothButton()` / `startBluetooth()` 负责扫描，`tryAutoConnect()` 负责自动连接。
- 微信小程序：`handleScan()` 调用 `BleClient.discoverNamedDevices()`，`handleSelectDevice()` 连接用户点击的设备。

## 3. 连接蓝牙设备

```mermaid
flowchart TD
  A["connectDevice(device)"] --> B["createBLEConnection(deviceId)"]
  B --> C["stopBluetoothDevicesDiscovery"]
  C --> D["getBLEDeviceServices"]
  D --> E{"service.uuid 包含 FFE0"}
  E -->|"否"| F["连接失败: 未找到 FFE0 服务"]
  E -->|"是"| G["getBLEDeviceCharacteristics"]
  G --> H["选择 notify characteristic"]
  G --> I["选择 write characteristic"]
  H --> J["notifyBLECharacteristicValueChange state=true"]
  I --> J
  J --> K["记录 deviceId/serviceId/characteristicId"]
  K --> L["startPolling 每 1 秒读取"]
```

需要注意两个版本的差异：

- 原始反编译 JS 只证明了“查找 UUID 中包含 `FFE0` 的 service，然后取 `characteristics[0].uuid` 作为读写通知特征值”。
- 重建版为了兼容更多 BLE 模块，改成按 `properties.notify/indicate` 选择通知特征，按 `properties.write/writeNoResponse` 选择写特征；找不到时才回退到第一个 characteristic。

## 4. 发送流程与协议帧

### 4.1 读命令

重建版把可见协议整理为：

```text
DD A5 <type> 00 <crc_hi> <crc_lo> 77
```

构造函数：

- uni-app：`buildReadCommand(type)` in `reconstructed/uniapp-bms/utils/bmsProtocol.js`
- 微信小程序：`buildReadCommand(type)` in `reconstructed/wechat-bms/utils/bmsProtocol.js`

`crc` 为源码可见的 CRC-16/Modbus 变体，结果高低字节交换后写入尾部。

### 4.2 写命令

写配置类命令形态：

```text
DD 5A <type> <payload_len> <payload...> <check_hi> <check_lo> 77
```

校验是二字节补码和：从第 1 字节累加到 `len - 4`，再写入 `len - 3` 与 `len - 2`。原 APK 中完整写命令表来自混淆模块 `f641/cm`，未以明文 webpack 模块形式恢复；因此当前源码保留 `COMMAND_TEMPLATES` 空模板与构造函数，不伪造硬件设置命令。

### 4.3 BLE 分包写入

```mermaid
flowchart TD
  A["pollOnce 取 POLL_COMMANDS[index]"] --> B["assembler.reset/begin"]
  B --> C["ble.write(command.bytes)"]
  C --> D{"命令长度是否超过 chunkSize"}
  D -->|"否"| E["writeBLECharacteristicValue 一次写入"]
  D -->|"是"| F["按 18 bytes 分片 write"]
  F --> G["每片间隔约 20 ms"]
  E --> H["等待 notify"]
  G --> H
```

原始 JS 中：

- `sendInstruction()` 使用 18 字节分片，`writeType: "write"`。
- `sendInstruction1()` 使用 44 字节分片，`writeType: "writeNoResponse"`。

重建版保守使用 18 字节分片；`writeNoResponse()` 保留 44 字节入口。

## 5. 接收组包与包型

```mermaid
flowchart TD
  A["onBLECharacteristicValueChange"] --> B["ArrayBuffer 转 bytes"]
  B --> C{"本片长度是否等于 20"}
  C -->|"是"| D["追加到 buffer，继续等待"]
  C -->|"否"| E{"是否已有 buffer"}
  E -->|"是"| F["追加尾片后 parsePacket"]
  E -->|"否"| G["单包直接 parsePacket"]
  F --> H{"bytes[2] 包型"}
  G --> H
  H -->|"0x3A"| I["主遥测: SOC/总压/电流/温度/单体"]
  H -->|"0x07"| J["告警位"]
  H -->|"0x83"| K["保护参数"]
  H -->|"0xCA"| L["累计充放电"]
  H -->|"0x18"| M["蓝牙编号"]
```

已恢复的包型：

| 包型 | 十进制 | 含义 | 主要解析函数 |
| --- | ---: | --- | --- |
| `0x3A` | 58 | 主遥测，包含电量、电压、电流、温度、单体电压 | `parseMainStatus()` / `parseTelemetry()` |
| `0x07` | 7 | 告警位 | `parseAlarms()` |
| `0x83` | 131 | 保护参数 | `parseProtectionSettings()` |
| `0xCA` | 202 | 累计充放电 | `parseTotalCounters()` |
| `0x18` | 24 | 蓝牙编号 | `parseBluetoothCode()` / `parseBtCode()` |

## 6. 如何查看电量与 SOC

查看电量不是通过 BLE 广播名读取，而是连接后发送主遥测读取命令，等待 BMS notify 返回 `0x3A` 包。

```mermaid
flowchart LR
  A["发送 0x3A 读命令"] --> B["收到主遥测包"]
  B --> C["SOC = readU16(bytes, 7)"]
  B --> D["剩余容量 Ah = readU16(bytes, 9) / 100"]
  B --> E["总压 V = readU16(bytes, 3) / 100"]
  C --> F["UI 显示 battery.soc + 进度条"]
  D --> G["UI 显示 remainingAh"]
  E --> H["UI 显示 totalVoltage"]
```

字段计算：

| 字段 | 源码计算 |
| --- | --- |
| 总压 | `(w[3] * 256 + w[4]) / 100` |
| 串数 | `w[5] * 256 + w[6]` |
| 百分比电量 SOC | `w[7] * 256 + w[8]` |
| 剩余容量 Ah | `(w[9] * 256 + w[10]) / 100` |
| 健康度 SOH | `w[11] * 256 + w[12]` |
| 原始电流 | `w[13] * 256 + w[14]` |
| 单体电压 | 从 `w[21]` 起每两字节一个单体，除以 `1000` |

电流方向：

```mermaid
flowchart TD
  A["rawCurrent = readU16(bytes, 13)"] --> B{"rawCurrent == 0"}
  B -->|"是"| C["静止中，电流 0A"]
  B -->|"否"| D{"0 < rawCurrent < 25536"}
  D -->|"是"| E["充电中，current = rawCurrent / 100"]
  D -->|"否"| F["放电中，signedCurrent = (rawCurrent - 65536) / 100"]
  E --> G["预计充满时间 = ((100 * remainingAh / soc) - remainingAh) / current"]
  F --> H["预计放完时间 = abs(remainingAh / signedCurrent)"]
```

容量估算：

```text
CurrentCapacity = remainingAh / soc * 100
DesignCapacity = CurrentCapacity / (healthPercent / 100)
```

这里的 SOC 百分比来自 BMS 主控返回值，不是根据总压或单体电压估算出来的。总压/单体电压只用于展示最高、最低与压差。

## 7. 断开蓝牙

```mermaid
flowchart TD
  A["用户点断开 / onHide / onUnload"] --> B["stopPolling 清除 1 秒轮询"]
  B --> C["stopBluetoothDevicesDiscovery"]
  C --> D["closeBLEConnection(deviceId)"]
  D --> E["closeBluetoothAdapter"]
  E --> F["清空 deviceId/serviceId/characteristicId"]
  F --> G["UI 状态改为未连接"]
```

uni-app 原始逻辑中，`onHide()` 默认断开；只有用户打开 `allowConnectOnHide` 时才尽量保留连接。微信小程序重建版在 `onHide()` 中清理轮询定时器，`onShow()` 时如果仍连接并开启自动轮询才恢复。

## 8. 微信小程序能否一直显示电量

结论：微信小程序适合“页面前台显示 BMS 电量”，不适合“锁屏、退后台、系统通知栏长期常驻显示电量”。

可以做到：

- 小程序前台扫描、连接 BLE。
- 页面可见时每 1 秒轮询 `0x3A/0x07/0x83/0xCA/0x18`。
- 使用 `wx.setKeepScreenOn` / `uni.setKeepScreenOn` 尽量保持当前页面不熄屏。
- 页面重新显示时恢复轮询。

不能可靠做到：

- 微信退后台后仍保持 1 秒 BLE 轮询。
- 锁屏后继续实时刷新屏幕上的 SOC。
- 像 Android 前台服务一样在通知栏长期显示实时电量。
- 绕过厂商省电策略维持 BLE 长连接。

所以：如果需求是“打开小程序看电量”，微信小程序版本够用；如果需求是“手机当 BMS 常驻仪表盘”，应做 Android Kotlin 原生版本。

## 9. Android Kotlin 常驻电量仪表盘方案

推荐架构：

```mermaid
flowchart TD
  A["MainActivity 仪表盘 UI"] --> B["BmsStore StateFlow"]
  B --> A
  C["BmsForegroundService foregroundServiceType=connectedDevice"] --> B
  C --> D["BleRepository"]
  D --> E["BluetoothLeScanner 扫描设备"]
  D --> F["BluetoothGatt connectGatt"]
  F --> G["发现 FFE0 service"]
  G --> H["开启 notify"]
  H --> I["Coroutine 每 1 秒发送 POLL_COMMANDS"]
  I --> J["BmsProtocol.PacketAssembler"]
  J --> K["parseTelemetry 更新 SOC/电压/电流"]
  K --> B
  C --> L["通知栏显示 SOC/连接状态"]
  A --> M["FLAG_KEEP_SCREEN_ON 保持页面常亮"]
  C --> N["DynamicIslandOverlay 顶部伪灵动岛"]
```

落地源码已放在：

```text
reconstructed/android-bms-kotlin/
```

核心文件：

- `BmsProtocol.kt`：移植 BMS 协议、读命令、CRC、分包组包、SOC/电压/电流解析。
- `BleRepository.kt`：Android BLE 扫描、连接、查找 `FFE0`、开启 notify、分片写入。
- `BmsForegroundService.kt`：前台服务，保持 BLE 连接与轮询，并更新通知栏电量。
- `DynamicIslandOverlay.kt`：通用 Android 顶部胶囊浮窗，使用 `SYSTEM_ALERT_WINDOW` 与 `TYPE_APPLICATION_OVERLAY` 在屏幕顶部附近显示 SOC。
- `MainActivity.kt`：常亮屏仪表盘 UI，设备列表、连接、断开、SOC 大字显示。
- `AndroidManifest.xml`：BLE、通知、前台服务权限声明。

## 10. 通用 Android 伪灵动岛与小米超级岛

通用 Android 没有面向第三方的系统级灵动岛 API。当前源码采用 fallback 方案：

```mermaid
flowchart TD
  A["用户授权 SYSTEM_ALERT_WINDOW"] --> B["BmsForegroundService 启动 BLE 轮询"]
  B --> C["BmsStore 收到 SOC/电压/电流状态"]
  C --> D["通知栏更新"]
  C --> E["DynamicIslandOverlay.update"]
  E --> F["WindowManager TYPE_APPLICATION_OVERLAY"]
  F --> G["顶部黑色胶囊显示 SOC"]
```

这不是替换状态栏，也不是真正占用摄像头挖孔区域。`TYPE_APPLICATION_OVERLAY` 一般显示在普通应用窗口上方，但低于状态栏、输入法等关键系统窗口；因此它只能做“看起来像灵动岛”的顶部浮窗。源码允许拖动胶囊，方便不同挖孔位置的手机手动微调。

小米 HyperOS 的“小米超级岛”是厂商官方能力，理论上可用于更接近系统级的岛通知，但需要接入小米开发者平台、申请权限、通过场景审核并依赖机型支持。BMS 场景如果要申请，应描述为“用户主动连接 BMS 后的有限时长电池安全监控”，不要描述成无结束时间的永久常驻。

Android 官方方向：

- BLE 后台长连接/轮询要使用用户可感知的任务模型；长时间连接适合 connected-device 类型前台服务。
- Android 12+ 需要 `BLUETOOTH_SCAN` 与 `BLUETOOTH_CONNECT` 运行时权限。
- Activity 常亮显示优先用 `FLAG_KEEP_SCREEN_ON`。

参考：

- https://developer.android.com/develop/connectivity/bluetooth/ble/background
- https://developer.android.com/develop/connectivity/bluetooth/bt-permissions
- https://developer.android.com/develop/background-work/services/foreground-services
- https://developer.android.com/develop/background-work/services/fgs/service-types
