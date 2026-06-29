package com.alibaba.sdk.android.httpdns;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static SharedPreferences a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static boolean f197a = true;
    private static boolean b = true;

    static void a(Context context) {
        if (context != null) {
            SharedPreferences sharedPreferences = context.getSharedPreferences("httpdns_config_enable", 0);
            a = sharedPreferences;
            if (sharedPreferences != null) {
                f197a = sharedPreferences.getBoolean("key_enable", true);
            }
        }
    }

    public static void a(boolean z) {
        f197a = z;
        SharedPreferences sharedPreferences = a;
        if (sharedPreferences != null) {
            SharedPreferences.Editor editorEdit = sharedPreferences.edit();
            editorEdit.putBoolean("key_enable", z);
            editorEdit.apply();
        }
    }

    public static boolean a() {
        return f197a && b;
    }

    public static void b(boolean z) {
        b = z;
    }
}
