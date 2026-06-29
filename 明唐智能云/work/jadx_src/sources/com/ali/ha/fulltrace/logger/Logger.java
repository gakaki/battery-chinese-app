package com.ali.ha.fulltrace.logger;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class Logger {
    private static final String TAG = "FTLogger";
    private static final boolean THROW_EXCEPTION = false;
    private static boolean isDebug = true;

    public static void throwException(Throwable th) {
    }

    private Logger() {
    }

    public static boolean isDebug() {
        return isDebug;
    }

    public static void setDebug(boolean z) {
        isDebug = z;
    }

    public static void i(String str, Object... objArr) {
        if (isDebug) {
            Log.i(TAG, str + ":" + format2String(objArr));
        }
    }

    public static void d(String str, Object... objArr) {
        if (isDebug) {
            Log.d(TAG, str + ":" + format2String(objArr));
        }
    }

    public static void e(String str, Object... objArr) {
        if (isDebug) {
            Log.e(TAG, str + ":" + format2String(objArr));
        }
    }

    public static void w(String str, Object... objArr) {
        if (isDebug) {
            Log.w(TAG, str + ":" + format2String(objArr));
        }
    }

    private static String format2String(Object... objArr) {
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
