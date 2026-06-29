# Android 接入说明

Android 普通应用不能直接修改系统状态栏文字。可行方案是启动前台服务，用常驻通知标题显示 `99% 电池`。

## 需要的权限

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
```

## Service 注册

```xml
<service
    android:name=".BatteryMonitorService"
    android:exported="false"
    android:foregroundServiceType="dataSync" />
```

## 本地配置

在启动服务前写入 `SharedPreferences("mt_bms")`：

- `username`
- `password`
- `sid`
- `userkey`
- `key`
- `device_number`
- `device_id` 可选，服务会按设备号自动补

服务会在接口返回 `登录失效/重新登录` 时自动调用 `login`，保存新的 `sid/userkey`，重新发现设备，并重试一次读取。

真实账号密码不建议长期放在 Android 明文偏好里；生产版建议使用 Android Keystore 或加密偏好存储。这个示例为了能在手机端会话失效后自动恢复，需要能读取 `username/password`。
