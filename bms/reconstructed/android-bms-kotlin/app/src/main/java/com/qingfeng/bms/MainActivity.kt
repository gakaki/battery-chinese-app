package com.qingfeng.bms

import android.Manifest
import android.app.Activity
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Color
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.view.Gravity
import android.view.ViewGroup
import android.view.WindowManager
import android.widget.Button
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.collect
import kotlinx.coroutines.launch

class MainActivity : Activity() {
    private val activityScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)

    private lateinit var statusText: TextView
    private lateinit var socText: TextView
    private lateinit var detailText: TextView
    private lateinit var cellText: TextView
    private lateinit var alarmText: TextView
    private lateinit var overlayHintText: TextView
    private lateinit var deviceList: LinearLayout
    private var lastDeviceIds: List<String> = emptyList()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        buildUi()
        ensurePermissions()
        activityScope.launch {
            BmsStore.state.collect { render(it) }
        }
    }

    override fun onResume() {
        super.onResume()
        updateOverlayHint()
    }

    override fun onDestroy() {
        activityScope.cancel()
        super.onDestroy()
    }

    private fun buildUi() {
        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(18), dp(18), dp(18), dp(18))
            setBackgroundColor(Color.rgb(244, 247, 246))
        }

        val title = TextView(this).apply {
            text = "轻风BMS常驻仪表"
            textSize = 24f
            setTextColor(Color.rgb(22, 43, 37))
            setTypeface(typeface, android.graphics.Typeface.BOLD)
        }
        root.addView(title, matchWrap())

        statusText = TextView(this).apply {
            textSize = 14f
            setTextColor(Color.rgb(92, 112, 106))
            setPadding(0, dp(6), 0, dp(12))
        }
        root.addView(statusText, matchWrap())

        socText = TextView(this).apply {
            gravity = Gravity.CENTER
            textSize = 72f
            setTextColor(Color.rgb(26, 147, 111))
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setBackgroundColor(Color.WHITE)
            setPadding(0, dp(22), 0, dp(22))
        }
        root.addView(socText, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(168)))

        detailText = TextView(this).apply {
            textSize = 17f
            setTextColor(Color.rgb(24, 36, 32))
            setPadding(0, dp(14), 0, dp(10))
        }
        root.addView(detailText, matchWrap())

        cellText = TextView(this).apply {
            textSize = 14f
            setTextColor(Color.rgb(64, 81, 75))
            setPadding(0, 0, 0, dp(10))
        }
        root.addView(cellText, matchWrap())

        alarmText = TextView(this).apply {
            textSize = 14f
            setTextColor(Color.rgb(159, 44, 44))
            setPadding(0, 0, 0, dp(12))
        }
        root.addView(alarmText, matchWrap())

        overlayHintText = TextView(this).apply {
            textSize = 13f
            setTextColor(Color.rgb(92, 112, 106))
            setPadding(0, 0, 0, dp(8))
        }
        root.addView(overlayHintText, matchWrap())

        val buttonRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
        }
        val scanButton = Button(this).apply {
            text = "扫描"
            isAllCaps = false
            setOnClickListener {
                if (ensurePermissions()) BmsForegroundService.scan(this@MainActivity)
            }
        }
        val disconnectButton = Button(this).apply {
            text = "断开"
            isAllCaps = false
            setOnClickListener { BmsForegroundService.disconnect(this@MainActivity) }
        }
        val overlayButton = Button(this).apply {
            text = "浮窗权限"
            isAllCaps = false
            setOnClickListener { requestOverlayPermission() }
        }
        buttonRow.addView(scanButton, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        buttonRow.addView(disconnectButton, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        buttonRow.addView(overlayButton, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        root.addView(buttonRow, matchWrap())

        val deviceTitle = TextView(this).apply {
            text = "设备列表"
            textSize = 17f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setPadding(0, dp(12), 0, dp(8))
        }
        root.addView(deviceTitle, matchWrap())

        deviceList = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
        }
        val scroll = ScrollView(this).apply {
            addView(deviceList)
        }
        root.addView(scroll, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f))
        setContentView(root)
    }

    private fun render(state: BmsUiState) {
        val t = state.telemetry
        statusText.text = "${if (state.isConnected) "已连接" else "未连接"}  ${state.currentDeviceName.ifBlank { "--" }}\n${state.statusLine}"
        socText.text = "${t.soc}%"
        detailText.text = buildString {
            append("总压 ${"%.2f".format(t.totalVoltage)}V   ")
            append("电流 ${"%.2f".format(t.current)}A   ")
            append(t.statusText)
            if (t.restTime.isNotBlank()) append("，").append(t.restTime)
            append("\n剩余 ${"%.2f".format(t.remainingAh)}Ah   SOH ${t.healthPercent}%   串数 ${t.seriesCount}")
            append("\n当前容量 ${t.currentCapacity}Ah   设计容量 ${t.designCapacity}Ah")
            append("\n累计充电 ${"%.1f".format(state.totalCounters.totalInput)}Ah   累计放电 ${"%.1f".format(state.totalCounters.totalOutput)}Ah")
        }
        cellText.text = buildString {
            append("最高 ${t.maxVoltageIndex}# ${"%.3f".format(t.maxVoltage)}V   ")
            append("最低 ${t.minVoltageIndex}# ${"%.3f".format(t.minVoltage)}V   ")
            append("压差 ${"%.3f".format(t.voltageSpread)}V")
            append("\n箱内 ${t.boxTemperature}℃   电芯 ${t.cellTemperature}℃   MOS ${t.mosTemperature}℃")
            if (state.bluetoothCode.isNotBlank()) append("\n蓝牙码 ").append(state.bluetoothCode)
        }
        alarmText.text = if (state.alarms.isEmpty()) "无告警" else "告警: ${state.alarms.joinToString(" / ")}"
        updateOverlayHint()

        val nextIds = state.devices.map { it.deviceId }
        if (nextIds != lastDeviceIds) {
            lastDeviceIds = nextIds
            rebuildDeviceList(state.devices)
        }
    }

    private fun rebuildDeviceList(devices: List<BmsDevice>) {
        deviceList.removeAllViews()
        if (devices.isEmpty()) {
            deviceList.addView(TextView(this).apply {
                text = "暂无设备，点击扫描"
                setTextColor(Color.rgb(92, 112, 106))
                textSize = 14f
                setPadding(0, dp(8), 0, dp(8))
            })
            return
        }
        devices.forEach { device ->
            val button = Button(this).apply {
                text = buildString {
                    append(device.name)
                    append("\n")
                    append(device.deviceId)
                    device.rssi?.let { append("  RSSI ").append(it) }
                }
                isAllCaps = false
                gravity = Gravity.CENTER_VERTICAL
                setOnClickListener {
                    if (ensurePermissions()) BmsForegroundService.connect(this@MainActivity, device)
                }
            }
            deviceList.addView(button, matchWrap())
        }
    }

    private fun ensurePermissions(): Boolean {
        val missing = requiredPermissions().filter {
            checkSelfPermission(it) != PackageManager.PERMISSION_GRANTED
        }
        if (missing.isNotEmpty()) {
            requestPermissions(missing.toTypedArray(), REQUEST_PERMISSIONS)
            BmsStore.update { it.copy(statusLine = "请授予蓝牙和通知权限") }
            return false
        }
        return true
    }

    private fun hasOverlayPermission(): Boolean {
        return Build.VERSION.SDK_INT < Build.VERSION_CODES.M || Settings.canDrawOverlays(this)
    }

    private fun requestOverlayPermission() {
        if (hasOverlayPermission()) {
            BmsStore.update { it.copy(statusLine = "灵动岛浮窗权限已开启") }
            updateOverlayHint()
            return
        }
        val intent = Intent(
            Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
            Uri.parse("package:$packageName"),
        )
        startActivity(intent)
    }

    private fun updateOverlayHint() {
        if (!::overlayHintText.isInitialized) return
        overlayHintText.text = if (hasOverlayPermission()) {
            "伪灵动岛浮窗已授权：连接后会在屏幕顶部显示 BMS 电量"
        } else {
            "未授权浮窗：点击“浮窗权限”，允许显示在其他应用上层"
        }
    }

    private fun requiredPermissions(): List<String> {
        val permissions = mutableListOf<String>()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            permissions += Manifest.permission.BLUETOOTH_SCAN
            permissions += Manifest.permission.BLUETOOTH_CONNECT
        } else {
            permissions += Manifest.permission.ACCESS_FINE_LOCATION
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            permissions += Manifest.permission.POST_NOTIFICATIONS
        }
        return permissions
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == REQUEST_PERMISSIONS) {
            val granted = grantResults.isNotEmpty() && grantResults.all { it == PackageManager.PERMISSION_GRANTED }
            BmsStore.update { it.copy(statusLine = if (granted) "权限已授予，可以扫描" else "权限不足，无法扫描 BLE") }
        }
    }

    private fun dp(value: Int): Int {
        return (value * resources.displayMetrics.density).toInt()
    }

    private fun matchWrap(): LinearLayout.LayoutParams {
        return LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
    }

    companion object {
        private const val REQUEST_PERMISSIONS = 7001
    }
}
