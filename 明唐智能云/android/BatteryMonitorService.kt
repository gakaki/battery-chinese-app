package com.example.mtbattery

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Context
import android.content.Intent
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import org.json.JSONObject
import java.io.OutputStreamWriter
import java.net.HttpURLConnection
import java.net.URL
import java.net.URLEncoder
import java.security.MessageDigest
import java.util.TreeMap
import java.util.concurrent.Executors

class BatteryMonitorService : Service() {
    private val handler = Handler(Looper.getMainLooper())
    private val executor = Executors.newSingleThreadExecutor()
    private lateinit var api: MingtangApi

    private val pollTask = object : Runnable {
        override fun run() {
            executor.execute {
                val text = try {
                    val snapshot = api.snapshot()
                    "${snapshot.socPercent ?: "--"}% 电池"
                } catch (_: Exception) {
                    "电池 --"
                }
                val manager = getSystemService(NotificationManager::class.java)
                manager.notify(NOTIFICATION_ID, notification(text))
            }
            handler.postDelayed(this, 10_000)
        }
    }

    override fun onCreate() {
        super.onCreate()
        api = MingtangApi(applicationContext)
        createChannel()
        startForeground(NOTIFICATION_ID, notification("电池 --"))
        handler.post(pollTask)
    }

    override fun onDestroy() {
        handler.removeCallbacks(pollTask)
        executor.shutdownNow()
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    private fun createChannel() {
        val manager = getSystemService(NotificationManager::class.java)
        manager.createNotificationChannel(
            NotificationChannel(CHANNEL_ID, "Battery monitor", NotificationManager.IMPORTANCE_LOW)
        )
    }

    private fun notification(text: String): Notification =
        Notification.Builder(this, CHANNEL_ID)
            .setSmallIcon(android.R.drawable.ic_menu_info_details)
            .setContentTitle(text)
            .setContentText("明唐 BMS")
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .build()

    companion object {
        private const val CHANNEL_ID = "mt_battery_monitor"
        private const val NOTIFICATION_ID = 1
    }
}

data class BatterySnapshot(
    val socPercent: String?,
    val voltage: String?,
    val lat: String?,
    val lng: String?
)

class MingtangApi(private val context: Context) {
    private val prefs = context.getSharedPreferences("mt_bms", Context.MODE_PRIVATE)

    fun snapshot(): BatterySnapshot {
        try {
            return readSnapshot()
        } catch (expired: LoginExpiredException) {
            login()
            autodiscoverDevice()
            return readSnapshot()
        }
    }

    private fun readSnapshot(): BatterySnapshot {
        val number = prefs.getString("device_number", "") ?: ""
        var deviceId = prefs.getString("device_id", "") ?: ""

        val info = if (number.isNotBlank()) post("device/getAppDeviceInfo", mapOf("number" to number), h5 = false) else null
        val infoData = info?.optJSONObject("data")
        if (deviceId.isBlank() && infoData != null) {
            deviceId = infoData.optString("id")
            if (deviceId.isNotBlank()) prefs.edit().putString("device_id", deviceId).apply()
        }

        val realtime = if (deviceId.isNotBlank()) post("device/appRealtimeInfo", mapOf("device_id" to deviceId), h5 = true) else null
        val realtimeData = realtime?.optJSONObject("data")

        return BatterySnapshot(
            socPercent = firstNonBlank(
                realtimeData?.optString("soc"),
                realtimeData?.optString("leftPer"),
                infoData?.optString("soc")
            ),
            voltage = firstNonBlank(
                realtimeData?.optString("volt"),
                realtimeData?.optString("batV"),
                infoData?.optString("volt")
            ),
            lat = firstNonBlank(realtimeData?.optString("lat"), infoData?.optString("lat")),
            lng = firstNonBlank(realtimeData?.optString("lng"), infoData?.optString("lng"))
        )
    }

