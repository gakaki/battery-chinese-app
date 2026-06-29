# 轻风BMS业务源码重建说明

## 目录

- `uniapp-bms/`：按反编译出的 uni-app 业务逻辑重建的源码，入口页是 `pages/bmsIndex/bmsIndex.vue`。
- `wechat-bms/`：独立微信小程序版本源码，入口页是 `pages/bms/index`。
- `android-bms-kotlin/`：原生 Android Kotlin 常驻电量仪表盘示例，使用前台服务维持 BLE 轮询。
- `docs/business-flow.md`：源码级业务流程图、BLE 协议说明、电量计算与平台能力边界。
- `../decompiled/jadx/`：JADX 反编译出的 Android Java 源码。
- `../decompiled/apktool/`：apktool 解包结果，包含 smali、资源和原始 uni-app www 包。

## 已重建的主业务

- BLE 扫描、设备列表、连接、断开、后台保持连接开关。
- 连接后定位 `FFE0` 服务，选择 notify/write 特征值并启用通知。
- 按 1 秒轮询读取 BMS 数据，通知包按 20 字节分片组包。
- 解析并展示：
  - 主遥测 `0x3A`：总压、串数、SOC、剩余 Ah、健康度、电流、温度、单体电压、最高/最低单体、压差、容量估算。
  - 告警 `0x07`：过流、短路、高低温、MOS 损坏、单体过压/欠压。
  - 保护参数 `0x83`：单体过压/欠压、恢复值、延时、充放电过流与延时。
  - 累计充放电 `0xCA`。
- 蓝牙码 `0x18`。

## 常驻显示电量方案

- 微信小程序版本适合“页面前台查看电量”：可以保持屏幕常亮、前台轮询、页面恢复后继续轮询，但不能可靠实现锁屏/退后台后的实时 BLE 轮询和通知栏常驻电量。
- Android Kotlin 原生版本适合“手机作为 BMS 常驻仪表盘”：`BmsForegroundService` 声明 `foregroundServiceType="connectedDevice"`，保持 BLE 连接与 1 秒轮询；`MainActivity` 使用 `FLAG_KEEP_SCREEN_ON` 保持仪表盘常亮；`DynamicIslandOverlay` 使用系统悬浮窗做通用 Android 伪灵动岛。
- 详细流程图见 `docs/business-flow.md`。

## 证据来源

- 原始 uni-app 包：`raw_apk/assets/apps/__UNI__064073C/www/`
- 路由配置：`raw_apk/assets/apps/__UNI__064073C/www/app-config-service.js`
- 主页面脚本：`analysis/formatted-webpack-modules/bc66.js`
- BLE helper：`analysis/formatted-webpack-modules/6559.js`
- Java 蓝牙桥接：`decompiled/jadx/sources/io/dcloud/feature/bluetooth/`
- 自有 Java 包：`decompiled/jadx/sources/uni/UNI064073C/`
- 分析文档：`analysis/uniapp-bms-js-analysis.md`

## Java 侧结论

JADX 可读源码已在 `decompiled/jadx/sources/`。自有包 `uni.UNI064073C` 只有 `BuildConfig`、`R`、`CustomTrustMgr` 这类壳层文件，没有 BMS 协议解析类。Android 蓝牙相关 Java 位于 DCloud 的 `io.dcloud.feature.bluetooth`，职责是权限、扫描、GATT 连接、服务/特征枚举、notify/read/write 以及十六进制字符串回调，不解析 `0x3A`、`0x83`、`0x07` 等 BMS 数据包。

## 限制

原 APK 中主页面通过 `n("f641")` 引入 `cm` 命令表，但该模块没有以普通明文 webpack 模块形式恢复出来，`app-confusion.js` 是二进制混淆数据，manifest 也含 `plus.confusion`。因此当前源码完整重建了解析、展示、BLE 连接和轮询框架；轮询读取帧按可见协议形态重建，真实设备若不响应，应把 `utils/bmsProtocol.js` 里的 `POLL_COMMANDS` 替换为设备验证过的原始命令。写入类命令只保留协议工具函数和空模板，不在页面直接暴露未校准的硬件设置按钮。
