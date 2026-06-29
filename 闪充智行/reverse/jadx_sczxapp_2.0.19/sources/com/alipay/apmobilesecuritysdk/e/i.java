package com.alipay.apmobilesecuritysdk.e;

import android.content.Context;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class i {
    private static String a = "";
    private static String b = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static String f259c = "";
    private static String d = "";
    private static String e = "";
    private static Map<String, String> f = new HashMap();

    public static synchronized String a(String str) {
        String str2 = "apdidTokenCache" + str;
        if (f.containsKey(str2)) {
            String str3 = f.get(str2);
            if (com.alipay.sdk.m.c0.a.b(str3)) {
                return str3;
            }
        }
        return "";
    }

    public static synchronized void a() {
    }

    public static synchronized void a(b bVar) {
        if (bVar != null) {
            b(bVar.a);
            c(bVar.b);
            d(bVar.f256c);
        }
    }

    public static synchronized void a(c cVar) {
        if (cVar != null) {
            b(cVar.a);
            c(cVar.b);
            e(cVar.d);
            f(cVar.e);
            d(cVar.f257c);
        }
    }

    public static synchronized void a(String str, String str2) {
        String str3 = "apdidTokenCache" + str;
        if (f.containsKey(str3)) {
            f.remove(str3);
        }
        f.put(str3, str2);
    }

    public static synchronized boolean a(Context context, String str) {
        long jA;
        try {
            jA = h.a(context);
        } catch (Throwable unused) {
        }
        if (jA < 0) {
            jA = 86400000;
        }
        try {
            if (Math.abs(System.currentTimeMillis() - h.h(context, str)) < jA) {
                return true;
            }
        } finally {
        }
        return false;
    }

    public static synchronized String b() {
        return a;
    }

    public static void b(String str) {
        a = str;
    }

    public static synchronized String c() {
        return b;
    }

    public static void c(String str) {
        b = str;
    }

    public static synchronized String d() {
        return d;
    }

    public static void d(String str) {
        f259c = str;
    }

    public static synchronized String e() {
        return e;
    }

    public static void e(String str) {
        d = str;
    }

    public static synchronized String f() {
        return f259c;
    }

    public static void f(String str) {
        e = str;
    }

    public static synchronized c g() {
        return new c(a, b, f259c, d, e);
    }

    public static void h() {
        f.clear();
        a = "";
        b = "";
        d = "";
        e = "";
        f259c = "";
    }
}
