package com.alibaba.sdk.android.feedback.a;

import android.content.Context;
import com.alibaba.sdk.android.feedback.util.i;
import com.huawei.hms.framework.common.ContainerUtils;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static String a = null;
    private static String b = null;
    private static String c = null;
    private static String d = null;
    private static String e = null;
    private static String f = null;
    private static String g = null;
    private static String h = null;
    private static Context i = null;
    private static int j = 0;
    private static String k = null;
    private static String l = "https://feedback-api.aliyuncs.com";
    private static String m = "http://feedback-api.aliyuncs.com";
    private static String n = "http://feedback-api.aliyuncs.com";
    private static int o = 0;
    private static float p = 0.0f;
    private static boolean q = true;
    private static int r;

    public static void a(float f2) {
        p = f2;
    }

    public static void a(int i2) {
        o = i2;
    }

    public static void a(Context context) {
        i = context;
    }

    public static void a(String str) {
        a = str;
    }

    public static void a(boolean z) {
        q = z;
    }

    public static boolean a() {
        return q;
    }

    public static float b() {
        return p;
    }

    public static void b(int i2) {
        r = i2;
    }

    public static void b(String str) {
        b = str;
    }

    public static int c() {
        return o;
    }

    public static void c(int i2) {
        j = i2;
    }

    public static void c(String str) {
        c = str;
    }

    public static String d() {
        return a;
    }

    public static void d(String str) {
        d = str;
    }

    public static String e() {
        return b;
    }

    public static void e(String str) {
        g = str;
    }

    public static String f() {
        return d;
    }

    public static void f(String str) {
        h = str;
    }

    public static String g() {
        return e;
    }

    public static void g(String str) {
        int i2 = r;
        if (i2 == 2) {
            m = str;
        } else if (i2 != 3) {
            l = str;
        } else {
            n = str;
        }
    }

    public static String h() {
        return f;
    }

    public static void h(String str) {
        k = str;
    }

    public static String i() {
        return g;
    }

    public static String j() {
        return h;
    }

    public static String k() {
        int i2 = r;
        return (i2 == 2 || i2 == 3) ? "http://feedback-api.aliyuncs.com" : "https://feedback-api.aliyuncs.com";
    }

    public static String l() {
        int i2 = r;
        return (i2 != 2 ? i2 != 3 ? l : n : m) + "?" + q();
    }

    public static int m() {
        return r;
    }

    public static Context n() {
        return i;
    }

    public static int o() {
        return j;
    }

    public static String p() {
        return k;
    }

    private static String q() {
        StringBuilder sb = new StringBuilder();
        try {
            for (Map.Entry entry : i.a(n()).entrySet()) {
                sb.append((String) entry.getKey());
                sb.append(ContainerUtils.KEY_VALUE_DELIMITER);
                sb.append(URLEncoder.encode((String) entry.getValue(), "UTF-8"));
                sb.append("&");
            }
            sb.append("appkey=");
            sb.append(d());
            return sb.toString();
        } catch (UnsupportedEncodingException e2) {
            e2.printStackTrace();
            return null;
        } catch (Exception e3) {
            e3.printStackTrace();
            return null;
        }
    }
}
