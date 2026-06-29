# UniApp BMS JS Analysis

## Scope

APK: `uni.UNI064073C_1.3.30-release_副本.apk`

This analysis focuses on the uni-app business JavaScript under:

- `raw_apk/assets/apps/__UNI__064073C/www/`
- formatted extracted modules under `analysis/formatted-webpack-modules/`

Java/native code is mostly the DCloud/HBuilder shell, Weex/runtime, AMap SDK and Android bridge layer. Business logic is concentrated in the uni-app JS bundle.

## Key Decompiled Files

- `analysis/formatted-webpack-modules/bc66.js`: `pages/bmsIndex/bmsIndex.vue` script. Main BMS page: BLE scan/connect, battery polling, packet parsing, parameter setting.
- `analysis/formatted-webpack-modules/view-8d2d.js`: `pages/bmsIndex/bmsIndex.vue` render/template module.
- `analysis/formatted-webpack-modules/d280.js`: backend API wrappers.
- `analysis/formatted-webpack-modules/14a6.js`: axios/request wrapper.
- `analysis/formatted-webpack-modules/b511.js`: Vuex `user` module.
- `analysis/formatted-webpack-modules/46e9.js`: `App.vue` lifecycle and hot update.
- `analysis/formatted-webpack-modules/ce53.js`: Chinese i18n strings.
- `analysis/formatted-webpack-modules/cc5b.js`: English i18n strings.
- `analysis/formatted-webpack-modules/6559.js`: small BLE helper wrapper.

Original business bundle:

- `raw_apk/assets/apps/__UNI__064073C/www/app-service.js`
- `raw_apk/assets/apps/__UNI__064073C/www/app-view.js`
- `raw_apk/assets/apps/__UNI__064073C/www/app-config-service.js`

## App Structure

The app is a DCloud/uni-app application:

- App id: `__UNI__064073C`
- App name: `轻风BMS`
- Version: `1.3.30`
- Entry page: `pages/bmsIndex/bmsIndex`
- Other pages: login, register, change password, webview, map demo.

Route config is in `raw_apk/assets/apps/__UNI__064073C/www/app-config-service.js`.

## Main BMS Page

Main module: `analysis/formatted-webpack-modules/bc66.js`

Important state fields:

- Connection: `deviceId`, `serviceID`, `isConnected`, `deviceList`, `currentDeviceName`, `autoConnetDeviceName`, `autoConnetDeviceId`, `allowConnectOnHide`.
- Main battery telemetry: `Unit_Vol`, `Unit_Current`, `remainPercent`, `remainAh`, `healthPercent`, `Unit_num`, `Unit_Vol_Arry`.
- Cell voltage summary: `maxvol`, `minvol`, `avervol`, `Unit_Max_Num`, `Unit_Min_Num`.
- Temperature: `Unit_MOS_Temp`, `Unit_Temp_Temp`, `Unit_IN_Temp`.
- Capacity: `CurrentCapacity`, `DesignCapacity`, `remainAhStorage`, `remainPercentStorage`.
- Status: `batterStatusText`, `batterStatusFlag`, `restTime`, `AlarmArry`, `updateTime`.
- Protection parameters: over/under voltage thresholds, charge/discharge overcurrent thresholds, MOS temp thresholds.

## BLE Connection Flow

The BLE path is entirely in `bc66.js`.

1. `onShow()` calls `getUserInfo()`, enables auto-connect if `autoConnetDeviceName` exists, then starts `bluetooth()` if not connected.
2. `bluetooth()` opens the adapter with `uni.openBluetoothAdapter()`.
3. It checks adapter state and starts discovery with `uni.startBluetoothDevicesDiscovery({ powerLevel: "high" })`.
4. `uni.onBluetoothDeviceFound()` calls `uni.getBluetoothDevices()`, filters unnamed devices, and builds `deviceList`.
5. Auto-connect tries `autoConnetDeviceId` first, otherwise device name contains `autoConnetDeviceName`.
6. `connect(device, saveAuto)` calls `uni.createBLEConnection()`.
7. After connection, it stops discovery and calls `uni.getBLEDeviceServices()`.
8. It searches for a service UUID containing `FFE0` at substring position 4..8.
9. It takes `characteristics[0].uuid` as notify/write/read characteristic.
10. It enables notify through `notifyBLECharacteristicValueChange()`.
11. After 500 ms it starts a 1-second recursive polling timer `U(this)`, which calls `updateBluetooth()`.

