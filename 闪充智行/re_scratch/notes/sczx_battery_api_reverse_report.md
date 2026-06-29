# 闪充智行 2.0.19 电池 API 逆向探索报告

Date: 2026-06-15
Workspace: `/Users/g/Desktop/闪充智行`

## Scope

目标页面链路：`我的 -> 自有电池 -> 电池信息/电池详情`

目标电池码：`BT104805025AXXN251004071`

关注字段：剩余电量、电池 GPS/位置、单体电压、电芯最大压差。

## APK 获取与校验

- 用户后续提供最新直链：`https://d1.yingzhao.5511w.com/yingzhao/sczxapp_2.0.19.apk?<redacted query token>`。
- 本线程内只能看到红acted URL；本地发现主流程已经下载了两个文件：
  - `/Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.apk`
  - `/Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.mobile.apk`
- `sczxapp_2.0.19.apk` 是 165-byte HTML/error artifact，不是 APK。
- `sczxapp_2.0.19.mobile.apk` 是真实 APK。

校验：

```sh
file /Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.apk /Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.mobile.apk
ls -lh /Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.apk /Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.mobile.apk
md5 /Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.apk /Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.mobile.apk
shasum -a 256 /Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.apk /Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.mobile.apk
```

结果：

- Real APK: `downloads/sczxapp_2.0.19.mobile.apk`
- MD5: `e8b919f086577007d2ef2c1a1c6753c2`
- SHA256: `52e7fd5a8693b482638c6e594df2bfd67357687537e10adefc863cbb12ee7769`

## Decompile Commands

```sh
apktool d -f -o /Users/g/Desktop/闪充智行/re_scratch/decompile/sczxapp_2.0.19_apktool /Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.mobile.apk
jadx -d /Users/g/Desktop/闪充智行/re_scratch/decompile/sczxapp_2.0.19_jadx /Users/g/Desktop/闪充智行/downloads/sczxapp_2.0.19.mobile.apk
```

Findings:

- `apktool` succeeded.
- `jadx` finished with `ERROR - finished with errors, count: 46`, but emitted usable sources.
- App is a UniApp bundle; main business code is in:
  - `re_scratch/decompile/sczxapp_2.0.19_apktool/assets/apps/__UNI__9F51CD6/www/app-service.js`
  - `re_scratch/decompile/sczxapp_2.0.19_apktool/assets/apps/__UNI__9F51CD6/www/manifest.json`
- APK package/version:
  - Package: `uni.UNI9F51CD6`
  - VersionName: `2.0.19`
  - VersionCode: `105`

## Base URLs And Auth

From `app-service.js`:

```js
baseUrl = test ENV ? "https://sczxmge.de-wincle.cn:8000" : "https://manage.sczxnet.com:8000"
shopBaseUrl = test ENV ? "https://sczxmallmge.de-wincle.cn" : "https://mallmge.sczxnet.com"
aiBaseUrl = "https://aics.sczxnet.com"
assetsBaseUrl = "https://sczxoss.sczxnet.com"
mapData.url = "https://apis.map.qq.com"
```

Main request wrapper:

```js
e.header["content-type"] = "application/json"
e.header.APP = "scw"
e.header.channel = "app_android"
Ae() && !isTokenFalse && (e.header.token = Ae())
operator_storage && (e.header.operator = operator_storage)
url = (e.baseUrl || baseUrl) + e.url
```

Token storage:

- Storage key: `App-Token`
- User info key: `App-UserInfo`
- Login endpoints explicitly disable token requirement:
  - `POST /login`
  - `POST /quick/login/`
  - `POST /wx/password/login`
  - `GET /verification/smscode/{phone}`

Therefore battery/detail endpoints appear to require an authenticated app session via header:

```http
token: <App-Token>
APP: scw
channel: app_android
operator: <operator_storage, when present>
content-type: application/json
```

## Page Route Mapping

Relevant routes:

- `pages/mine/index`
  - menu item label: `自有电池`
  - navigates to page alias `privateBattery`
- `subMine/privateBattery/privateBattery`
  - title: `我的电池`
  - list/scan/bind/unbind user-owned batteries
- `subMine/batteryDetail/batteryDetail`
  - title: `电池详情`
  - detail tabs: `电池 / 状态 / 参数 / 控制`

Route into detail:

```js
jumpBatteryInfo(e) {
  let { bms_sn, category } = e
  let category_name = category.category_name
  uni.navigateTo({
    url: `/subMine/batteryDetail/batteryDetail?bms_sn=${bms_sn}&category_name=${category_name}`
  })
}
```

## Candidate Battery APIs

### Own battery list

```http
GET https://manage.sczxnet.com:8000/batterys/my_batteries/
```

Request data:

```json
{"page":1,"size":50}
```

Used by `subMine/privateBattery/privateBattery.vue` equivalent.

Response list items are expected to include:

- `sn`
- `id`
- `bms_sn`
- `category.category_name`
- `bms_info.soc`
- `bms_info.status`
- `bms_info.cycles`
- `bms_info.soh`

This powers the card visible in the user's screenshot: battery code, SOC, range, cycles, SOH, location button.

### Query battery by scanned code/SN before binding

```http
GET https://manage.sczxnet.com:8000/batterys/inquiry/{SN}/
```

For the user-provided code, the likely probe is:

```http
GET /batterys/inquiry/BT104805025AXXN251004071/
```

This endpoint is used during scan/add and some battery pages. It may reveal basic battery information, but the detail page itself uses `/bms/`.

### Bind own battery

