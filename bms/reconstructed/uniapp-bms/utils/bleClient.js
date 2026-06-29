import { bytesToArrayBuffer, toBytes } from "./bmsProtocol";

export function delay(ms) {
  return new Promise((resolve) => setTimeout(resolve, ms));
}

export function uniCall(name, options = {}) {
  return new Promise((resolve, reject) => {
    uni[name]({
      ...options,
      success: resolve,
      fail: reject
    });
  });
}

function getDeviceName(device) {
  return device.name || device.localName || "";
}

function isNotifyCharacteristic(item) {
  const props = item.properties || {};
  return Boolean(props.notify || props.indicate);
}

function isWritableCharacteristic(item) {
  const props = item.properties || {};
  return Boolean(props.write || props.writeNoResponse);
}

export class BleClient {
  constructor(options = {}) {
    this.options = options;
    this.devices = [];
    this.connected = false;
    this.deviceId = "";
    this.serviceId = "";
    this.notifyCharacteristicId = "";
    this.writeCharacteristicId = "";
    this.filterName = "";
    this._deviceFoundHandler = this._handleDeviceFound.bind(this);
    this._valueHandler = this._handleValueChange.bind(this);
    this._connectionHandler = this._handleConnectionChange.bind(this);
  }

  async openAdapter() {
    await uniCall("openBluetoothAdapter");
    uni.onBluetoothDeviceFound(this._deviceFoundHandler);
    uni.onBLECharacteristicValueChange(this._valueHandler);
    uni.onBLEConnectionStateChange(this._connectionHandler);
    return uniCall("getBluetoothAdapterState");
  }

  async startDiscovery(filterName = "") {
    this.devices = [];
    this.filterName = filterName;
    await uniCall("startBluetoothDevicesDiscovery", {
      allowDuplicatesKey: false,
      powerLevel: "high"
    });
    return this.devices;
  }

  async stopDiscovery() {
    try {
      await uniCall("stopBluetoothDevicesDiscovery");
    } catch (error) {
      return error;
    }
    return null;
  }

  async refreshDevices() {
    const result = await uniCall("getBluetoothDevices");
    (result.devices || []).forEach((device) => this._appendDevice(device));
    return this.devices;
  }

  async scan(filterName = "", duration = 1200) {
    await this.openAdapter();
    await this.startDiscovery(filterName);
    await delay(duration);
    return this.refreshDevices();
  }

  async connect(device) {
    const deviceId = typeof device === "string" ? device : device.deviceId;
    if (!deviceId) throw new Error("缺少 deviceId");

    await uniCall("createBLEConnection", { deviceId });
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

  async enableNotify() {
    if (!this.deviceId || !this.serviceId || !this.notifyCharacteristicId) {
      throw new Error("蓝牙通知参数不完整");
    }
    return uniCall("notifyBLECharacteristicValueChange", {
      deviceId: this.deviceId,
      serviceId: this.serviceId,
      characteristicId: this.notifyCharacteristicId,
      state: true
    });
  }

  async write(bytes, options = {}) {
    const settings = {
      chunkSize: 18,
      writeType: "write",
      ...options
    };
    const data = toBytes(bytes);
    for (let offset = 0; offset < data.length; offset += settings.chunkSize) {
      const chunk = data.slice(offset, offset + settings.chunkSize);
      await uniCall("writeBLECharacteristicValue", {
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
        await uniCall("closeBLEConnection", { deviceId: this.deviceId });
      } catch (error) {}
    }
    try {
      await uniCall("closeBluetoothAdapter");
    } catch (error) {}
    this.connected = false;
    this.deviceId = "";
    this.serviceId = "";
    this.notifyCharacteristicId = "";
    this.writeCharacteristicId = "";
  }

  async _findFfe0ServiceAndCharacteristics(deviceId) {
    const serviceResult = await uniCall("getBLEDeviceServices", { deviceId });
    const service = (serviceResult.services || []).find((item) => {
      const uuid = String(item.uuid || "").toUpperCase();
      return uuid.indexOf("FFE0") >= 0;
    });
    if (!service) throw new Error("未找到 FFE0 服务");

    const characteristicResult = await uniCall("getBLEDeviceCharacteristics", {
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

  _handleDeviceFound(result) {
    (result.devices || []).forEach((device) => this._appendDevice(device));
    if (typeof this.options.onDevices === "function") {
      this.options.onDevices(this.devices.slice());
    }
  }

  _appendDevice(device) {
    const displayName = getDeviceName(device);
    if (!displayName || displayName === "未知设备") return;
    if (this.filterName && displayName.indexOf(this.filterName) < 0) return;

    const found = this.devices.find((item) => item.deviceId === device.deviceId);
    if (found) {
      Object.assign(found, device, { displayName });
      return;
    }
    this.devices.push({ ...device, displayName });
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
