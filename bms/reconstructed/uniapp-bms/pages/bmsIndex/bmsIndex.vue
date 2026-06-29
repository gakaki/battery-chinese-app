<template>
  <view class="page">
    <view class="topbar">
      <view>
        <text class="app-title">轻风BMS</text>
        <text class="device-name">{{ currentDeviceName }}</text>
      </view>
      <view class="status-pill" :class="{ online: isConnected }">
        <text>{{ isConnected ? "已连接" : "未连接" }}</text>
      </view>
    </view>

    <view class="toolbar">
      <button class="tool-button primary" size="mini" @tap="clickBluetoothButton">
        {{ isScanning ? "扫描中" : "蓝牙" }}
      </button>
      <button class="tool-button" size="mini" :disabled="!isConnected" @tap="refreshNow">刷新</button>
      <button class="tool-button danger" size="mini" :disabled="!isConnected" @tap="disconnectBluetooth">断开</button>
    </view>

    <view class="summary-grid">
      <view class="summary-card accent-green">
        <text class="summary-label">SOC</text>
        <text class="summary-value">{{ battery.soc }}%</text>
        <progress class="soc-progress" :percent="battery.soc" stroke-width="8" activeColor="#1a936f" backgroundColor="#dce7e3" />
      </view>
      <view class="summary-card accent-blue">
        <text class="summary-label">总压</text>
        <text class="summary-value">{{ formatNumber(battery.totalVoltage, 2) }}V</text>
        <text class="summary-sub">{{ battery.seriesCount || "--" }} 串</text>
      </view>
      <view class="summary-card accent-orange">
        <text class="summary-label">电流</text>
        <text class="summary-value">{{ formatNumber(battery.current, 2) }}A</text>
        <text class="summary-sub">{{ battery.statusText }}{{ battery.restTime ? "，" + battery.restTime : "" }}</text>
      </view>
      <view class="summary-card accent-purple">
        <text class="summary-label">容量</text>
        <text class="summary-value">{{ formatNumber(battery.remainingAh, 2) }}Ah</text>
        <text class="summary-sub">SOH {{ battery.healthPercent || 0 }}%</text>
      </view>
    </view>

    <view class="tabs">
      <view
        v-for="tab in tabs"
        :key="tab.key"
        class="tab"
        :class="{ active: pageIndex === tab.key }"
        @tap="switchPage(tab.key)"
      >
        {{ tab.text }}
      </view>
    </view>

    <view v-if="pageIndex === 0" class="section">
      <view class="section-title">
        <text>电池状态</text>
        <text class="section-time">{{ battery.updateTime }}</text>
      </view>
      <view class="metrics">
        <view class="metric">
          <text class="metric-label">最高单体</text>
          <text class="metric-value">{{ battery.maxVoltageIndex }}# {{ formatNumber(battery.maxVoltage, 3) }}V</text>
        </view>
        <view class="metric">
          <text class="metric-label">最低单体</text>
          <text class="metric-value">{{ battery.minVoltageIndex }}# {{ formatNumber(battery.minVoltage, 3) }}V</text>
        </view>
        <view class="metric">
          <text class="metric-label">压差</text>
          <text class="metric-value">{{ formatNumber(battery.voltageSpread, 3) }}V</text>
        </view>
        <view class="metric">
          <text class="metric-label">当前容量</text>
          <text class="metric-value">{{ battery.currentCapacity || "--" }}Ah</text>
        </view>
        <view class="metric">
          <text class="metric-label">设计容量</text>
          <text class="metric-value">{{ battery.designCapacity || "--" }}Ah</text>
        </view>
        <view class="metric">
          <text class="metric-label">累计充电</text>
          <text class="metric-value">{{ battery.totalInput || "--" }}Ah</text>
        </view>
        <view class="metric">
          <text class="metric-label">累计放电</text>
          <text class="metric-value">{{ battery.totalOutput || "--" }}Ah</text>
        </view>
        <view class="metric">
          <text class="metric-label">蓝牙码</text>
          <text class="metric-value mono">{{ battery.bluetoothCode || "--" }}</text>
        </view>
      </view>

      <view class="temperature-row">
        <view class="temperature">
          <text class="metric-label">箱内</text>
          <text class="temp-value">{{ battery.boxTemperature }}℃</text>
        </view>
        <view class="temperature">
          <text class="metric-label">电芯</text>
          <text class="temp-value">{{ battery.cellTemperature }}℃</text>
        </view>
        <view class="temperature">
          <text class="metric-label">MOS</text>
          <text class="temp-value">{{ battery.mosTemperature }}℃</text>
        </view>
      </view>

      <view class="alarm-panel" :class="{ clear: !battery.alarms.length }">
        <text class="alarm-title">{{ battery.alarms.length ? "告警" : "无告警" }}</text>
        <view v-if="battery.alarms.length" class="alarm-list">
          <text v-for="alarm in battery.alarms" :key="alarm" class="alarm-chip">{{ alarm }}</text>
        </view>
      </view>
    </view>

    <view v-if="pageIndex === 1" class="section">
      <view class="section-title">
        <text>单体电压</text>
        <text class="section-time">{{ battery.cellVoltages.length }} 串</text>
      </view>
      <view class="cell-grid">
        <view
          v-for="(voltage, index) in battery.cellVoltages"
          :key="index"
          class="cell"
          :class="{ high: index + 1 === battery.maxVoltageIndex, low: index + 1 === battery.minVoltageIndex }"
        >
          <text class="cell-index">{{ index + 1 }}</text>
          <text class="cell-voltage">{{ formatNumber(voltage, 3) }}V</text>
        </view>
      </view>
    </view>

    <view v-if="pageIndex === 2" class="section">
      <view class="section-title">
        <text>保护参数</text>
        <text class="section-time">0x83</text>
      </view>
      <view class="metrics">
        <view v-for="item in protectionItems" :key="item.key" class="metric">
          <text class="metric-label">{{ item.label }}</text>
          <text class="metric-value">{{ formatNumber(item.value, item.decimals) }}{{ item.unit }}</text>
        </view>
      </view>
    </view>

    <view v-if="pageIndex === 3" class="section">
      <view class="section-title">
        <text>设备</text>
        <text class="section-time">BLE</text>
      </view>
      <view class="setting-row">
        <text class="setting-label">后台保持连接</text>
        <switch :checked="allowConnectOnHide" color="#1a936f" @change="allowConnectOnHideChange" />
      </view>
      <view class="input-row">
        <text class="setting-label">自动连接名称</text>
        <input class="text-input" :value="autoConnectDraft" placeholder="设备名称" @input="handleAutoConnectNameInput" />
        <button class="small-button" size="mini" @tap="saveAutoConnectName">保存</button>
      </view>
      <view class="device-facts">
        <text>deviceId: {{ deviceId || "--" }}</text>
        <text>serviceId: {{ serviceId || "--" }}</text>
        <text>notify: {{ notifyCharacteristicId || "--" }}</text>
        <text>write: {{ writeCharacteristicId || "--" }}</text>
      </view>
    </view>

    <view v-if="isDeviceListShow" class="overlay" @tap="hideDeviceList">
      <view class="device-sheet" @tap.stop>
        <view class="sheet-head">
          <text>选择设备</text>
          <button class="small-button" size="mini" @tap="handleRefresh">刷新</button>
        </view>
        <scroll-view class="device-list" scroll-y>
          <view v-if="!deviceList.length" class="empty">--</view>
          <view v-for="device in deviceList" :key="device.deviceId" class="device-item" @tap="selectDevice(device)">
            <text class="device-title">{{ device.displayName || device.name }}</text>
            <text class="device-id">{{ device.deviceId }}</text>
          </view>
        </scroll-view>
        <button class="cancel-button" @tap="handleCancel">取消</button>
      </view>
    </view>
  </view>
