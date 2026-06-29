# 明唐智互云 APK / H5 接口分析

## 下载来源

- 二维码：`https://bms.mtxnyjs.com/AppDownload/index.html`
- Android 下载入口：`https://bms.mtxnyjs.com/index.php/company/v1.0/login/getAndroidAppUrlDownload`
- APK：`https://bmsdownload.oss-cn-shenzhen.aliyuncs.com/appfile/mtxny_ibms_v1_3_5_202508200839.apk`
- 包名：`com.mtxny.ibms`
- APK SHA-256：`34b72edc7789be1cffb59974701cd6304961271c75b69d1c63171d9a8bc2aa8a`

## 主域名与签名

- 原生 API base：`https://app.mtbms.com:883/index.php/app/v1.0/`
- H5 BMS 页面：`https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/BMSWrapper?...`
- 请求格式：`POST` + `application/x-www-form-urlencoded`
- 通用参数：`sid`, `key`, `temptime`, `apiversions=v1.0`, `lang`
- H5 额外参数：`h5versions=mt_v1.1`
- `token`：按参数名排序，去掉空值，把 `key=value` 用 `&` 拼接，末尾追加 `userkey` 后 MD5 小写。

## 关键接口

- `POST login`
  - 参数：`username`, `password`, `loginDevice`, `loginDeviceType=1` 和通用参数。
  - 成功返回：`sid`, `userkey`。

- `POST device/getAppDeviceInfo`
  - 参数：`number`。
  - 用途：设备摘要、定位、首页电量。
  - 字段：`id`, `number`, `name`, `lat`, `lng`, `soc`, `app_show_soc`, `volt`, `chCur`, `dChCur`, `locatetime`, `imei`, `iccid`, `rssi`, `workState`。

- `POST device/appRealtimeInfo`
  - 参数：`device_id`。
  - 用途：H5 BMS 实时页；H5 每 15 秒刷新一次。
  - 静态字段线索：`lat`, `lng`, `volt`, `RTC`, `gpsTime`, `addinfo`, `theftState`, `config`，以及 BMS 实时状态字段。

- `POST device/appGetGraphData`
  - 参数：`devId`, `datetime`，可选 `action=prev|next`。
  - 注意：H5 URL 参数名叫 `device_id`，但传入的是设备 `number`；实测 `devId` 应优先使用设备号。
  - 用途：曲线/历史数据。
  - 字段：`bms.batV`, `bms.time`, `bms.leftPer`, `bms.leftSoc`, `bms.cc`, `bms.dcc`, `bms.maxV`, `bms.minV`, `bms.offsetV`, `bms.cellV`, `bms.maxIdx`, `bms.minIdx`, `bms.alarm`。

- `POST device/bmsAuth`
  - 参数：`device_id`。
  - 用途：显示/控制权限。
  - 字段：`appShow.app_show_soc`, `appShow.app_show_sur_cap`, `bmsConfig`, `authority`。

## 安全边界

只使用本人合法账号和本人授权设备。不要枚举设备号，不要复用他人 `sid/userkey`，不要调用控制类接口如 `device/sendcommand`, `device/appSendBmsController`, `device/appSendBmsConfig`。

## 本机实测

已用用户提供的合法账号登录成功，并自动发现 1 个设备。当前快照可获取：

- 电量：`97%`
- 剩余容量：`44.028Ah`
- 总电压：`66.64V`
- 充/放电电流：`0A / 0A`
- 单体最高/最低电压：`3.335V / 3.33V`
- 单体压差：`5mV`
- 单体电压数量：20 串
- 坐标字段：已返回，经纬度不在文档中明文写出
