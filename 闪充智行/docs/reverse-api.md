# 闪充智行 2.0.19 自有电池 API 逆向报告

日期：2026-06-15

## APK

- 文件：`downloads/sczxapp_2.0.19.apk`
- SHA256：`52e7fd5a8693b482638c6e594df2bfd67357687537e10adefc863cbb12ee7769`
- 包名：`uni.UNI9F51CD6`
- 版本：`2.0.19`
- versionCode：`105`
- 主业务代码：`reverse/www_sczxapp_2.0.19/assets/apps/__UNI__9F51CD6/www/app-service.js`

## 页面链路

- `pages/mine/index`
  - 「自有电池」菜单项跳转 `privateBattery`
- `subMine/privateBattery/privateBattery`
  - 标题：`我的电池`
  - 使用 `/batterys/my_batteries/` 拉取自有电池列表
- `subMine/batteryDetail/batteryDetail`
  - 标题：`电池详情`
  - URL：`/subMine/batteryDetail/batteryDetail?bms_sn=<bms_sn>&category_name=<name>`
  - 使用 `/bms/?bms_sn=<bms_sn>` 拉取实时 BMS 数据

## 请求封装

反编译出的请求封装等价于：

```js
baseUrl = "https://manage.sczxnet.com:8000"
header["content-type"] = "application/json"
header.APP = "scw"
header.channel = "app_android"
header.token = uni.getStorageSync("App-Token")
header.operator = uni.getStorageSync("operator_storage") // 可选
```

登录态 token 的本地存储 key 为 `App-Token`。未登录或 token 过期时，服务端会返回未认证/过期错误，App 会提示重新登录。

2026-06-15 已用真实生产后端验证连通性：`/batterys/my_batteries/`、`/batterys/inquiry/BT104805025AXXN251004071/`、`/bms/?bms_sn=BT104805025AXXN251004071` 均能连接到 `https://manage.sczxnet.com:8000`，但在未提供有效 `App-Token` 时返回 `401 {"msg":"token为空或者解码错误"}`。因此实时电量验证必须使用用户授权登录态。

## 关键接口

### 自有电池列表

```http
GET https://manage.sczxnet.com:8000/batterys/my_batteries/
```

App 传参：

```json
{"page": 1, "size": 50}
```

列表项用于展示：

- `sn`：电池编码
- `bms_sn`：BMS 编码
- `category.category_name`：电池类型
- `bms_info.soc`：剩余电量百分比
- `bms_info.remaining_range`：预计续航
- `bms_info.status`：状态，`0` 空闲、`1` 充电、`2` 放电、`-1` 离线
- `bms_info.cycles`：循环次数
- `bms_info.soh`：健康度

### 电池基础查询

```http
GET https://manage.sczxnet.com:8000/batterys/inquiry/BT104805025AXXN251004071/
```

这个接口用于扫码绑定前按电池 SN 查询基础信息。若用户给出的编码是物理电池 `sn` 而不是 `bms_sn`，可先用它解析出 `bms_sn`。

### BMS 详情

```http
GET https://manage.sczxnet.com:8000/bms/?bms_sn=<bms_sn>
```

目标字段：

- `soc`：剩余电量百分比
- `remaining_range`：预计续航 km
- `lat` / `lng`：电池 GPS 坐标
- `uploadTime`：数据上报时间
- `status` / `statusName`：状态
- `totalV`：总电压
- `currentA`：电流
- `maxT` / `minT`：温度
- `minV` / `maxV`：单体最低/最高电压
- `vcell`：单体电压数组
- `tcell`：单体温度数组
- `vcellMaxVolDiff`：电芯最大压差，App 显示时若为数值则除以 1000
- `soh`：电池健康度
- `cycles`：循环次数
- `rssi`：信号强度
- `curQ`：当前电量，反编译字段标注为 mAh
- `cfetState` / `dfetState` / `preFetSta`：MOS 状态

### 告警历史

```http
POST https://sczxdata-api.sczxnet.com/sczx/cabinet/get/bmsAlarm
```

请求体：

```json
{
  "pageIndex": 1,
  "pageSize": 5,
  "sn": "<bms_sn>",
  "startTm": "<now-3d>",
  "endTm": "<now>"
}
```

## 本实现策略

悬浮窗优先按 `bmsSn` 请求 `/bms/`。如果 `bmsSn` 为空，则先尝试把 `batteryCode` 当作 `bms_sn` 查询；失败后再用 `/batterys/my_batteries/` 或 `/batterys/inquiry/{SN}/` 解析出真正的 `bms_sn`。

所有实现都要求使用者提供自己账号的有效 `App-Token`，不会绕过登录态或模拟未授权访问。

辅助脚本：

```sh
node tools/sczx_auth.js send-code <手机号>
node tools/sczx_auth.js login <手机号> <短信验证码>
node tools/sczx_api_probe.js
```

`login` 命令会把服务端返回的 token 写入 `config.local.json`，但不会在终端打印 token。
