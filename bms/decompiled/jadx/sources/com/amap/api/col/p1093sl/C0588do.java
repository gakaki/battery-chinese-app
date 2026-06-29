package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: renamed from: com.amap.api.col.3sl.do */
/* JADX INFO: compiled from: PreferenceTools.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0588do {
    /* JADX INFO: renamed from: a */
    public static void m1453a(Context context, String str, String str2, Object obj) {
        if (context == null) {
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        if (obj instanceof String) {
            editorEdit.putString(str2, (String) obj);
        } else if (obj instanceof Integer) {
            editorEdit.putInt(str2, ((Integer) obj).intValue());
        } else if (obj instanceof Boolean) {
            editorEdit.putBoolean(str2, ((Boolean) obj).booleanValue());
        } else if (obj instanceof Float) {
            editorEdit.putFloat(str2, ((Float) obj).floatValue());
        } else if (obj instanceof Long) {
            editorEdit.putLong(str2, ((Long) obj).longValue());
        } else {
            editorEdit.putString(str2, obj.toString());
        }
        editorEdit.apply();
    }

    /* JADX INFO: renamed from: a */
    public static String m1452a(Context context, String str, String str2, String str3) {
        Object objM1454b = m1454b(context, str, str2, str3);
        return objM1454b != null ? (String) objM1454b : str3;
    }

    /* JADX INFO: renamed from: a */
    public static Long m1451a(Context context, String str, String str2, Long l) {
        Object objM1454b = m1454b(context, str, str2, l);
        return objM1454b != null ? (Long) objM1454b : l;
    }

    /* JADX INFO: renamed from: b */
    private static Object m1454b(Context context, String str, String str2, Object obj) {
        if (context == null) {
            return null;
        }
        SharedPreferences sharedPreferences = context.getSharedPreferences(str, 0);
        if (obj instanceof String) {
            return sharedPreferences.getString(str2, (String) obj);
        }
        if (obj instanceof Integer) {
            return Integer.valueOf(sharedPreferences.getInt(str2, ((Integer) obj).intValue()));
        }
        if (obj instanceof Boolean) {
            return Boolean.valueOf(sharedPreferences.getBoolean(str2, ((Boolean) obj).booleanValue()));
        }
        if (obj instanceof Float) {
            return Float.valueOf(sharedPreferences.getFloat(str2, ((Float) obj).floatValue()));
        }
        if (obj instanceof Long) {
            return Long.valueOf(sharedPreferences.getLong(str2, ((Long) obj).longValue()));
        }
        return null;
    }
}
