# 闪充智行电池电量悬浮窗

本目录包含对闪充智行 Android APK `2.0.19` 的本地逆向取证，以及两个悬浮窗实现：

- `mac/`：macOS 桌面置顶小窗，支持每 1 分钟自动刷新和点击「查看电量」立即刷新。
- `android-floating-monitor/`：Android 顶部悬浮窗服务，支持每 1 分钟自动刷新和点击刷新。

两个实现都不内置账号或 token。Mac 端默认把本机配置保存到 `~/.sczx-battery-monitor/config.local.json`；也可以用环境变量 `SCZX_CONFIG` 指定其他路径。

## 关键逆向结论

- 生产 API Base URL：`https://manage.sczxnet.com:8000`
- 请求头：
  - `content-type: application/json`
  - `APP: scw`
  - `channel: app_android`
  - `token: <App-Token>`
  - `operator: <operator_storage>`，可选
- 自有电池列表：`GET /batterys/my_batteries/`
- 电池基础查询：`GET /batterys/inquiry/{SN}/`
- BMS 详情：`GET /bms/?bms_sn=<bms_sn>`
- 目标电池编码：`BT104805025AXXN251004071`

详细报告见 `docs/reverse-api.md`。

## macOS 运行

```sh
./mac/run.sh
```

首次运行后会出现置顶小窗和登录/配置窗口。直接在窗口里填写手机号，点击「获取验证码」，收到短信后输入验证码并点击「保存 Token」；登录成功后会生成/更新 `~/.sczx-battery-monitor/config.local.json`，并立即请求真实后端刷新电量。

登录/配置窗口里的「电池编码」可以手动输入，默认值是 `BT104805025AXXN251004071`。`BMS编码` 可以留空，程序会先从自有电池接口自动解析；如果已经知道 BMS 编码，也可以手动填入。

也可以走命令行短信登录流程生成同一份本机配置：

```sh
node tools/sczx_auth.js send-code <手机号>
node tools/sczx_auth.js login <手机号> <短信验证码>
node tools/sczx_api_probe.js
```

置顶小窗会展示剩余电量、状态、预计续航、压差、总压、电流、温度、GPS、SOH、循环次数、信号强度和 BMS 编码。点击「查看电量」会立即请求后端；程序也会按 `pollSeconds` 自动刷新，默认 60 秒。

现在 Mac 端会作为普通 GUI App 显示在菜单栏：

- 菜单「闪充电量」->「立即刷新」：立刻请求后端刷新电量。
- 菜单「闪充电量」->「设置 API 刷新时间...」：设置自动刷新秒数，最小 15 秒，设置会保存到本机偏好。
- 菜单「闪充电量」->「手机号登录...」：重新获取验证码并保存 token。
- 菜单「闪充电量」->「退出闪充电量」或面板里的「退出」：关闭程序。
- 菜单「窗口」->「显示悬浮窗」：如果误点关闭按钮隐藏了面板，可以重新显示。

## Android 使用

用 Android Studio 打开 `android-floating-monitor/`，安装到手机后：

1. 在 App 里填入 `token`、电池编码或 BMS 编码。
2. 授权「显示在其他应用上层」。
3. 点击「启动悬浮窗」。

Android 悬浮窗服务会在屏幕顶部显示电量，并每 60 秒自动刷新。
