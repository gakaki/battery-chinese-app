Object.defineProperty(exports, "__esModule", {
    value: !0
}),
exports.writeBLECharacteristicValue = exports.stopBluetoothDevicesDiscovery = exports.startBluetoothDevicesDiscovery = exports.readBLECharacteristicValue = exports.openBluetoothAdapter = exports.onBLECharacteristicValueChange = exports.notifyBLECharacteristicValueChange = exports.getBluetoothDevices = exports.getBluetoothAdapterState = exports.getBLEDeviceServices = exports.getBLEDeviceCharacteristics = exports.createBLEConnection = exports.closeBluetoothAdapter = void 0;
getApp();
exports.notifyBLECharacteristicValueChange = function(e, t, o) {
    return new Promise((function(n, c) {
        uni.notifyBLECharacteristicValueChange({
            deviceId: e,
            serviceId: t,
            characteristicId: o,
            state: !0,
            success: function(e) {
                n(e),
                console.log("notifyBLECharacteristicValueChange-success", e)
            },
            fail: function(e) {
                console.log("notifyBLECharacteristicValueChange-fail", e)
            }
        })
    }))
};
exports.readBLECharacteristicValue = function(e, t, o) {
    return new Promise((function(n, c) {
        return uni.readBLECharacteristicValue({
            characteristicId: e,
            deviceId: t,
            serviceId: o,
            success: function(e) {},
            fail: function(e) {
                c(e)
            }
        })
    }))
};