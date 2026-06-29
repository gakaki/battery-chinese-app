# 微信小程序 BLE 协议抓取方案

## 1. 需要准备

- 一台 Android 手机，建议 Android 10+。
- 微信已登录，能打开“蓝牙电池助手”并连接你的电池设备。
- 电脑安装 `adb`。
- Wireshark。
- 可选：nRF Connect for Mobile。

记录这些背景信息：

| 字段 | 示例 |
| --- | --- |
| 手机型号 | Pixel / 小米 / OPPO |
| Android 版本 | 14 |
| 微信版本 | 8.x |
| 小程序名称 | 蓝牙电池助手 |
| 电池/BMS 型号 | 待填 |
| 设备广播名 | 待填 |
| 设备地址 | 待填 |
| 测试时间 | 待填 |

## 2. Android HCI Snoop 抓包

在 Android 手机上：

1. 打开开发者选项。
2. 开启 `Enable Bluetooth HCI snoop log` / `蓝牙 HCI 信息收集日志`。
3. 关闭并重新打开蓝牙。
4. 重新打开微信。
5. 打开“蓝牙电池助手”，只连接你的目标电池设备。
6. 依次执行：
   - 扫描蓝牙列表
   - 连接目标设备
   - 进入电池详情页
   - 查看剩余容量、压差、单体电压
   - 手动刷新一次
   - 停留 1-2 分钟
   - 断开重连一次

在电脑上导出：

```bash
adb devices
adb bugreport ./captures/ble-bms-bugreport.zip
```

从 zip 中寻找并保存：

- `btsnoop_hci.log`
- `FS/data/misc/bluetooth/logs/` 下的蓝牙日志
- 同一轮测试的截图或录屏

## 3. logcat 辅助日志

logcat 不一定能拿到完整 payload，但可以帮助对齐页面操作时间：

```bash
adb logcat -c
adb logcat -v threadtime > ./captures/wechat-ble-runtime.log
```

复现连接和刷新流程后停止。筛选：

```bash
grep -iE "bluetooth|ble|gatt|BtGatt|BluetoothGatt|MicroMsg|WeChat|wx" ./captures/wechat-ble-runtime.log
```

重点记录：

- 小程序开始扫描的时间
- 连接/断开时间
- service UUID
- characteristic UUID
- read / write / notify / indicate 行为

## 4. Wireshark 过滤器

打开 `btsnoop_hci.log` 后，常用过滤器：

```text
btatt
btgatt
btl2cap.cid == 0x0004
btatt.opcode == 0x08
btatt.opcode == 0x09
btatt.opcode == 0x0a
btatt.opcode == 0x0b
btatt.opcode == 0x12
btatt.opcode == 0x52
btatt.opcode == 0x1b
btatt.opcode == 0x1d
```

常见 opcode 含义：

| Opcode | 含义 | 关注点 |
| --- | --- | --- |
| `0x08` / `0x09` | Read By Type Request/Response | 特征发现 |
| `0x0a` / `0x0b` | Read Request/Response | 读取属性 |
| `0x12` | Write Request | 有响应写入命令 |
| `0x52` | Write Command | 无响应写入命令 |
| `0x1b` | Handle Value Notification | 设备主动返回数据 |
| `0x1d` | Handle Value Indication | 设备确认式返回数据 |

## 5. 需要提取的协议映射

把每个可疑交互填入 `templates/ble_evidence_table.csv`：

| 字段 | 说明 |
| --- | --- |
| `service_uuid` | GATT 服务 UUID |
| `char_uuid` | 特征 UUID |
| `handle` | ATT handle |
| `operation` | `read` / `write_req` / `write_cmd` / `notify` / `indicate` |
| `direction` | `phone->device` / `device->phone` |
| `payload_hex` | 十六进制 payload |
| `app_action` | 当时页面动作 |
| `screen_value` | 页面上看到的数值 |
| `parsed_field` | 推测字段，如 `soc_percent`、`delta_mv` |
| `confidence` | `low` / `medium` / `high` |

## 6. nRF Connect 验证

用 nRF Connect 连接同一个设备，记录：

- 广播名、RSSI、地址。
- service UUID 列表。
- characteristic UUID 和 properties：
  - `Read`
  - `Write`
  - `Write Without Response`
  - `Notify`
  - `Indicate`
- CCCD 是否需要写入：
  - `0100` 启用 notify
  - `0200` 启用 indicate

先只观察和读取，不要盲写未知命令。只有 HCI 日志证明微信小程序正常发过某条命令后，才在自己的设备上少量复现。

## 7. 判断数据字段的方法

建议至少采集 3 组状态：

| 场景 | 目的 |
| --- | --- |
| 静置一次 | 建立基础帧 |
| 充电中一次 | 电流、电压、容量变化更明显 |
| 放电中一次 | 验证正负电流和 SOC 变化 |

推断规则：

- 单体电压常见单位是 mV，范围约 `2500-4200`。
- 总压可能是 mV 或 10mV。
- SOC 常见范围 `0-100`。
- 剩余容量可能是 Ah、0.01Ah、mAh。
- 温度可能有偏移量，例如原始值减 40。
- 多字节数值需要验证大小端：little-endian 和 big-endian 都试。
- 压差可以由最高单体电压减最低单体电压得到，也可能直接返回。

## 8. 与后续 App 的对应关系

协议表确认后，App 只需要实现：

1. 扫描含目标 service UUID 或设备名的 BLE 设备。
2. 连接设备并发现服务。
3. 对 notify/indicate 特征启用订阅。
4. 对 write 特征发送已验证的查询命令。
5. 接收 notify 帧并用 decoder 解析。
6. 每 1 分钟定时查询和落盘。

