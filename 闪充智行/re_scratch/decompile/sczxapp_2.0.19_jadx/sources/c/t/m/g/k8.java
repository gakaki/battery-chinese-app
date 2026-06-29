package c.t.m.g;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class k8 {
    public static Context a;

    public static void a(Context context) {
        a = context;
    }

    public static void b(String str, String str2, int i) {
        SharedPreferences.Editor editorEdit = a.getSharedPreferences(str, 0).edit();
        editorEdit.putInt(str2, i);
        editorEdit.apply();
    }

    public static int a(String str, String str2, int i) {
        Context context = a;
        return context == null ? i : context.getSharedPreferences(str, 0).getInt(str2, i);
    }

    public static void b(String str, String str2, long j) {
        SharedPreferences.Editor editorEdit = a.getSharedPreferences(str, 0).edit();
        editorEdit.putLong(str2, j);
        editorEdit.apply();
    }

    public static void b(String str, String str2, String str3) {
        SharedPreferences.Editor editorEdit = a.getSharedPreferences(str, 0).edit();
        editorEdit.putString(str2, str3);
        editorEdit.apply();
    }

    public static long a(String str, String str2, long j) {
        Context context = a;
        return context == null ? j : context.getSharedPreferences(str, 0).getLong(str2, j);
    }

    public static String a(String str, String str2, String str3) {
        Context context = a;
        return context == null ? str3 : context.getSharedPreferences(str, 0).getString(str2, str3);
    }
}