Disconnect path:

- `disconnectBluetooth()` clears the timer, closes BLE connection, stops discovery, closes adapter, resets connection flags.
- `onHide()` disconnects unless `allowConnectOnHide` is enabled.
- `onUnload()` always disconnects.

## BLE Polling

`updateBluetooth()` sends cyclic command groups:

- On `pageIndex == 0`: sends `cm.updateBluetooth1`, `2`, `3`, `4` in rotation.
- On `pageIndex == 1`: alternates `cm.updateBluetooth5` and `6`.

The actual `cm` byte arrays are referenced as `n("f641")` but are not present as normal plaintext modules in the extracted JS chunks. They appear to be hidden by DCloud app confusion/encryption (`app-confusion.js` / manifest `confusion`). The caller logic and parameter patching are visible, but the full original command table is not plain in `app-service.js` or `app-view.js`.

## Packet Assembly And Validation

Incoming BLE notify data is handled by `uni.onBLECharacteristicValueChange()`.

Packet handling:

- Notify bytes are converted to `aa-bb-cc` hex string.
- 20-byte BLE chunks are accumulated in global array `w` while `S == 1`.
- A final non-20-byte chunk closes the packet and triggers parsing.
- `w[2]` is the main packet type / command code.

Helpers:

- `A(str)`: char to hex string, used when writing 24-char Bluetooth code.
- `P(hex)`: hex byte to char, used when reading Bluetooth code.
- `E(bytes, len)`: additive checksum helper.
- `I(bytes, len)`: CRC-16 style check helper.
- `$ (bytes, len)`: writes a two-byte complement checksum into `len - 3` and `len - 2`.
- `sendInstruction()`: writes BLE data in 18-byte chunks with `writeType: "write"`.
- `sendInstruction1()`: writes in 44-byte chunks with `writeType: "writeNoResponse"`.

## Packet Types

### `w[2] == 0x83` / `131`

Protection setting packet. It reads:

- `w[10..15]`: cell overvoltage protect, recovery, delay.
- `w[30..35]`: cell undervoltage protect, recovery, delay.
- `w[50..55]`: charge overcurrent protect value and delay.
- `w[60..65]`: discharge overcurrent protect value and delay.

Scaling:

- Voltage thresholds are raw integer values.
- Voltage delay is divided by `2`.
- Current value is divided by `100`.
- Current delay is divided by `4`.

### `w[2] == 0xCA` / `202`

Total charge/discharge packet:

- Updates `totalInput`.
- Updates `totalOutput`.

The code builds large integer-like values from byte offsets `5..8` and `9..12`, then divides by `1000` and keeps one decimal place.

### `w[2] == 0x18` / `24`

Bluetooth code packet:

- Reads bytes `w[3]` through `w[26]`.
- Converts each byte to char through `P()`.
- Stores result in `BT_ID`.

### `w[2] == 0x3A` / `58`

Main battery telemetry packet.

Parsed fields:

- Total voltage: `(w[3] * 256 + w[4]) / 100`
- Cell count: `w[5] * 256 + w[6]`
- SOC percent: `w[7] * 256 + w[8]`
- Remaining Ah: `(w[9] * 256 + w[10]) / 100`
- Health percent: `w[11] * 256 + w[12]`
- Current raw: `w[13] * 256 + w[14]`
- Temperatures: `w[15..20]`, with `> 100` converted through `100 - value`
- Cell voltages: from `w[21]`, two bytes per cell, divided by `1000`

Current/status:

- Raw current `0`: status is at rest.
- Raw current positive and `< 25536`: charging; current is `raw / 100`.
- Otherwise current is treated as signed negative through `(raw - 65536) / 100`; status is discharging.
- UI stores absolute current in `Unit_Current`, while `batterStatusText` and `restTime` keep direction.

Derived values:

- `maxvol` and `minvol` are computed by sorting cell voltage arrays.
- `avervol` actually stores voltage spread: `maxvol - minvol`.
- `CurrentCapacity = remainAh / remainPercent * 100`.
- `DesignCapacity = CurrentCapacity / (healthPercent / 100)`.
- Last known `remainPercent`, `remainAh`, and `updateTime` are stored in local storage.

