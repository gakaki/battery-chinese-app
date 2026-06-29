package com.local.sczxbattery;

import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URLEncoder;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Iterator;

final class BatteryApiClient {
    static final String DEFAULT_BASE_URL = "https://manage.sczxnet.com:8000";
    static final String DEFAULT_BATTERY_CODE = "BT104805025AXXN251004071";

    private final String baseUrl;
    private final String token;
    private final String operator;
    private final String batteryCode;
    private final String bmsSn;

    BatteryApiClient(SharedPreferences prefs) {
        baseUrl = prefs.getString("baseUrl", DEFAULT_BASE_URL);
        token = prefs.getString("token", "");
        operator = prefs.getString("operator", "");
        batteryCode = prefs.getString("batteryCode", DEFAULT_BATTERY_CODE);
        bmsSn = prefs.getString("bmsSn", "");
    }

    void sendSmsCode(String phone) throws Exception {
        requestNoAuth("/verification/smscode/" + encodePath(phone), "GET", null);
    }

    String loginWithSmsCode(String phone, String smsCode) throws Exception {
        JSONObject body = new JSONObject();
        body.put("phone", phone);
        body.put("sms_code", smsCode);
        JSONObject response = requestNoAuth("/login", "POST", body);
        JSONObject data = response.optJSONObject("data");
        String tokenValue = data != null ? data.optString("token", "") : response.optString("token", "");
        if (tokenValue.isEmpty()) {
            throw new IllegalStateException("登录返回里没有 token");
        }
        return tokenValue;
    }

    BatterySnapshot fetchSnapshot() throws Exception {
        if (token == null || token.trim().isEmpty() || token.contains("PASTE")) {
            throw new IllegalStateException("请先用手机号验证码登录");
        }

        String primary = bmsSn == null || bmsSn.trim().isEmpty() ? batteryCode : bmsSn;
        try {
            BatterySnapshot snapshot = fetchBms(primary, batteryCode);
            if (snapshot.hasTelemetry()) return snapshot;
        } catch (Exception ignored) {
        }

        JSONObject item = findOwnBattery();
        if (item != null) {
            String resolvedBms = optString(item, "bms_sn", primary);
            try {
                return fetchBms(resolvedBms, optString(item, "sn", batteryCode));
            } catch (Exception ignored) {
                JSONObject bmsInfo = item.optJSONObject("bms_info");
                if (bmsInfo != null) return parseSnapshot(bmsInfo, resolvedBms, optString(item, "sn", batteryCode));
            }
        }

        JSONObject inquiry = requestObject("/batterys/inquiry/" + encodePath(batteryCode) + "/", "");
        String inquiryBms = optString(inquiry, "bms_sn", "");
        if (!inquiryBms.isEmpty()) {
            return fetchBms(inquiryBms, optString(inquiry, "sn", batteryCode));
        }
        throw new IllegalStateException("未找到目标电池或 BMS 数据");
    }

    private BatterySnapshot fetchBms(String bmsSn, String batteryCode) throws Exception {
        JSONObject object = requestObject("/bms/", "bms_sn=" + encode(bmsSn));
        return parseSnapshot(object, optString(object, "bms_sn", bmsSn), batteryCode);
    }

    private JSONObject findOwnBattery() throws Exception {
        Object data = requestAny("/batterys/my_batteries/", "page=1&size=50");
        JSONArray array = normalizeArray(data);
        for (int i = 0; i < array.length(); i++) {
            JSONObject item = array.getJSONObject(i);
            if (batteryCode.equals(item.optString("sn")) || batteryCode.equals(item.optString("bms_sn"))) {
                return item;
            }
        }
        return null;
    }

    private BatterySnapshot parseSnapshot(JSONObject object, String bmsSn, String batteryCode) {
        BatterySnapshot snapshot = new BatterySnapshot();
        snapshot.bmsSn = optString(object, "bms_sn", bmsSn);
        snapshot.batteryCode = batteryCode;
        snapshot.soc = optDouble(object, "soc");
        snapshot.status = optString(object, "statusName", statusName(optDouble(object, "status")));
        snapshot.remainingRange = optDouble(object, "remaining_range");
        snapshot.totalV = optDouble(object, "totalV");
        snapshot.currentA = optDouble(object, "currentA");
        snapshot.maxT = optDouble(object, "maxT");
        snapshot.minV = optDouble(object, "minV");
        snapshot.maxV = optDouble(object, "maxV");
        snapshot.soh = optDouble(object, "soh");
        snapshot.cycles = optDouble(object, "cycles");
        snapshot.rssi = optDouble(object, "rssi");
        snapshot.vcellMaxVolDiff = optDouble(object, "vcellMaxVolDiff");
        if (snapshot.vcellMaxVolDiff != null && snapshot.vcellMaxVolDiff > 20) {
            snapshot.vcellMaxVolDiff = snapshot.vcellMaxVolDiff / 1000.0;
        }
        snapshot.lat = optDouble(object, "lat");
        snapshot.lng = optDouble(object, "lng");
        snapshot.uploadTime = optString(object, "uploadTime", "");
        return snapshot;
    }

