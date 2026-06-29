package com.autonavi.aps.amapapi.utils;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.utils.i */
/* JADX INFO: compiled from: SPUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1086i {
    /* JADX INFO: renamed from: a */
    public static SharedPreferences.Editor m4690a(Context context, String str) {
        return context.getSharedPreferences(str, 0).edit();
    }

    /* JADX INFO: renamed from: a */
    public static void m4693a(SharedPreferences.Editor editor) {
        if (editor == null) {
            return;
        }
        editor.apply();
    }

    /* JADX INFO: renamed from: a */
    public static void m4694a(SharedPreferences.Editor editor, String str) {
        try {
            editor.remove(str);
        } catch (Throwable th) {
            C1079b.m4607a(th, "SpUtil", "setPrefsLong");
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m4696a(SharedPreferences.Editor editor, String str, long j) {
        try {
            editor.putLong(str, j);
        } catch (Throwable th) {
            C1079b.m4607a(th, "SpUtil", "setPrefsLong");
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m4698a(SharedPreferences.Editor editor, String str, boolean z) {
        try {
            editor.putBoolean(str, z);
        } catch (Throwable th) {
            C1079b.m4607a(th, "SpUtil", "updatePrefsBoolean");
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m4697a(SharedPreferences.Editor editor, String str, String str2) {
        try {
            editor.putString(str, str2);
        } catch (Throwable th) {
            C1079b.m4607a(th, "SpUtil", "setPrefsStr");
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m4695a(SharedPreferences.Editor editor, String str, int i) {
        try {
            editor.putInt(str, i);
        } catch (Throwable th) {
            C1079b.m4607a(th, "SpUtil", "setPrefsInt");
        }
    }

    /* JADX INFO: renamed from: a */
    public static long m4689a(Context context, String str, String str2, long j) {
        try {
            return context.getSharedPreferences(str, 0).getLong(str2, j);
        } catch (Throwable th) {
            C1079b.m4607a(th, "SpUtil", "getPrefsLong");
            return j;
        }
    }

    /* JADX INFO: renamed from: a */
    public static int m4688a(Context context, String str, String str2, int i) {
        try {
            return context.getSharedPreferences(str, 0).getInt(str2, i);
        } catch (Throwable th) {
            C1079b.m4607a(th, "SpUtil", "getPrefsInt");
            return i;
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m4699a(Context context, String str, String str2, boolean z) {
        try {
            return context.getSharedPreferences(str, 0).getBoolean(str2, z);
        } catch (Throwable th) {
            C1079b.m4607a(th, "SpUtil", "getPrefsBoolean");
            return z;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m4692a(Context context, String str, String str2, String str3) {
        try {
            return context.getSharedPreferences(str, 0).getString(str2, str3);
        } catch (Throwable th) {
            C1079b.m4607a(th, "SpUtil", "getPrefsInt");
            return str3;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m4691a(Context context) {
        return context == null ? "00:00:00:00:00:00" : m4692a(context, "pref", "smac", "00:00:00:00:00:00");
    }
}