### `w[2] == 0x07` / `7`

Alarm bit packet. It maps bits to:

- Charge overcurrent.
- Discharge overcurrent.
- Short circuit protection.
- High charge temperature.
- High discharge temperature.
- Low charge temperature.
- Low discharge temperature.
- Charge MOS broken.
- Discharge MOS broken.
- Cell overvoltage protection.
- Cell undervoltage protection.

Result is stored in `AlarmArry`.

## Control Commands

Visible command handlers patch values into `this.cm.*` command arrays, recalculate checksum, then call `sendInstruction()` or `sendInstruction1()`.

Main command groups:

- Bluetooth code and auto-connect name:
  - `Bms_BT_ID_confirm()`
  - `Bms_BT_NAME_confirm()`
- MOS / switch commands:
  - charge MOS on/off
  - discharge MOS on/off
  - balancing/equalization on/off
  - fan on/off
  - alarm clear
  - charge matching on/off
  - sleep/restart/reinit
- Voltage protection:
  - overvoltage value/recovery/delay
  - undervoltage value/recovery/delay
- Current protection:
  - charge overcurrent value/delay
  - discharge overcurrent value/delay
- Temperature protection:
  - MOS over/recover temp
  - internal over/recover temp
  - charge/discharge high/low temp thresholds and recoveries
- Capacity:
  - design capacity
  - current/actual capacity
- Cell count:
  - supports 20S and 16S command families, and can set actual series count.

Scaling while sending:

- Current values are multiplied by `100`.
- Current delay values are multiplied by `4`.
- Voltage delay values are multiplied by `2`.
- MOS temperatures are converted through `10 * celsius + 2731`.
- Capacity values are multiplied by `100`.
- Most two-byte fields are written high byte at `[9]`, low byte at `[10]`.
- Some temperature families write high/low bytes at `[12]`, `[13]` and use additive checksum `E()`.

## Backend And Auth

Backend base URL:

- `https://nas.navbar.top:8363`

API wrapper `d280.js` exposes:

- `/login`
- `/logout`
- `/register`
- `/captchaImage`
- `/validEmail`
- `/getInfo`
- `/notice`
- `/admin`
- `/admin/adminDetail`
- `/admin/adminSave`
- `/system/user/resetPwd`
- `/system/user/profile/updatePwd`
- `https://nas.navbar.top:507/chcp.json`

`14a6.js` request wrapper:

- Adds `Authorization: Bearer <token>`.
- Adds `orgCode` if present in store permission state.
- Converts request bodies based on method and `type`.
- Handles `401` by prompting re-login and dispatching `user/logOut`.

`b511.js` user store:

- Saves token into local storage.
- Fetches user info, roles, permissions.
- Redirects to `/pages/login/login` on logout.

## Hot Update And Exit Tracking

`46e9.js` (`App.vue`) does:

- On launch, calls `https://nas.navbar.top:507/chcp.json?timestamp=...`.
- If remote `version` differs and `wgtUrl` exists, downloads and installs the wgt, then restarts.
- On exit, if token/device data exists, it tries to get location and sends a WXPusher message containing current device, remaining percent, update time and location.

Local hot-update config exists at:

- `raw_apk/assets/apps/__UNI__064073C/www/static/chcp.json`

## Business Interpretation

This is primarily a Bluetooth BMS dashboard and configuration app:

- It reads live battery telemetry from BLE.
- It estimates capacity, power, SOC, health, cell voltage spread, temperatures and charge/discharge status.
- It keeps the last known SOC/Ah/update time for offline display.
- It exposes paid/admin-gated configuration commands for protection thresholds and BMS switches.
- It uses a cloud backend for login, registration, token refresh and account gating, but real battery data appears to be local BLE rather than backend-driven.

## Important Limitation

The main command byte-array table `cm` is not recoverable as plaintext from `app-service.js`/`app-view.js`. The calling code shows how values are patched and checksummed, but the base arrays are hidden behind `n("f641")`, while the `f641` module is absent from normal module tables. Given `app-confusion.js` and `manifest.json` `plus.confusion`, this is likely protected by DCloud app confusion.
