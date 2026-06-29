package com.taobao.monitor.c;

import android.util.Log;

/* JADX INFO: compiled from: Logger.java */
/* JADX INFO: loaded from: classes2.dex */
public class a {
    private static boolean isDebug = false;

    public static void throwException(Throwable th) {
    }

    public static void i(String str, Object... objArr) {
        if (isDebug) {
            Log.i("APMLogger", str + ":" + a(objArr));
        }
    }

    private static String a(Object... objArr) {
        if (objArr == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (Object obj : objArr) {
            if (obj != null) {
                sb.append("->");
                sb.append(obj.toString());
            }
        }
        return sb.toString();
    }
}
