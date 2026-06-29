const protocol = require("../../utils/bmsProtocol");
const { BleClient } = require("../../utils/bleClient");

const EMPTY_TELEMETRY = {
  voltage: 0,
  seriesCount: 0,
  soc: 0,
  remainingAh: 0,
  healthPercent: 0,
  current: 0,
  signedCurrent: 0,
  statusText: "静置",
  statusFlag: 0,
  restTime: "",
  temperatures: { internal: 0, sensor: 0, mos: 0 },
  cellVoltages: [],
  maxVoltage: 0,
  minVoltage: 0,
  spreadVoltage: 0,
  maxVoltageCell: 0,
  minVoltageCell: 0,
  currentCapacity: 0,
  designCapacity: 0
};

function nowText() {
  const date = new Date();
  const pad = (value) => String(value).padStart(2, "0");
  return date.getFullYear() + "-" + pad(date.getMonth() + 1) + "-" + pad(date.getDate()) + " " + pad(date.getHours()) + ":" + pad(date.getMinutes()) + ":" + pad(date.getSeconds());
}

function makeCells(telemetry) {
  const values = telemetry.cellVoltages || [];
  return values.map((value, index) => {
    let level = "normal";
    if (value === telemetry.maxVoltage && telemetry.maxVoltage !== telemetry.minVoltage) level = "high";
    if (value === telemetry.minVoltage && telemetry.maxVoltage !== telemetry.minVoltage) level = "low";
    return {
      index: index + 1,
      value: Number(value || 0).toFixed(3),
      level
    };
  });
}

Page({
  data: {
    isConnected: false,
    isScanning: false,
    showDeviceModal: false,
    autoPoll: true,
    statusLine: "等待扫描附近 BMS 设备",
    devices: [],
    currentDeviceName: "",
    serviceId: "",
    writeCharacteristicId: "",
    telemetry: EMPTY_TELEMETRY,
    cells: [],
    settings: {},
    alarms: [],
    totalInput: "",
    totalOutput: "",
    btCode: "",
    updateTime: wx.getStorageSync("updateTime") || ""
  },

  onLoad() {
    this.packetAssembler = protocol.createPacketAssembler();
    this.pollIndex = 0;
    this.ble = new BleClient({
      onDevices: (devices) => this.setData({ devices }),
      onValue: (value) => this.handleNotify(value),
      onConnectionChange: (event) => {
        if (!event.connected) {
          this.clearPollTimer();
          this.setData({
            isConnected: false,
            statusLine: "连接已断开",
            serviceId: "",
            writeCharacteristicId: ""
          });
        }
      }
    });
  },

  onUnload() {
    this.handleDisconnect();
  },

  onHide() {
    this.clearPollTimer();
  },

  onShow() {
    if (this.data.isConnected && this.data.autoPoll) this.startPollTimer();
  },

  onPullDownRefresh() {
    this.handlePollOnce().finally(() => wx.stopPullDownRefresh());
  },

  async handleScan() {
    this.setData({
      isScanning: true,
      showDeviceModal: true,
      statusLine: "正在扫描有名称的蓝牙设备..."
    });
    try {
      const devices = await this.ble.discoverNamedDevices();
      this.setData({
        devices,
        statusLine: devices.length ? "请选择设备连接" : "未发现有名称的设备"
      });
    } catch (error) {
      this.setData({ statusLine: this.errorText(error) });
      wx.showToast({ title: "蓝牙扫描失败", icon: "none" });
    } finally {
      this.setData({ isScanning: false });
    }
  },

  async handleSelectDevice(event) {
    const index = Number(event.currentTarget.dataset.index);
    const device = this.data.devices[index];
    if (!device) return;
    this.setData({
      showDeviceModal: false,
      statusLine: "正在连接 " + device.displayName + "..."
    });
    try {
      const ids = await this.ble.connect(device);
      this.packetAssembler.reset();
      this.setData({
        isConnected: true,
        currentDeviceName: device.displayName,
        serviceId: ids.serviceId,
        writeCharacteristicId: ids.writeCharacteristicId,
        statusLine: "已连接，等待 BMS 数据"
      });
      wx.setStorageSync("lastDeviceName", device.displayName);
      await this.handlePollOnce();
      if (this.data.autoPoll) this.startPollTimer();
    } catch (error) {
      this.setData({ statusLine: this.errorText(error), isConnected: false });
      wx.showToast({ title: "连接失败", icon: "none" });
    }
  },

  handleCloseModal() {
    this.setData({ showDeviceModal: false });
    this.ble.stopDiscovery();
  },

  noop() {},

  async handleDisconnect() {
    this.clearPollTimer();
    if (this.ble) await this.ble.disconnect();
    if (this.packetAssembler) this.packetAssembler.reset();
    this.setData({
      isConnected: false,
      statusLine: "已断开",
      serviceId: "",
      writeCharacteristicId: ""
    });
  },

  handleAutoPollChange(event) {
    const autoPoll = Boolean(event.detail.value);
    this.setData({ autoPoll });
    if (autoPoll && this.data.isConnected) this.startPollTimer();
    if (!autoPoll) this.clearPollTimer();
  },

  startPollTimer() {
    this.clearPollTimer();
    this.pollTimer = setInterval(() => {
      this.handlePollOnce();
    }, 1000);
  },

  clearPollTimer() {
    if (this.pollTimer) {
      clearInterval(this.pollTimer);
      this.pollTimer = null;
    }
  },

  async handlePollOnce() {
    if (!this.data.isConnected) return;
    const command = protocol.POLL_COMMANDS[this.pollIndex % protocol.POLL_COMMANDS.length];
    this.pollIndex += 1;
    this.packetAssembler.begin();
    await this.ble.write(command.bytes);
    this.setData({ statusLine: "已发送：" + command.name });
  },

  handleNotify(value) {
    const parsed = this.packetAssembler.push(value);
    if (!parsed) return;
    if (!parsed.ok) {
      this.setData({ statusLine: parsed.error || "数据包校验失败" });
      return;
    }
    this.applyPacket(parsed);
  },

  applyPacket(packet) {
    const updateTime = nowText();
    const next = { updateTime, statusLine: "收到 " + packet.typeHex + " 数据" };
    if (packet.kind === "telemetry") {
      next.telemetry = packet.data;
      next.cells = makeCells(packet.data);
      wx.setStorageSync("remainPercentStorage", packet.data.soc);
      wx.setStorageSync("remainAhStorage", packet.data.remainingAh);
    }
    if (packet.kind === "alarms") {
      next.alarms = packet.data.alarms;
    }
    if (packet.kind === "totalCounters") {
      next.totalInput = packet.data.totalInput;
      next.totalOutput = packet.data.totalOutput;
    }
    if (packet.kind === "btCode") {
      next.btCode = packet.data.btCode;
    }
    if (packet.kind === "protectionSettings") {
      next.settings = packet.data;
    }
    wx.setStorageSync("updateTime", updateTime);
    this.setData(next);
  },

  errorText(error) {
    if (!error) return "未知错误";
    return error.errMsg || error.message || String(error);
  }
});
