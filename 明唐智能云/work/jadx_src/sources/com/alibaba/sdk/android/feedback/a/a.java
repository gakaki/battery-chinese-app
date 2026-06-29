package com.alibaba.sdk.android.feedback.a;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import android.util.Log;
import com.huawei.hms.push.constant.RemoteMessageConst;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private static String a;
    private static String b;
    private static String c;
    private static String d;
    private static boolean e;
    private static int f;
    private static String g;

    public static String a() {
        if (TextUtils.isEmpty(a)) {
            a = h();
        }
        return a;
    }

    public static void a(String str) {
        com.alibaba.sdk.android.feedback.xblink.i.g.a("CustomConfigUtils", "setCustomConfig:" + str);
        if (TextUtils.isEmpty(str) || str.equals(a)) {
            return;
        }
        com.alibaba.sdk.android.feedback.xblink.i.g.a("CustomConfigUtils", "do setCustomConfig");
        a = str;
        c(str);
    }

    public static String b() {
        return b;
    }

    public static void b(String str) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            JSONObject jSONObject2 = jSONObject.getJSONObject("global");
            JSONObject jSONObject3 = jSONObject2.getJSONObject("navbar").getJSONObject("style");
            b = jSONObject3.getString("backgroundColor");
            c = jSONObject3.getString(RemoteMessageConst.Notification.COLOR);
            d = jSONObject.getJSONObject("faq").optJSONObject("title").getString("content");
            e = jSONObject2.optBoolean("translucentBarEnable", true);
            f = jSONObject2.optInt("historyFontSizeAndroid");
            try {
                g = jSONObject2.getJSONObject("topBarLoaderAndroid").getJSONObject("style").getString(RemoteMessageConst.Notification.COLOR);
            } catch (Exception unused) {
                g = "";
                com.alibaba.sdk.android.feedback.xblink.i.g.b("CustomConfigUtils", "get loadProgressColor error");
            }
        } catch (Exception unused2) {
        }
        Log.d("CustomConfigUtils", "translucentBarEnable=" + e + ";historyFontSize=" + f + ";loadProgressColor=" + g);
    }

    public static String c() {
        return c;
    }

    private static void c(String str) {
        Context contextN = b.n();
        if (contextN == null) {
            return;
        }
        SharedPreferences.Editor editorEdit = contextN.getSharedPreferences("ywPrefsTools", 0).edit();
        editorEdit.putString("device_conf", str);
        editorEdit.apply();
    }

    public static String d() {
        return d;
    }

    public static boolean e() {
        return e;
    }

    public static int f() {
        return f;
    }

    public static String g() {
        return g;
    }

    private static String h() {
        Context contextN = b.n();
        return contextN == null ? "" : contextN.getSharedPreferences("ywPrefsTools", 0).getString("device_conf", "");
    }
}
