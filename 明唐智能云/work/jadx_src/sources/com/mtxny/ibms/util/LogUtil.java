package com.mtxny.ibms.util;

import android.util.Log;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class LogUtil {
    public static final String TAG_DELIMETER = " - ";
    private static boolean flag = false;
    private static String key = "6688123456886699";

    public static void saveLogToFile(String str, boolean z) {
    }

    public static void e(String str, String str2) {
        if (flag || str == null || str2 == null) {
            return;
        }
        Log.e(str, str2);
    }

    public static void i(String str, String str2) {
        if (flag) {
            return;
        }
        Log.i(str, str2);
    }

    public static void w(String str, String str2) {
        if (flag) {
            return;
        }
        Log.w(str, str2);
    }

    public static void d(String str, String str2) {
        if (flag) {
            return;
        }
        Log.w(str, str2);
    }

    public static void showRequestParams(Map<String, String> map) {
        if (flag) {
            return;
        }
        for (String str : map.keySet()) {
            i("key: " + str, "value: " + map.get(str));
        }
    }

    private static String delimit(String str) {
        return str + TAG_DELIMETER;
    }
}
