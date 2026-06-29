package com.taobao.sophix.e;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class i {
    public static int a(Context context, String str, int i) {
        return context == null ? i : context.getSharedPreferences("sp_sophix", 0).getInt(str, i);
    }

    public static void b(Context context, String str, int i) {
        if (context == null) {
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("sp_sophix", 0).edit();
        editorEdit.putInt(str, i);
        if (editorEdit.commit()) {
            return;
        }
        d.d("SharedPrefUtils", "putInt fail", "key", str);
    }

    public static boolean a(Context context, String str, boolean z) {
        return context == null ? z : context.getSharedPreferences("sp_sophix", 0).getBoolean(str, z);
    }

    public static void b(Context context, String str, boolean z) {
        if (context == null) {
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("sp_sophix", 0).edit();
        editorEdit.putBoolean(str, z);
        if (editorEdit.commit()) {
            return;
        }
        d.d("SharedPrefUtils", "putBoolean fail", "key", str);
    }

    public static String a(Context context, String str, String str2) {
        return context == null ? str2 : context.getSharedPreferences("sp_sophix", 0).getString(str, str2);
    }

    public static void b(Context context, String str, String str2) {
        if (context == null) {
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("sp_sophix", 0).edit();
        editorEdit.putString(str, str2);
        if (editorEdit.commit()) {
            return;
        }
        d.d("SharedPrefUtils", "putString fail", "key", str);
    }

    public static void a(Context context, String str) {
        if (context == null) {
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("sp_sophix", 0).edit();
        editorEdit.remove(str);
        if (editorEdit.commit()) {
            return;
        }
        d.d("SharedPrefUtils", "remove fail", "key", str);
    }

    public static void a(Context context) {
        if (context == null) {
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("sp_sophix", 0).edit();
        editorEdit.clear();
        if (editorEdit.commit()) {
            return;
        }
        d.d("SharedPrefUtils", "clear fail", new Object[0]);
    }
}
