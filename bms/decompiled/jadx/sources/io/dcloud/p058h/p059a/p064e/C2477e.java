package io.dcloud.p058h.p059a.p064e;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: renamed from: io.dcloud.h.a.e.e */
/* JADX INFO: loaded from: classes.dex */
public class C2477e {
    /* JADX INFO: renamed from: a */
    public static void m6556a(Context context, String str, String str2, String str3) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        editorEdit.putString(str2, str3);
        editorEdit.apply();
    }

    /* JADX INFO: renamed from: a */
    public static String m6555a(Context context, String str, String str2) {
        try {
            return context.getSharedPreferences(str, 0).getString(str2, "");
        } catch (Exception unused) {
            return "";
        }
    }
}
