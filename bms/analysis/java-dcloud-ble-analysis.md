# Android Java / DCloud BLE Analysis

## Summary

The APK has been decompiled with both apktool and JADX:

- apktool output: `decompiled/apktool/`
- JADX Java output: `decompiled/jadx/sources/`
- JADX resources: `decompiled/jadx/resources/`

The Android package is `uni.UNI064073C`. The Java layer is a DCloud/uni-app shell plus SDK libraries. I did not find BMS protocol parsing in app-owned Java classes.

## App-Owned Java Package

`decompiled/jadx/sources/uni/UNI064073C/` contains only generated/shell files:

- `BuildConfig.java`
- `C3448R.java`
- `CustomTrustMgr.java`

`BuildConfig` identifies the package and release build. `CustomTrustMgr` is a permissive `X509TrustManager`. Neither contains BLE or BMS frame parsing logic.

## BLE Bridge

The Java BLE implementation is DCloud runtime code:

- `decompiled/jadx/sources/io/dcloud/feature/bluetooth/BluetoothFeature.java`
- `decompiled/jadx/sources/io/dcloud/feature/bluetooth/BluetoothBaseAdapter.java`
- `decompiled/jadx/sources/io/dcloud/feature/bluetooth/BluetoothOver21.java`
- `decompiled/jadx/sources/io/dcloud/feature/bluetooth/BluetoothUnder21.java`

This layer implements the uni-app Bluetooth API surface:

- `openBluetoothAdapter`
- `startBluetoothDevicesDiscovery`
- `getBluetoothDevices`
- `createBLEConnection`
- `getBLEDeviceServices`
- `getBLEDeviceCharacteristics`
- `notifyBLECharacteristicValueChange`
- `readBLECharacteristicValue`
- `writeBLECharacteristicValue`
- `onBLECharacteristicValueChange`
- `onBLEConnectionStateChange`

`BluetoothBaseAdapter` converts outgoing JS hex strings to bytes with `hexToByte`, writes them to a `BluetoothGattCharacteristic`, and converts incoming bytes back to uppercase hex strings with `bytesToHexString`. It does not interpret BMS payload fields.

## BMS Protocol Location

BMS parsing is in the uni-app JS page module:

- `analysis/formatted-webpack-modules/bc66.js`

Visible packet handlers include:

- `0x3A`: main telemetry, voltage/current/SOC/cell voltage/temperature.
- `0x07`: alarm bits.
- `0x83`: protection settings.
- `0xCA`: total charge/discharge counters.
- `0x18`: Bluetooth code.

The original byte command table is referenced as `n("f641")` / `cm`. This module is absent from plaintext webpack modules and appears protected by DCloud confusion:

- `raw_apk/assets/apps/__UNI__064073C/www/app-confusion.js`
- `raw_apk/assets/apps/__UNI__064073C/www/manifest.json` `plus.confusion`

So the reconstructed source keeps command construction replaceable rather than claiming exact recovery of the hidden command arrays.