    private fun login() {
        val username = prefs.getString("username", "") ?: ""
        val password = prefs.getString("password", "") ?: ""
        if (username.isBlank() || password.isBlank()) {
            throw IllegalStateException("登录失效，请配置 username/password 后自动重登")
        }

        val params = TreeMap<String, String>()
        params["username"] = username
        params["password"] = password
        params["loginDevice"] = prefs.getString("key", "id-android-monitor") ?: "id-android-monitor"
        params["loginDeviceType"] = "1"
        params["key"] = prefs.getString("key", "id-android-monitor") ?: "id-android-monitor"
        params["temptime"] = (System.currentTimeMillis() / 1000).toString()
        params["apiversions"] = "v1.0"
        params["lang"] = "zh_CN"
        params["token"] = sign(params)

        val response = postRaw("login", params)
        if (response.optString("result") != "1") {
            throw IllegalStateException(response.optString("message", "重新登录失败"))
        }

        val data = response.optJSONObject("data")
        val sid = data?.optString("sid").orEmpty()
        val userkey = data?.optString("userkey").orEmpty()
        if (sid.isBlank() || userkey.isBlank()) {
            throw IllegalStateException("重新登录未返回会话")
        }
        prefs.edit()
            .putString("sid", sid)
            .putString("userkey", userkey)
            .apply()
    }

    private fun autodiscoverDevice() {
        val response = post(
            "applist/getListExt",
            mapOf(
                "status" to "0",
                "device_ion" to "",
                "user_type" to "",
                "user_id" to "",
                "page" to "1",
                "limit" to "50"
            ),
            h5 = false
        )
        val rows = response.optJSONObject("data")?.optJSONArray("rows")
        val first = rows?.optJSONObject(0) ?: return
        val number = first.optString("number")
        val id = first.optString("id")
        prefs.edit()
            .apply {
                if (number.isNotBlank()) putString("device_number", number)
                if (id.isNotBlank()) putString("device_id", id)
            }
            .apply()
    }

    private fun post(path: String, body: Map<String, String>, h5: Boolean): JSONObject {
        val params = TreeMap<String, String>()
        params.putAll(body)
        params["sid"] = prefs.getString("sid", "") ?: ""
        params["key"] = prefs.getString("key", "id-android-monitor") ?: "id-android-monitor"
        params["temptime"] = (System.currentTimeMillis() / 1000).toString()
        params["apiversions"] = "v1.0"
        params["lang"] = "zh_CN"
        if (h5) params["h5versions"] = "mt_v1.1"
        params["token"] = sign(params)
        val response = postRaw(path, params)
        if (isLoginExpired(response)) {
            throw LoginExpiredException()
        }
        return response
    }

    private fun postRaw(path: String, params: Map<String, String>): JSONObject {
        val url = URL("https://app.mtbms.com:883/index.php/app/v1.0/$path")
        val conn = (url.openConnection() as HttpURLConnection).apply {
            requestMethod = "POST"
            connectTimeout = 30_000
            readTimeout = 30_000
            doOutput = true
            setRequestProperty("Content-Type", "application/x-www-form-urlencoded")
            setRequestProperty("Accept", "application/json, text/plain, */*")
        }
        OutputStreamWriter(conn.outputStream, Charsets.UTF_8).use { it.write(formEncode(params)) }
        val text = conn.inputStream.bufferedReader(Charsets.UTF_8).use { it.readText() }
        return JSONObject(text)
    }

    private fun sign(params: Map<String, String>): String {
        val base = params
            .filterValues { it.isNotBlank() }
            .filterKeys { it != "token" }
            .toSortedMap()
            .entries
            .joinToString("&") { "${it.key}=${it.value}" }
        val userkey = prefs.getString("userkey", "") ?: ""
        return md5(base + userkey)
    }

    private fun formEncode(params: Map<String, String>): String =
        params.entries.joinToString("&") {
            "${URLEncoder.encode(it.key, "UTF-8")}=${URLEncoder.encode(it.value, "UTF-8")}"
        }

    private fun md5(text: String): String {
        val bytes = MessageDigest.getInstance("MD5").digest(text.toByteArray(Charsets.UTF_8))
        return bytes.joinToString("") { "%02x".format(it) }
    }

    private fun firstNonBlank(vararg values: String?): String? =
        values.firstOrNull { !it.isNullOrBlank() }

    private fun isLoginExpired(response: JSONObject): Boolean {
        val message = response.optString("message") + response.optString("error")
        return response.optString("result") == "0" &&
            (message.contains("登录失效") || message.contains("重新登录"))
    }
}

class LoginExpiredException : RuntimeException()
