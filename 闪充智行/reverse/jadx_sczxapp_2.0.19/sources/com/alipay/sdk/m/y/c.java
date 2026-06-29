package com.alipay.sdk.m.y;

import android.content.Context;
import android.net.NetworkInfo;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public class c {
    public static final String a = "00:00:00:00:00:00";
    public static c b;

    public c(Context context) {
    }

    public static c b(Context context) {
        if (b == null) {
            b = new c(context);
        }
        return b;
    }

    public String a() {
        String str = b() + "|";
        String strC = c();
        if (TextUtils.isEmpty(strC)) {
            return str + "000000000000000";
        }
        return str + strC;
    }

    public String c() {
        return "000000000000000";
    }

    public String d() {
        return a;
    }

    public static h d(Context context) {
        try {
            NetworkInfo networkInfoA = com.alipay.sdk.m.a0.b.a(null, context);
            return (networkInfoA == null || networkInfoA.getType() != 0) ? (networkInfoA == null || networkInfoA.getType() != 1) ? h.NONE : h.WIFI : h.a(networkInfoA.getSubtype());
        } catch (Exception unused) {
            return h.NONE;
        }
    }

    public static String c(Context context) {
        if (context == null) {
            return "";
        }
        try {
            return context.getResources().getConfiguration().locale.toString();
        } catch (Throwable unused) {
            return "";
        }
    }

    public String b() {
        return "000000000000000";
    }

    public static String a(Context context) {
        return b(context).a().substring(0, 8);
    }
}
