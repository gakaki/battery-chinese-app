package com.alibaba.sdk.android.tool;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static boolean a = false;

    public static void a(String str, String str2) {
        if (a) {
            Log.d(str, str2);
        }
    }

    public static void b(String str, String str2) {
        if (a) {
            Log.e(str, str2);
        }
    }
}