```http
POST https://manage.sczxnet.com:8000/batterys/bind_own_battery/
{"sn":"<battery sn>"}
```

### Unbind own battery

```http
PUT https://manage.sczxnet.com:8000/batterys/{id}/unbind_own_battery/
```

### Battery detail/BMS telemetry

```http
GET https://manage.sczxnet.com:8000/bms/?bms_sn=<bms_sn>
```

Observed call:

```js
Ht({ bms_sn: this.pageParams.bms_sn })
// Ht(e) => Ke({ url: "/bms/", method: "get", dataType: "json", data: e })
```

For the current target, if `BT104805025AXXN251004071` is the BMS SN, candidate request is:

```http
GET /bms/?bms_sn=BT104805025AXXN251004071
```

If it is the physical battery `sn`, first call `/batterys/my_batteries/` or `/batterys/inquiry/{SN}/` to obtain `bms_sn`, then call `/bms/?bms_sn=<bms_sn>`.

### Alarm history

```http
POST https://sczxdata-api.sczxnet.com/sczx/cabinet/get/bmsAlarm
```

Request data:

```json
{
  "pageIndex": 1,
  "pageSize": 5,
  "sn": "<bms_sn>",
  "startTm": "<now-3d>",
  "endTm": "<now>"
}
```

This is the only battery detail API found outside the main `manage.sczxnet.com:8000` wrapper.

### BMS control

```http
POST https://manage.sczxnet.com:8000/bms/control/
```

Data:

```json
{
  "bms_sn": "<bms_sn>",
  "bms_type": "<bmsType>",
  "cmd_type": 4,
  "cmd_detail": 1
}
```

`cmd_detail` is `1` for open/on and `0` for close/off in the UI.

### Lease meal BMS power control

```http
PUT https://manage.sczxnet.com:8000/miniapp/user/lease_meal/{id}/bms_control/
```

Data:

```json
{"power_status":1}
```

or

```json
{"power_status":3}
```

This belongs to `subBattery/gps/index` open/close power view.

## Candidate Response Fields For Requested Values

The detail page uses the `/bms/` response object directly as `bmsData`.

Battery/GPS tab:

- SOC/battery level: `soc`
- total voltage: `totalV`
- current: `currentA`
- max temperature: `maxT`
- GPS latitude: `lat`
- GPS longitude: `lng`
- update time: `uploadTime`
- status code/name: `status`, `statusName`

Status tab:

- estimated range: `remaining_range`
- battery health: `soh`
- cycle count: `cycles`
- single-cell voltage chart: `vcell` array
- cell temperature list: `tcell` array
- environment temp: `tenv`
- power temp: `tmos`
- min/max cell temp: `minT`, `maxT`

Params tab:

- min single voltage: `minV`
- max single voltage: `maxV`
- max cell voltage difference: `vcellMaxVolDiff`
  - UI divides numeric non-string value by `1000`, so backend may return millivolts.
- current remaining charge: `curQ`
- charge MOS: `cfetState`
- discharge MOS: `dfetState`
- pre-charge MOS: `preFetSta`
- forced control state: `forceCtlState`
- balance state: `balSta`
- signal strength: `rssi`
- alarm/protect text: `batAlarmStr`
- low battery alert: `socLk`
- BMS type: `bmsType`
- BMS SN: `bms_sn`

## Strings / rg Hits Summary

Commands:

```sh
rg -n "电池|自有电池|我的电池|电池详情|电池位置|单体电压|压差|电压|电流|温度|剩余电量|电池健康|循环次数|预估续航|信号强度|GPS|gps|battery|voltage|diff|difference|pressure|BT104805025AXXN251004071" \
  /Users/g/Desktop/闪充智行/re_scratch/decompile/sczxapp_2.0.19_apktool/assets/apps/__UNI__9F51CD6/www -S

rg -n "https?://|baseURL|baseUrl|request\\(|uni\\.request|Authorization|token|access_token|session|Login|login|Bearer|X-|api/|/api|battery|batter|电池" \
  /Users/g/Desktop/闪充智行/re_scratch/decompile/sczxapp_2.0.19_apktool/assets/apps/__UNI__9F51CD6/www/app-service.js -S
```

High-signal hits:

- `自有电池` at `app-service.js` around the mine menu.
- `我的电池` route config: `subMine/privateBattery/privateBattery`.
- `电池详情` route config and detail page component: `subMine/batteryDetail/batteryDetail`.
- `电池位置`: own battery list and detail page map.
- `单体电压`: detail status tab using `bmsData.vcell`.
- `压差`: params tab field `vcellMaxVolDiff`.
- `GPS/gps`: `subBattery/gps/index` route and `/common/gps_for_address/`.
- No hit for `BT104805025AXXN251004071` inside APK, expected because it is user data.
- No meaningful `pressure` string hit; the relevant Chinese UI term is `压差`, mapped to `vcellMaxVolDiff`.

## Remaining Blockers

- No live authenticated `App-Token` was available in this workspace, so I did not call `/bms/` or `/batterys/my_batteries/` against production.
- The direct Yingzhao query token is sensitive and redacted; report does not expose it.
- Need to confirm whether `BT104805025AXXN251004071` is `sn` or `bms_sn`.
  - If `sn`: call `/batterys/inquiry/BT104805025AXXN251004071/` or authenticated `/batterys/my_batteries/` first.
  - If `bms_sn`: call `/bms/?bms_sn=BT104805025AXXN251004071` directly with app auth headers.
