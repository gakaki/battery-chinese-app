package com.alibaba.sdk.android.tbrest.utils;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class LogUtil {
    public static final String TAG = "RestApi";

    public static void d(String str) {
        Log.d("RestApi", str);
    }

    public static void w(String str, Throwable th) {
        Log.w("RestApi", str, th);
    }

    public static void i(String str) {
        Log.i("RestApi", str);
    }

    public static void e(String str) {
        Log.e("RestApi", str);
    }

    public static void e(String str, Throwable th) {
        Log.e("RestApi", str, th);
    }
}
