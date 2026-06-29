package com.qingfeng.bms

data class BmsDevice(
    val deviceId: String,
    val name: String,
    val rssi: Int? = null,
)

data class BatteryTelemetry(
    val totalVoltage: Double = 0.0,
    val seriesCount: Int = 0,
    val soc: Int = 0,
    val remainingAh: Double = 0.0,
    val healthPercent: Int = 0,
    val current: Double = 0.0,
    val signedCurrent: Double = 0.0,
    val statusText: String = "未连接",
    val restTime: String = "",
    val boxTemperature: Int = 0,
    val cellTemperature: Int = 0,
    val mosTemperature: Int = 0,
    val cellVoltages: List<Double> = emptyList(),
    val maxVoltage: Double = 0.0,
    val maxVoltageIndex: Int = 0,
    val minVoltage: Double = 0.0,
    val minVoltageIndex: Int = 0,
    val voltageSpread: Double = 0.0,
    val currentCapacity: Int = 0,
    val designCapacity: Int = 0,
    val updateTime: String = "",
)

data class ProtectionSettings(
    val cellOverVoltage: Int = 0,
    val cellOverVoltageRecovery: Int = 0,
    val cellOverVoltageDelay: Double = 0.0,
    val cellUnderVoltage: Int = 0,
    val cellUnderVoltageRecovery: Int = 0,
    val cellUnderVoltageDelay: Double = 0.0,
    val chargeOverCurrent: Double = 0.0,
    val chargeOverCurrentDelay: Double = 0.0,
    val dischargeOverCurrent: Double = 0.0,
    val dischargeOverCurrentDelay: Double = 0.0,
)

data class TotalCounters(
    val totalInput: Double = 0.0,
    val totalOutput: Double = 0.0,
)

data class BmsUiState(
    val isScanning: Boolean = false,
    val isConnected: Boolean = false,
    val currentDeviceName: String = "",
    val statusLine: String = "等待扫描附近 BMS 设备",
    val serviceId: String = "",
    val notifyCharacteristicId: String = "",
    val writeCharacteristicId: String = "",
    val devices: List<BmsDevice> = emptyList(),
    val telemetry: BatteryTelemetry = BatteryTelemetry(),
    val alarms: List<String> = emptyList(),
    val protection: ProtectionSettings = ProtectionSettings(),
    val totalCounters: TotalCounters = TotalCounters(),
    val bluetoothCode: String = "",
)

sealed class BmsPacket {
    data class Telemetry(val data: BatteryTelemetry) : BmsPacket()
    data class Alarms(val data: List<String>) : BmsPacket()
    data class Protection(val data: ProtectionSettings) : BmsPacket()
    data class Totals(val data: TotalCounters) : BmsPacket()
    data class BluetoothCode(val data: String) : BmsPacket()
    data class Unknown(val type: Int, val raw: ByteArray) : BmsPacket()
    data class Invalid(val reason: String, val raw: ByteArray) : BmsPacket()
}

data class PollCommand(
    val name: String,
    val type: Int,
    val bytes: ByteArray,
)
