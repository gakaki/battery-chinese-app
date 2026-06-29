// Decompiled webpack module 6559 from app-service.js
module.exports = function (e, t, n) {
  (function (e) {
    (Object.defineProperty(t, "__esModule", { value: !0 }),
      (t.writeBLECharacteristicValue =
        t.stopBluetoothDevicesDiscovery =
        t.startBluetoothDevicesDiscovery =
        t.readBLECharacteristicValue =
        t.openBluetoothAdapter =
        t.onBLECharacteristicValueChange =
        t.notifyBLECharacteristicValueChange =
        t.getBluetoothDevices =
        t.getBluetoothAdapterState =
        t.getBLEDeviceServices =
        t.getBLEDeviceCharacteristics =
        t.createBLEConnection =
        t.closeBluetoothAdapter =
          void 0),
      getApp(),
      (t.notifyBLECharacteristicValueChange = function (t, n, r) {
        return new Promise(function (a, i) {
          uni.notifyBLECharacteristicValueChange({
            deviceId: t,
            serviceId: n,
            characteristicId: r,
            state: !0,
            success: function (t) {
              (a(t),
                e(
                  "log",
                  "notifyBLECharacteristicValueChange-success",
                  t,
                  " at static/bms/utils/ble.js:15",
                ));
            },
            fail: function (t) {
              e(
                "log",
                "notifyBLECharacteristicValueChange-fail",
                t,
                " at static/bms/utils/ble.js:18",
              );
            },
          });
        });
      }),
      (t.readBLECharacteristicValue = function (e, t, n) {
        return new Promise(function (r, a) {
          return uni.readBLECharacteristicValue({
            characteristicId: e,
            deviceId: t,
            serviceId: n,
            success: function (e) {},
            fail: function (e) {
              a(e);
            },
          });
        });
      }));
  }).call(this, n("f3b9")["default"]);
};