</template>

<script>
import { BleClient } from "../../utils/bleClient";
import {
  POLL_COMMANDS,
  createBatteryState,
  createPacketAssembler,
  createProtectionState
} from "../../utils/bmsProtocol";

const STORAGE_KEYS = {
  currentDeviceName: "currentDeviceName",
  autoConnectName: "autoConnetDeviceName",
  autoConnectId: "autoConnetDeviceId",
  allowConnectOnHide: "allowConnectOnHide",
  remainPercent: "remainPercentStorage",
  remainAh: "remainAhStorage",
  updateTime: "updateTime"
};

export default {
  data() {
    return {
      deviceId: "",
      serviceId: "",
      notifyCharacteristicId: "",
      writeCharacteristicId: "",
      isConnected: false,
      isScanning: false,
      isDeviceListShow: false,
      currentDeviceName: uni.getStorageSync(STORAGE_KEYS.currentDeviceName) || "--",
      autoConnectDeviceName: uni.getStorageSync(STORAGE_KEYS.autoConnectName) || "",
      autoConnectDeviceId: uni.getStorageSync(STORAGE_KEYS.autoConnectId) || "",
      autoConnectDraft: uni.getStorageSync(STORAGE_KEYS.autoConnectName) || "",
      allowConnectOnHide: Boolean(uni.getStorageSync(STORAGE_KEYS.allowConnectOnHide)),
      deviceList: [],
      pageIndex: 0,
      pollIndex: 0,
      pollTimer: null,
      ble: null,
      assembler: createPacketAssembler(),
      battery: {
        ...createBatteryState(),
        soc: Number(uni.getStorageSync(STORAGE_KEYS.remainPercent) || 0),
        remainingAh: Number(uni.getStorageSync(STORAGE_KEYS.remainAh) || 0),
        updateTime: uni.getStorageSync(STORAGE_KEYS.updateTime) || "--"
      },
      protection: createProtectionState(),
      tabs: [
        { key: 0, text: "总览" },
        { key: 1, text: "单体" },
        { key: 2, text: "保护" },
        { key: 3, text: "设备" }
      ]
    };
  },

  computed: {
    protectionItems() {
      return [
        { key: "ov", label: "单体过压", value: this.protection.cellOverVoltage, unit: "mV", decimals: 0 },
        { key: "ovr", label: "过压恢复", value: this.protection.cellOverVoltageRecovery, unit: "mV", decimals: 0 },
        { key: "ovd", label: "过压延时", value: this.protection.cellOverVoltageDelay, unit: "s", decimals: 1 },
        { key: "uv", label: "单体欠压", value: this.protection.cellUnderVoltage, unit: "mV", decimals: 0 },
        { key: "uvr", label: "欠压恢复", value: this.protection.cellUnderVoltageRecovery, unit: "mV", decimals: 0 },
        { key: "uvd", label: "欠压延时", value: this.protection.cellUnderVoltageDelay, unit: "s", decimals: 1 },
        { key: "coc", label: "充电过流", value: this.protection.chargeOverCurrent, unit: "A", decimals: 2 },
        { key: "cod", label: "充电过流延时", value: this.protection.chargeOverCurrentDelay, unit: "s", decimals: 1 },
        { key: "doc", label: "放电过流", value: this.protection.dischargeOverCurrent, unit: "A", decimals: 2 },
        { key: "dod", label: "放电过流延时", value: this.protection.dischargeOverCurrentDelay, unit: "s", decimals: 1 }
      ];
    }
  },

  onReady() {
    uni.setNavigationBarTitle({ title: "轻风BMS" });
  },

  onShow() {
    uni.setKeepScreenOn({ keepScreenOn: true });
    if (!this.ble) this.createBleClient();
    if (!this.isConnected && this.autoConnectDeviceName) {
      this.startBluetooth("自动连接中");
    }
  },

  onHide() {
    if (!this.allowConnectOnHide) {
      this.disconnectBluetooth();
    }
  },

  onUnload() {
    this.disconnectBluetooth();
  },

  onPullDownRefresh() {
    this.refreshNow().finally(() => uni.stopPullDownRefresh());
  },

  methods: {
    createBleClient() {
      this.ble = new BleClient({
        onDevices: (devices) => {
          this.deviceList = devices;
          this.tryAutoConnect(devices);
        },
        onValue: (value) => this.handleBleValue(value),
        onConnectionChange: (event) => {
          this.isConnected = Boolean(event.connected);
          if (!event.connected) this.stopPolling();
        }
      });
    },

    async clickBluetoothButton() {
      this.autoConnectDeviceName = "";
      this.autoConnectDeviceId = "";
      await this.startBluetooth();
    },

    async startBluetooth(title = "蓝牙搜索中") {
      if (!this.ble) this.createBleClient();
      this.stopPolling();
      this.isScanning = true;
      this.isDeviceListShow = true;
      uni.showLoading({ title });
      try {
        const devices = await this.ble.scan("", 900);
        this.deviceList = devices;
        this.tryAutoConnect(devices);
      } catch (error) {
        uni.showToast({ title: this.formatError(error, "蓝牙不可用"), icon: "none" });
      } finally {
        this.isScanning = false;
        uni.hideLoading();
      }
    },

    tryAutoConnect(devices) {
      if (this.isConnected || !this.autoConnectDeviceName) return;
      const target = this.autoConnectDeviceId
        ? devices.find((item) => item.deviceId === this.autoConnectDeviceId)
        : devices.find((item) => (item.displayName || item.name || "").indexOf(this.autoConnectDeviceName) >= 0);
      if (target) this.connectDevice(target, false);
    },

    async selectDevice(device) {
      await this.connectDevice(device, true);
    },

    async connectDevice(device, saveAuto) {
      try {
        uni.showLoading({ title: "连接中" });
        const ids = await this.ble.connect(device);
        const name = device.displayName || device.name || device.localName || "--";
        this.deviceId = ids.deviceId;
        this.serviceId = ids.serviceId;
        this.notifyCharacteristicId = ids.notifyCharacteristicId;
        this.writeCharacteristicId = ids.writeCharacteristicId;
        this.currentDeviceName = name;
        this.isConnected = true;
        this.isDeviceListShow = false;
        this.battery = { ...createBatteryState(), updateTime: this.battery.updateTime };
        uni.setStorageSync(STORAGE_KEYS.currentDeviceName, name);
        if (saveAuto) {
          this.autoConnectDeviceName = name;
          this.autoConnectDeviceId = ids.deviceId;
          this.autoConnectDraft = name;
          uni.setStorageSync(STORAGE_KEYS.autoConnectName, name);
          uni.setStorageSync(STORAGE_KEYS.autoConnectId, ids.deviceId);
        }
        this.startPolling();
        uni.showToast({ title: "连接成功", icon: "success" });
      } catch (error) {
        uni.showToast({ title: this.formatError(error, "连接失败"), icon: "none" });
      } finally {
        uni.hideLoading();
      }
    },

    async disconnectBluetooth() {
      this.stopPolling();
      if (this.ble) await this.ble.disconnect();
      this.isConnected = false;
      this.isScanning = false;
      this.isDeviceListShow = false;
    },

    startPolling() {
      this.stopPolling();
      this.pollOnce();
      this.pollTimer = setInterval(() => this.pollOnce(), 1000);
    },

    stopPolling() {
      if (this.pollTimer) {
        clearInterval(this.pollTimer);
        this.pollTimer = null;
      }
    },

    async pollOnce() {
      if (!this.isConnected || !this.ble) return;
      const command = POLL_COMMANDS[this.pollIndex % POLL_COMMANDS.length];
      this.pollIndex += 1;
      try {
        this.assembler.reset();
        await this.ble.write(command.bytes);
      } catch (error) {
        console.warn("poll failed", command.name, error);
      }
    },

    async refreshNow() {
      if (this.isConnected) {
        await this.pollOnce();
      } else {
        await this.startBluetooth();
      }
    },

    handleBleValue(value) {
      const parsed = this.assembler.push(value);
      if (!parsed) return;
      this.applyPacket(parsed);
    },

    applyPacket(packet) {
      if (packet.type === "crc-error" || packet.type === "invalid") return;
      if (packet.type === "main-status") {
        this.battery = { ...this.battery, ...packet.battery };
        this.saveLastBattery();
        return;
      }
      if (packet.type === "alarms") {
        this.battery = { ...this.battery, alarms: packet.alarms, updateTime: packet.updateTime };
        return;
      }
      if (packet.type === "protection") {
        this.protection = { ...this.protection, ...packet.protection };
        return;
      }
      if (packet.type === "totals") {
        this.battery = { ...this.battery, ...packet.totals };
        return;
      }
      if (packet.type === "bluetooth-code") {
        this.battery = { ...this.battery, bluetoothCode: packet.bluetoothCode };
      }
    },

    saveLastBattery() {
      uni.setStorageSync(STORAGE_KEYS.remainPercent, this.battery.soc);
      uni.setStorageSync(STORAGE_KEYS.remainAh, this.battery.remainingAh);
      uni.setStorageSync(STORAGE_KEYS.updateTime, this.battery.updateTime);
    },

    switchPage(index) {
      this.pageIndex = Number(index);
    },

    allowConnectOnHideChange(event) {
      this.allowConnectOnHide = Boolean(event.detail.value);
      uni.setStorageSync(STORAGE_KEYS.allowConnectOnHide, this.allowConnectOnHide);
    },

    handleAutoConnectNameInput(event) {
      this.autoConnectDraft = event.detail.value;
    },

    saveAutoConnectName() {
      this.autoConnectDeviceName = this.autoConnectDraft;
      this.autoConnectDeviceId = "";
      uni.setStorageSync(STORAGE_KEYS.autoConnectName, this.autoConnectDeviceName);
      uni.setStorageSync(STORAGE_KEYS.autoConnectId, "");
      uni.showToast({ title: "已保存", icon: "success" });
    },

    hideDeviceList() {
      this.isDeviceListShow = false;
    },

    async handleRefresh() {
      await this.startBluetooth();
    },

    async handleCancel() {
      this.isDeviceListShow = false;
      this.isScanning = false;
      if (this.ble) await this.ble.stopDiscovery();
    },

    formatNumber(value, digits = 2) {
      const numeric = Number(value);
      if (!Number.isFinite(numeric)) return "--";
      return numeric.toFixed(digits);
    },

    formatError(error, fallback) {
      if (!error) return fallback;
      return error.errMsg || error.message || fallback;
    }
  }
};
</script>

