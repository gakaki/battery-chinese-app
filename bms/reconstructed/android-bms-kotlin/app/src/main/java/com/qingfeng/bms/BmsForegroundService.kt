package com.qingfeng.bms

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.collectLatest
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch

class BmsForegroundService : Service() {
    private val serviceScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private lateinit var repository: BleRepository
    private lateinit var islandOverlay: DynamicIslandOverlay
    private var pollingJob: Job? = null
    private var foregroundStarted = false
    private var pollIndex = 0

    override fun onCreate() {
        super.onCreate()
        createNotificationChannel()
        islandOverlay = DynamicIslandOverlay(applicationContext)
        repository = BleRepository(
            context = applicationContext,
            onPacket = ::applyPacket,
            onReady = ::startPolling,
        )
        serviceScope.launch {
            BmsStore.state.collectLatest { state ->
                if (foregroundStarted) notifyState(state)
                islandOverlay.update(state)
            }
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        ensureForeground()
        when (intent?.action) {
            ACTION_SCAN -> serviceScope.launch { repository.scanNamedDevices() }
            ACTION_CONNECT -> {
                val deviceId = intent.getStringExtra(EXTRA_DEVICE_ID).orEmpty()
                val name = intent.getStringExtra(EXTRA_DEVICE_NAME).orEmpty()
                if (deviceId.isNotBlank()) repository.connect(deviceId, name.ifBlank { deviceId })
            }
            ACTION_DISCONNECT -> {
                stopPolling()
                repository.close()
                stopSelf()
            }
        }
        return START_STICKY
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onDestroy() {
        stopPolling()
        islandOverlay.hide()
        repository.close()
        serviceScope.cancel()
        super.onDestroy()
    }

    private fun startPolling() {
        pollingJob?.cancel()
        pollingJob = serviceScope.launch {
            while (isActive) {
                val command = BmsProtocol.pollCommands[pollIndex % BmsProtocol.pollCommands.size]
                pollIndex += 1
                repository.beginPacket()
                repository.write(command.bytes)
                BmsStore.update { it.copy(statusLine = "已发送: ${command.name}") }
                delay(1_000L)
            }
        }
    }

    private fun stopPolling() {
        pollingJob?.cancel()
        pollingJob = null
        repository.resetPacket()
    }

    private fun applyPacket(packet: BmsPacket) {
        when (packet) {
            is BmsPacket.Telemetry -> BmsStore.update {
                it.copy(
                    telemetry = packet.data,
                    statusLine = "收到主遥测: SOC ${packet.data.soc}%",
                )
            }
            is BmsPacket.Alarms -> BmsStore.update {
                it.copy(alarms = packet.data, statusLine = if (packet.data.isEmpty()) "无告警" else "收到告警")
            }
            is BmsPacket.Protection -> BmsStore.update {
                it.copy(protection = packet.data, statusLine = "收到保护参数")
            }
            is BmsPacket.Totals -> BmsStore.update {
                it.copy(totalCounters = packet.data, statusLine = "收到累计充放电")
            }
            is BmsPacket.BluetoothCode -> BmsStore.update {
                it.copy(bluetoothCode = packet.data, statusLine = "收到蓝牙编号")
            }
            is BmsPacket.Unknown -> BmsStore.update {
                it.copy(statusLine = "未知包型: 0x${packet.type.toString(16)}")
            }
            is BmsPacket.Invalid -> BmsStore.update {
                it.copy(statusLine = packet.reason)
            }
        }
    }

    private fun ensureForeground() {
        if (foregroundStarted) return
        val notification = buildNotification(BmsStore.state.value)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(NOTIFICATION_ID, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_CONNECTED_DEVICE)
        } else {
            startForeground(NOTIFICATION_ID, notification)
        }
        foregroundStarted = true
    }

    private fun notifyState(state: BmsUiState) {
        val manager = getSystemService(NotificationManager::class.java)
        manager.notify(NOTIFICATION_ID, buildNotification(state))
    }

    private fun buildNotification(state: BmsUiState): Notification {
        val title = if (state.isConnected) {
            "${state.currentDeviceName.ifBlank { "BMS" }} ${state.telemetry.soc}%"
        } else {
            "轻风BMS未连接"
        }
        val text = if (state.isConnected) {
            "${"%.2f".format(state.telemetry.totalVoltage)}V / ${"%.2f".format(state.telemetry.current)}A / ${state.telemetry.statusText}"
        } else {
            state.statusLine
        }
        val intent = Intent(this, MainActivity::class.java)
        val pendingIntent = PendingIntent.getActivity(
            this,
            0,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }
            .setSmallIcon(android.R.drawable.stat_notify_sync)
            .setContentTitle(title)
            .setContentText(text)
            .setOngoing(state.isConnected)
            .setContentIntent(pendingIntent)
            .build()
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val manager = getSystemService(NotificationManager::class.java)
        val channel = NotificationChannel(
            CHANNEL_ID,
            "BMS 常驻连接",
            NotificationManager.IMPORTANCE_LOW,
        )
        channel.description = "显示 BMS 连接状态、电量和轮询状态"
        manager.createNotificationChannel(channel)
    }

    companion object {
        private const val CHANNEL_ID = "bms_connected_device"
        private const val NOTIFICATION_ID = 8307
        private const val ACTION_SCAN = "com.qingfeng.bms.action.SCAN"
        private const val ACTION_CONNECT = "com.qingfeng.bms.action.CONNECT"
        private const val ACTION_DISCONNECT = "com.qingfeng.bms.action.DISCONNECT"
        private const val EXTRA_DEVICE_ID = "device_id"
        private const val EXTRA_DEVICE_NAME = "device_name"

        fun scan(context: Context) {
            start(context, Intent(context, BmsForegroundService::class.java).setAction(ACTION_SCAN))
        }

        fun connect(context: Context, device: BmsDevice) {
            val intent = Intent(context, BmsForegroundService::class.java)
                .setAction(ACTION_CONNECT)
                .putExtra(EXTRA_DEVICE_ID, device.deviceId)
                .putExtra(EXTRA_DEVICE_NAME, device.name)
            start(context, intent)
        }

        fun disconnect(context: Context) {
            start(context, Intent(context, BmsForegroundService::class.java).setAction(ACTION_DISCONNECT))
        }

        private fun start(context: Context, intent: Intent) {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }
    }
}
