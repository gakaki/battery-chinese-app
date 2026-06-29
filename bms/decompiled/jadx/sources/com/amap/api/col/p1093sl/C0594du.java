package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: renamed from: com.amap.api.col.3sl.du */
/* JADX INFO: compiled from: SpUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0594du {
    /* JADX INFO: renamed from: a */
    public static void m1482a(Context context, String str, String str2, Object obj) {
        String simpleName = obj.getClass().getSimpleName();
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        if ("String".equals(simpleName)) {
            editorEdit.putString(str2, (String) obj);
        } else if ("Integer".equals(simpleName)) {
            editorEdit.putInt(str2, ((Integer) obj).intValue());
        } else if ("Boolean".equals(simpleName)) {
            editorEdit.putBoolean(str2, ((Boolean) obj).booleanValue());
        } else if ("Float".equals(simpleName)) {
            editorEdit.putFloat(str2, ((Float) obj).floatValue());
        } else if ("Long".equals(simpleName)) {
            editorEdit.putLong(str2, ((Long) obj).longValue());
        }
        editorEdit.commit();
    }

    /* JADX INFO: renamed from: b */
    public static Object m1483b(Context context, String str, String str2, Object obj) {
        String simpleName = obj.getClass().getSimpleName();
        SharedPreferences sharedPreferences = context.getSharedPreferences(str, 0);
        if ("String".equals(simpleName)) {
            return sharedPreferences.getString(str2, (String) obj);
        }
        if ("Integer".equals(simpleName)) {
            return Integer.valueOf(sharedPreferences.getInt(str2, ((Integer) obj).intValue()));
        }
        if ("Boolean".equals(simpleName)) {
            return Boolean.valueOf(sharedPreferences.getBoolean(str2, ((Boolean) obj).booleanValue()));
        }
        if ("Float".equals(simpleName)) {
            return Float.valueOf(sharedPreferences.getFloat(str2, ((Float) obj).floatValue()));
        }
        if ("Long".equals(simpleName)) {
            return Long.valueOf(sharedPreferences.getLong(str2, ((Long) obj).longValue()));
        }
        return null;
    }
}