<style scoped>
.page {
  min-height: 100vh;
  padding: 22rpx;
  background: #f4f7f6;
  color: #182420;
  box-sizing: border-box;
}

.topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 18rpx;
}

.app-title {
  display: block;
  font-size: 38rpx;
  font-weight: 700;
}

.device-name {
  display: block;
  margin-top: 6rpx;
  color: #687a74;
  font-size: 24rpx;
}

.status-pill {
  min-width: 132rpx;
  height: 52rpx;
  line-height: 52rpx;
  text-align: center;
  border-radius: 8rpx;
  color: #7a4530;
  background: #ffe5d4;
  font-size: 24rpx;
}

.status-pill.online {
  color: #0e5e4a;
  background: #d9f0e7;
}

.toolbar {
  display: flex;
  gap: 14rpx;
  margin-bottom: 18rpx;
}

.tool-button,
.small-button,
.cancel-button {
  border-radius: 8rpx;
  background: #ffffff;
  color: #1d2b27;
  border: 1rpx solid #d8e0dc;
}

.tool-button {
  flex: 1;
}

.tool-button.primary {
  color: #ffffff;
  background: #1a936f;
  border-color: #1a936f;
}

.tool-button.danger {
  color: #9f2c2c;
}

.summary-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 16rpx;
}

