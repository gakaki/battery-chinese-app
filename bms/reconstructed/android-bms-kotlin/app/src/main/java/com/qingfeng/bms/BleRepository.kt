package com.qingfeng.bms

import android.Manifest
import android.annotation.SuppressLint
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothGatt
import android.bluetooth.BluetoothGattCallback
import android.bluetooth.BluetoothGattCharacteristic
import android.bluetooth.BluetoothGattDescriptor
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothProfile
import android.bluetooth.le.ScanCallback
import android.bluetooth.le.ScanResult
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import kotlinx.coroutines.delay
import java.util.UUID

@SuppressLint("MissingPermission")
class BleRepository(
    private val context: Context,
    private val onPacket: (BmsPacket) -> Unit,
    private val onReady: () -> Unit,
) {
    private val bluetoothManager: BluetoothManager = context.getSystemService(BluetoothManager::class.java)
    private val cccdUuid: UUID = UUID.fromString("00002902-0000-1000-8000-00805f9b34fb")
    private val assembler = BmsProtocol.PacketAssembler()

    private var gatt: BluetoothGatt? = null
    private var notifyCharacteristic: BluetoothGattCharacteristic? = null
    private var writeCharacteristic: BluetoothGattCharacteristic? = null
    private var writeType: Int = BluetoothGattCharacteristic.WRITE_TYPE_DEFAULT
    private var scanCallback: ScanCallback? = null

    fun beginPacket() {
        assembler.begin()
    }

    fun resetPacket() {
        assembler.reset()
    }

    suspend fun scanNamedDevices(durationMs: Long = 4_000L) {
        if (!hasBluetoothPermission()) {
            BmsStore.update { it.copy(statusLine = "缺少蓝牙权限") }
            return
        }

        val adapter = bluetoothAdapterOrNull() ?: return
        val scanner = adapter.bluetoothLeScanner ?: run {
            BmsStore.update { it.copy(isScanning = false, statusLine = "蓝牙扫描器不可用") }
            return
        }
        val devices = linkedMapOf<String, BmsDevice>()
        BmsStore.update { it.copy(isScanning = true, statusLine = "正在扫描有名称的 BMS 蓝牙设备...") }

        val callback = object : ScanCallback() {
            override fun onScanResult(callbackType: Int, result: ScanResult) {
                appendDevice(result, devices)
            }

            override fun onBatchScanResults(results: MutableList<ScanResult>) {
                results.forEach { appendDevice(it, devices) }
            }

            override fun onScanFailed(errorCode: Int) {
                BmsStore.update { it.copy(isScanning = false, statusLine = "扫描失败: $errorCode") }
            }
        }

        scanCallback = callback
        scanner.startScan(callback)
        delay(durationMs)
        stopScan()
        BmsStore.update {
            it.copy(
                isScanning = false,
                devices = devices.values.toList(),
                statusLine = if (devices.isEmpty()) "未发现有名称的设备" else "请选择设备连接",
            )
        }
    }

    fun stopScan() {
        val callback = scanCallback ?: return
        runCatching { bluetoothAdapterOrNull()?.bluetoothLeScanner?.stopScan(callback) }
        scanCallback = null
    }

    fun connect(deviceId: String, name: String) {
        if (!hasBluetoothPermission()) {
            BmsStore.update { it.copy(statusLine = "缺少蓝牙权限") }
            return
        }
        close()
        val adapter = bluetoothAdapterOrNull() ?: return
        BmsStore.update {
            it.copy(
                statusLine = "正在连接 $name...",
                currentDeviceName = name,
                isConnected = false,
            )
        }
        val device = adapter.getRemoteDevice(deviceId)
        gatt = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            device.connectGatt(context, false, callback, BluetoothDevice.TRANSPORT_LE)
        } else {
            device.connectGatt(context, false, callback)
        }
    }

    suspend fun write(bytes: ByteArray, chunkSize: Int = 18) {
        val currentGatt = gatt ?: return
        val characteristic = writeCharacteristic ?: return
        val safeChunkSize = chunkSize.coerceAtLeast(1)
        for (offset in bytes.indices step safeChunkSize) {
            val end = minOf(offset + safeChunkSize, bytes.size)
            val chunk = bytes.copyOfRange(offset, end)
            characteristic.writeType = writeType
            characteristic.value = chunk
            currentGatt.writeCharacteristic(characteristic)
            delay(25)
        }
    }

    fun close() {
        stopScan()
        resetPacket()
        runCatching { gatt?.disconnect() }
        runCatching { gatt?.close() }
        gatt = null
        notifyCharacteristic = null
        writeCharacteristic = null
        BmsStore.resetConnection()
    }

    private fun appendDevice(result: ScanResult, devices: LinkedHashMap<String, BmsDevice>) {
        val device = result.device ?: return
        val name = device.name ?: result.scanRecord?.deviceName ?: return
        if (name.isBlank() || name == "未知设备") return
        devices[device.address] = BmsDevice(deviceId = device.address, name = name, rssi = result.rssi)
        BmsStore.update {
            it.copy(
                devices = devices.values.toList(),
                statusLine = "已发现 ${devices.size} 个有名称设备",
            )
        }
    }

    private val callback = object : BluetoothGattCallback() {
        override fun onConnectionStateChange(gatt: BluetoothGatt, status: Int, newState: Int) {
            if (newState == BluetoothProfile.STATE_CONNECTED) {
                BmsStore.update { it.copy(statusLine = "已连接，正在发现服务...") }
                gatt.discoverServices()
            } else if (newState == BluetoothProfile.STATE_DISCONNECTED) {
                BmsStore.resetConnection("连接已断开")
            }
        }

        override fun onServicesDiscovered(gatt: BluetoothGatt, status: Int) {
            if (status != BluetoothGatt.GATT_SUCCESS) {
                BmsStore.update { it.copy(statusLine = "发现服务失败: $status") }
                return
            }

            val service = gatt.services.firstOrNull { service ->
                service.uuid.toString().uppercase().contains("FFE0")
            }
            if (service == null) {
                BmsStore.update { it.copy(statusLine = "未找到 FFE0 服务") }
                return
            }

            val characteristics = service.characteristics.orEmpty()
            notifyCharacteristic = characteristics.firstOrNull(::isNotifyCharacteristic) ?: characteristics.firstOrNull()
            writeCharacteristic = characteristics.firstOrNull(::isWritableCharacteristic) ?: notifyCharacteristic
            val notify = notifyCharacteristic
            val write = writeCharacteristic
            if (notify == null || write == null) {
                BmsStore.update { it.copy(statusLine = "未找到可用特征值") }
                return
            }

            writeType = if ((write.properties and BluetoothGattCharacteristic.PROPERTY_WRITE) != 0) {
                BluetoothGattCharacteristic.WRITE_TYPE_DEFAULT
            } else {
                BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE
            }

            if (enableNotify(gatt, notify)) {
                BmsStore.update {
                    it.copy(
                        isConnected = true,
                        statusLine = "已连接，等待 BMS 数据",
                        serviceId = service.uuid.toString(),
                        notifyCharacteristicId = notify.uuid.toString(),
                        writeCharacteristicId = write.uuid.toString(),
                    )
                }
                onReady()
            }
        }

        @Deprecated("Deprecated in Android 13, kept for older devices")
        override fun onCharacteristicChanged(gatt: BluetoothGatt, characteristic: BluetoothGattCharacteristic) {
            handleNotification(characteristic.value ?: return)
        }

        override fun onCharacteristicChanged(
            gatt: BluetoothGatt,
            characteristic: BluetoothGattCharacteristic,
            value: ByteArray,
        ) {
            handleNotification(value)
        }
    }

    private fun enableNotify(gatt: BluetoothGatt, characteristic: BluetoothGattCharacteristic): Boolean {
        val ok = gatt.setCharacteristicNotification(characteristic, true)
        val descriptor = characteristic.getDescriptor(cccdUuid)
        if (descriptor != null) {
            val indicate = (characteristic.properties and BluetoothGattCharacteristic.PROPERTY_INDICATE) != 0
            descriptor.value = if (indicate) {
                BluetoothGattDescriptor.ENABLE_INDICATION_VALUE
            } else {
                BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE
            }
            gatt.writeDescriptor(descriptor)
        }
        return ok
    }

    private fun handleNotification(value: ByteArray) {
        val packet = assembler.push(value) ?: return
        onPacket(packet)
    }

    private fun isNotifyCharacteristic(item: BluetoothGattCharacteristic): Boolean {
        val props = item.properties
        return (props and BluetoothGattCharacteristic.PROPERTY_NOTIFY) != 0 ||
            (props and BluetoothGattCharacteristic.PROPERTY_INDICATE) != 0
    }

    private fun isWritableCharacteristic(item: BluetoothGattCharacteristic): Boolean {
        val props = item.properties
        return (props and BluetoothGattCharacteristic.PROPERTY_WRITE) != 0 ||
            (props and BluetoothGattCharacteristic.PROPERTY_WRITE_NO_RESPONSE) != 0
    }

    private fun hasBluetoothPermission(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            context.checkSelfPermission(Manifest.permission.BLUETOOTH_SCAN) == PackageManager.PERMISSION_GRANTED &&
                context.checkSelfPermission(Manifest.permission.BLUETOOTH_CONNECT) == PackageManager.PERMISSION_GRANTED
        } else {
            context.checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION) == PackageManager.PERMISSION_GRANTED
        }
    }

    private fun bluetoothAdapterOrNull(): BluetoothAdapter? {
        val adapter = bluetoothManager.adapter
        if (adapter == null) {
            BmsStore.update { it.copy(statusLine = "设备不支持蓝牙") }
            return null
        }
        if (!adapter.isEnabled) {
            BmsStore.update { it.copy(statusLine = "请先打开系统蓝牙") }
            return null
        }
        return adapter
    }
}