    private JSONObject requestObject(String path, String query) throws Exception {
        Object value = requestAny(path, query);
        if (value instanceof JSONObject) {
            JSONObject object = (JSONObject) value;
            JSONObject data = object.optJSONObject("data");
            return data == null ? object : data;
        }
        throw new IllegalStateException("返回不是对象");
    }

    private Object requestAny(String path, String query) throws Exception {
        String full = trimRight(baseUrl, "/") + path + (query == null || query.isEmpty() ? "" : "?" + query);
        HttpURLConnection conn = (HttpURLConnection) new URL(full).openConnection();
        conn.setRequestMethod("GET");
        conn.setConnectTimeout(12000);
        conn.setReadTimeout(12000);
        conn.setRequestProperty("content-type", "application/json");
        conn.setRequestProperty("APP", "scw");
        conn.setRequestProperty("channel", "app_android");
        conn.setRequestProperty("token", token);
        if (operator != null && !operator.isEmpty()) {
            conn.setRequestProperty("operator", operator);
        }
        int code = conn.getResponseCode();
        InputStream stream = code >= 200 && code < 300 ? conn.getInputStream() : conn.getErrorStream();
        String body = readAll(stream);
        if (code < 200 || code >= 300) {
            throw new IllegalStateException("HTTP " + code + ": " + body);
        }
        String trimmed = body.trim();
        if (trimmed.startsWith("[")) return new JSONArray(trimmed);
        return new JSONObject(trimmed);
    }

    private JSONObject requestNoAuth(String path, String method, JSONObject body) throws Exception {
        String full = trimRight(baseUrl, "/") + path;
        HttpURLConnection conn = (HttpURLConnection) new URL(full).openConnection();
        conn.setRequestMethod(method);
        conn.setConnectTimeout(20000);
        conn.setReadTimeout(20000);
        conn.setRequestProperty("content-type", "application/json");
        conn.setRequestProperty("APP", "scw");
        conn.setRequestProperty("channel", "app_android");
        if (body != null) {
            conn.setDoOutput(true);
            byte[] payload = body.toString().getBytes(StandardCharsets.UTF_8);
            conn.getOutputStream().write(payload);
        }
        int code = conn.getResponseCode();
        InputStream stream = code >= 200 && code < 300 ? conn.getInputStream() : conn.getErrorStream();
        String text = readAll(stream);
        if (code < 200 || code >= 300) {
            throw new IllegalStateException("HTTP " + code + ": " + text);
        }
        return new JSONObject(text);
    }

    private static JSONArray normalizeArray(Object value) {
        if (value instanceof JSONArray) return (JSONArray) value;
        if (value instanceof JSONObject) {
            JSONObject object = (JSONObject) value;
            JSONArray data = object.optJSONArray("data");
            if (data != null) return data;
            JSONArray results = object.optJSONArray("results");
            if (results != null) return results;
        }
        return new JSONArray();
    }

    private static String readAll(InputStream stream) throws Exception {
        if (stream == null) return "";
        BufferedReader reader = new BufferedReader(new InputStreamReader(stream, StandardCharsets.UTF_8));
        StringBuilder builder = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) builder.append(line);
        return builder.toString();
    }

    private static String statusName(Double value) {
        if (value == null) return "--";
        int status = value.intValue();
        if (status == 0) return "空闲中";
        if (status == 1) return "充电中";
        if (status == 2) return "放电中";
        if (status == -1) return "离线中";
        return String.valueOf(status);
    }

    private static Double optDouble(JSONObject object, String key) {
        if (!object.has(key) || object.isNull(key)) return null;
        try {
            return object.getDouble(key);
        } catch (Exception e) {
            return null;
        }
    }

    private static String optString(JSONObject object, String key, String fallback) {
        String value = object.optString(key, "");
        return value.isEmpty() ? fallback : value;
    }

    private static String encode(String value) throws Exception {
        return URLEncoder.encode(value, "UTF-8");
    }

    private static String encodePath(String value) throws Exception {
        return encode(value).replace("+", "%20");
    }

    private static String trimRight(String value, String suffix) {
        String result = value == null || value.isEmpty() ? DEFAULT_BASE_URL : value;
        while (result.endsWith(suffix)) result = result.substring(0, result.length() - suffix.length());
        return result;
    }
}