.summary-card,
.section,
.device-sheet {
  border-radius: 8rpx;
  background: #ffffff;
  box-shadow: 0 10rpx 28rpx rgba(30, 53, 47, 0.08);
}

.summary-card {
  min-height: 172rpx;
  padding: 18rpx;
  border-top: 8rpx solid #1a936f;
  box-sizing: border-box;
}

.accent-blue {
  border-top-color: #2b6cb0;
}

.accent-orange {
  border-top-color: #d97706;
}

.accent-purple {
  border-top-color: #7c3aed;
}

.summary-label,
.metric-label,
.setting-label {
  display: block;
  color: #687a74;
  font-size: 24rpx;
}

.summary-value {
  display: block;
  margin-top: 12rpx;
  font-size: 44rpx;
  font-weight: 700;
}

.summary-sub {
  display: block;
  margin-top: 6rpx;
  color: #4f625c;
  font-size: 23rpx;
}

.soc-progress {
  margin-top: 12rpx;
}

.tabs {
  display: flex;
  margin: 22rpx 0 14rpx;
  padding: 6rpx;
  border-radius: 8rpx;
  background: #e8eeeb;
}

.tab {
  flex: 1;
  height: 58rpx;
  line-height: 58rpx;
  text-align: center;
  border-radius: 8rpx;
  color: #5d706a;
  font-size: 25rpx;
}

