const { bytesToArrayBuffer, toBytes } = require("./bmsProtocol");

function promisifyWx(name, options) {
  return new Promise((resolve, reject) => {
    wx[name](Object.assign({}, options, {
      success: resolve,
      fail: reject
    }));
  });
}

function delay(ms) {
  return new Promise((resolve) => setTimeout(resolve, ms));
}

function isNotifyCharacteristic(item) {
  const props = item.properties || {};
  return Boolean(props.notify || props.indicate);
}

function isWritableCharacteristic(item) {
  const props = item.properties || {};
  return Boolean(props.write || props.writeNoResponse);
}

function normalizeName(device) {
  return device.name || device.localName || "";
}

class BleClient {
  constructor(options) {
    this.options = options || {};
    this.devices = [];
    this.connected = false;
    this.deviceId = "";
    this.serviceId = "";
    this.notifyCharacteristicId = "";
    this.writeCharacteristicId = "";
    this._deviceFoundHandler = this._handleDeviceFound.bind(this);
    this._valueHandler = this._handleValueChange.bind(this);
    this._connectionHandler = this._handleConnectionChange.bind(this);
  }

  async openAdapter() {
    await promisifyWx("openBluetoothAdapter");
    wx.onBluetoothDeviceFound(this._deviceFoundHandler);
    wx.onBLECharacteristicValueChange(this._valueHandler);
    wx.onBLEConnectionStateChange(this._connectionHandler);
    return promisifyWx("getBluetoothAdapterState");
  }

  async startDiscovery(filterName) {
    this.devices = [];
    this.filterName = filterName || "";
    await promisifyWx("startBluetoothDevicesDiscovery", {
      allowDuplicatesKey: false,
      powerLevel: "high"
    });
    return this.devices;
  }

  async stopDiscovery() {
    try {
      await promisifyWx("stopBluetoothDevicesDiscovery");
    } catch (error) {
      return error;
    }
    return null;
  }

  async refreshDevices() {
    const result = await promisifyWx("getBluetoothDevices");
    (result.devices || []).forEach((device) => this._appendDevice(device));
    return this.devices;
  }

  async discoverNamedDevices(filterName) {
    await this.openAdapter();
    await this.startDiscovery(filterName);
    await delay(900);
    return this.refreshDevices();
  }

  async connect(device) {
    const deviceId = typeof device === "string" ? device : device.deviceId;
    if (!deviceId) throw new Error("缺少 deviceId");
    await promisifyWx("createBLEConnection", { deviceId });
    this.connected = true;
    this.deviceId = deviceId;
    await this.stopDiscovery();
    const ids = await this._findFfe0ServiceAndCharacteristics(deviceId);
    this.serviceId = ids.serviceId;
    this.notifyCharacteristicId = ids.notifyCharacteristicId;
    this.writeCharacteristicId = ids.writeCharacteristicId;
    await this.enableNotify();
    return {
      deviceId: this.deviceId,
      serviceId: this.serviceId,
      notifyCharacteristicId: this.notifyCharacteristicId,
      writeCharacteristicId: this.writeCharacteristicId
    };
  }

  async _findFfe0ServiceAndCharacteristics(deviceId) {
    const serviceResult = await promisifyWx("getBLEDeviceServices", { deviceId });
    const service = (serviceResult.services || []).find((item) => String(item.uuid || "").toUpperCase().indexOf("FFE0") >= 0);
    if (!service) throw new Error("未找到 FFE0 服务");

    const characteristicResult = await promisifyWx("getBLEDeviceCharacteristics", {
      deviceId,
      serviceId: service.uuid
    });
    const characteristics = characteristicResult.characteristics || [];
    const notifyItem = characteristics.find(isNotifyCharacteristic) || characteristics[0];
    const writeItem = characteristics.find(isWritableCharacteristic) || notifyItem;
    if (!notifyItem || !writeItem) throw new Error("未找到可用特征值");

    return {
      serviceId: service.uuid,
      notifyCharacteristicId: notifyItem.uuid,
      writeCharacteristicId: writeItem.uuid
    };
  }

  async enableNotify() {
    if (!this.deviceId || !this.serviceId || !this.notifyCharacteristicId) {
      throw new Error("蓝牙通知参数不完整");
    }
    return promisifyWx("notifyBLECharacteristicValueChange", {
      deviceId: this.deviceId,
      serviceId: this.serviceId,
      characteristicId: this.notifyCharacteristicId,
      state: true
    });
  }

  async write(bytes, options) {
    const settings = Object.assign({ chunkSize: 18, writeType: "write" }, options || {});
    const data = toBytes(bytes);
    for (let offset = 0; offset < data.length; offset += settings.chunkSize) {
      const chunk = data.slice(offset, offset + settings.chunkSize);
      await promisifyWx("writeBLECharacteristicValue", {
        deviceId: this.deviceId,
        serviceId: this.serviceId,
        characteristicId: this.writeCharacteristicId,
        value: bytesToArrayBuffer(chunk),
        writeType: settings.writeType
      });
      await delay(20);
    }
  }

  async writeNoResponse(bytes) {
    return this.write(bytes, { chunkSize: 44, writeType: "writeNoResponse" });
  }

  async disconnect() {
    await this.stopDiscovery();
    if (this.deviceId) {
      try {
        await promisifyWx("closeBLEConnection", { deviceId: this.deviceId });
      } catch (error) {}
    }
    try {
      await promisifyWx("closeBluetoothAdapter");
    } catch (error) {}
    this.connected = false;
    this.deviceId = "";
    this.serviceId = "";
    this.notifyCharacteristicId = "";
    this.writeCharacteristicId = "";
  }

  _handleDeviceFound(result) {
    (result.devices || []).forEach((device) => this._appendDevice(device));
    if (typeof this.options.onDevices === "function") {
      this.options.onDevices(this.devices.slice());
    }
  }

  _appendDevice(device) {
    const name = normalizeName(device);
    if (!name) return;
    if (this.filterName && name.indexOf(this.filterName) < 0) return;
    const found = this.devices.find((item) => item.deviceId === device.deviceId);
    if (found) {
      Object.assign(found, device, { displayName: name });
      return;
    }
    this.devices.push(Object.assign({}, device, { displayName: name }));
  }

  _handleValueChange(event) {
    if (typeof this.options.onValue === "function") {
      this.options.onValue(event.value, event);
    }
  }

  _handleConnectionChange(event) {
    this.connected = Boolean(event.connected);
    if (!event.connected) {
      this.deviceId = "";
      this.serviceId = "";
      this.notifyCharacteristicId = "";
      this.writeCharacteristicId = "";
    }
    if (typeof this.options.onConnectionChange === "function") {
      this.options.onConnectionChange(event);
    }
  }
}

module.exports = {
  BleClient,
  promisifyWx,
  delay
};
