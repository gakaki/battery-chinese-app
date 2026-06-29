# 电池助手 BLE 协议取证工作台

目标：通过合法的运行时蓝牙日志，观察微信小程序与自有蓝牙电池/BMS 设备之间的 BLE 交互，整理出后续 Android App 和 macOS 程序需要的 GATT UUID、写入指令、通知帧和字段解析规则。

## 边界

- 可以做：抓取自己手机与自己设备之间的 BLE HCI 日志、nRF Connect GATT 导出、微信运行时 logcat、人工记录页面数值与蓝牙帧的对应关系。
- 不做：破解、解密、反编译第三方微信小程序包来复制源码或绕过保护。
- `wxapkg` 类工具只适用于你拥有源码、拥有授权包、或内部合规审计的包；本项目默认走 BLE 运行时取证路线。

## 推荐路线

1. 用 Android 手机打开 Bluetooth HCI snoop log。
2. 运行微信里的“蓝牙电池助手”，连接你的电池，进入详情页并触发刷新。
3. 导出 `adb bugreport`，取出 `btsnoop_hci.log`。
4. 用 Wireshark 打开日志，筛出 ATT/GATT 包。
5. 把写入命令、notify 返回、页面显示数值填进 `templates/ble_evidence_table.csv`。
6. 用多组样本推断协议字段，例如 SOC、剩余容量、单体电压、压差、电流、温度。
7. 确认协议后，实现 Android/macOS 客户端定时读取。

## 文件

- `docs/ble-capture-plan.md`：抓取步骤和 Wireshark 分析方法。
- `docs/app-implementation-plan.md`：Android/macOS 客户端实现计划。
- `templates/ble_evidence_table.csv`：协议证据表模板。
- `captures/`：放置你的 bugreport、btsnoop、logcat、nRF Connect 导出和截图录屏。