.tab.active {
  color: #ffffff;
  background: #162b25;
}

.section {
  padding: 20rpx;
  margin-bottom: 26rpx;
}

.section-title {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16rpx;
  font-size: 30rpx;
  font-weight: 700;
}

.section-time {
  color: #687a74;
  font-size: 23rpx;
  font-weight: 400;
}

.metrics {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 14rpx;
}

.metric {
  min-height: 96rpx;
  padding: 14rpx;
  border-radius: 8rpx;
  background: #f7faf8;
  box-sizing: border-box;
}

.metric-value {
  display: block;
  margin-top: 8rpx;
  font-size: 27rpx;
  font-weight: 650;
}

.mono {
  font-family: ui-monospace, SFMono-Regular, Menlo, monospace;
  font-size: 22rpx;
  word-break: break-all;
}

.temperature-row {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 14rpx;
  margin-top: 14rpx;
}

.temperature {
  padding: 16rpx;
  border-radius: 8rpx;
  background: #fff8ed;
}

.temp-value {
  display: block;
  margin-top: 8rpx;
  font-size: 31rpx;
  font-weight: 700;
}

.alarm-panel {
  margin-top: 14rpx;
  padding: 16rpx;
  border-radius: 8rpx;
  background: #fff0f0;
  color: #9f2c2c;
}

.alarm-panel.clear {
  background: #eef8f3;
  color: #0e5e4a;
}

.alarm-title {
  display: block;
  font-weight: 700;
  margin-bottom: 10rpx;
}

.alarm-list {
  display: flex;
  flex-wrap: wrap;
  gap: 10rpx;
}

.alarm-chip {
  padding: 8rpx 12rpx;
  border-radius: 8rpx;
  background: #ffffff;
  font-size: 23rpx;
}

.cell-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 12rpx;
}

.cell {
  min-height: 88rpx;
  padding: 12rpx;
  border-radius: 8rpx;
  background: #f7faf8;
  border: 1rpx solid #e1e8e5;
  box-sizing: border-box;
}

.cell.high {
  background: #fff6e6;
  border-color: #f1b85b;
}

.cell.low {
  background: #eef5ff;
  border-color: #80aee9;
}

.cell-index,
.cell-voltage {
  display: block;
}

.cell-index {
  color: #687a74;
  font-size: 22rpx;
}

.cell-voltage {
  margin-top: 8rpx;
  font-size: 24rpx;
  font-weight: 650;
}

.setting-row,
.input-row {
  display: flex;
  align-items: center;
  min-height: 78rpx;
  border-bottom: 1rpx solid #edf2f0;
}

.setting-row {
  justify-content: space-between;
}

.input-row {
  gap: 12rpx;
}

.text-input {
  flex: 1;
  min-width: 0;
  height: 64rpx;
  padding: 0 14rpx;
  border-radius: 8rpx;
  background: #f7faf8;
  font-size: 25rpx;
}

.device-facts {
  display: grid;
  gap: 8rpx;
  margin-top: 18rpx;
  color: #687a74;
  font-size: 22rpx;
  word-break: break-all;
}

.overlay {
  position: fixed;
  inset: 0;
  z-index: 10;
  display: flex;
  align-items: flex-end;
  background: rgba(13, 25, 22, 0.44);
}

.device-sheet {
  width: 100%;
  max-height: 72vh;
  padding: 20rpx;
  border-radius: 8rpx 8rpx 0 0;
  box-sizing: border-box;
}

.sheet-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 14rpx;
  font-size: 30rpx;
  font-weight: 700;
}

.device-list {
  max-height: 48vh;
}

.device-item {
  padding: 16rpx 0;
  border-bottom: 1rpx solid #edf2f0;
}

.device-title,
.device-id {
  display: block;
}

.device-title {
  font-size: 28rpx;
  font-weight: 650;
}

.device-id {
  margin-top: 6rpx;
  color: #687a74;
  font-size: 22rpx;
}

.empty {
  height: 160rpx;
  line-height: 160rpx;
  text-align: center;
  color: #98a6a1;
}

.cancel-button {
  margin-top: 18rpx;
}
</style>
