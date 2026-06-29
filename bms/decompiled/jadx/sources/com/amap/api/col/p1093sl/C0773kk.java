package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import java.util.Arrays;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kk */
/* JADX INFO: compiled from: SPUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0773kk {

    /* JADX INFO: renamed from: a */
    static byte[] f1977a;

    /* JADX INFO: renamed from: b */
    static byte[] f1978b;

    /* JADX INFO: renamed from: c */
    private String f1979c;

    public C0773kk(String str) {
        this.f1979c = C0724ip.m2591b(TextUtils.isDigitsOnly(str) ? "SPUtil" : str);
    }

    /* JADX INFO: renamed from: a */
    public static void m2981a(Context context, String str, String str2, String str3) {
        if (context == null || TextUtils.isEmpty(str2) || TextUtils.isEmpty(str3)) {
            return;
        }
        try {
            SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
            editorEdit.putString(str2, C0729iu.m2680g(m2990a(context, C0729iu.m2664a(str3))));
            m2982a(editorEdit);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m2990a(Context context, byte[] bArr) {
        try {
            return C0721im.m2570b(m2989a(context), bArr, m2992b(context));
        } catch (Throwable unused) {
            return new byte[0];
        }
    }

    /* JADX INFO: renamed from: b */
    public static byte[] m2993b(Context context, byte[] bArr) {
        try {
            return C0721im.m2567a(m2989a(context), bArr, m2992b(context));
        } catch (Exception unused) {
            return new byte[0];
        }
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m2989a(Context context) {
        if (context == null) {
            return new byte[0];
        }
        byte[] bArr = f1977a;
        if (bArr != null && bArr.length > 0) {
            return bArr;
        }
        byte[] bytes = C0716ih.m2415f(context).getBytes();
        f1977a = bytes;
        return bytes;
    }

    /* JADX INFO: renamed from: b */
    private static byte[] m2992b(Context context) {
        byte[] bArr = f1978b;
        if (bArr != null && bArr.length > 0) {
            return bArr;
        }
        byte[] bArrCopyOfRange = Arrays.copyOfRange(m2989a(context), 0, m2989a(context).length / 2);
        f1978b = bArrCopyOfRange;
        return bArrCopyOfRange;
    }

    /* JADX INFO: renamed from: a */
    public static String m2980a(Context context, String str, String str2) {
        if (context == null) {
            return "";
        }
        try {
            return C0729iu.m2657a(m2993b(context, C0729iu.m2674d(context.getSharedPreferences(str, 0).getString(str2, ""))));
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    public static SharedPreferences.Editor m2979a(Context context, String str) {
        if (context != null) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    return context.getSharedPreferences(str, 0).edit();
                }
            } catch (Throwable th) {
                C0756ju.m2870a(th, "sp", "ge");
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public static void m2982a(SharedPreferences.Editor editor) {
        if (editor == null) {
            return;
        }
        try {
            editor.apply();
        } catch (Throwable th) {
            C0756ju.m2870a(th, "sp", "cm");
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2987a(SharedPreferences.Editor editor, String str, boolean z) {
        try {
            editor.putBoolean(str, z);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "csp", "setPrefsStr");
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2984a(SharedPreferences.Editor editor, String str, int i) {
        try {
            editor.putInt(str, i);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "csp", "putPrefsInt");
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m2988a(Context context, String str, String str2, boolean z) {
        try {
            return context.getSharedPreferences(str, 0).getBoolean(str2, z);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "csp", "gbv");
            return z;
        }
    }

    /* JADX INFO: renamed from: a */
    public static int m2977a(Context context, String str, String str2, int i) {
        try {
            return context.getSharedPreferences(str, 0).getInt(str2, i);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "csp", "giv");
            return i;
        }
    }

    /* JADX INFO: renamed from: a */
    public static long m2978a(Context context, String str, String str2, long j) {
        try {
            return context.getSharedPreferences(str, 0).getLong(str2, j);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "csp", "glv");
            return j;
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2985a(SharedPreferences.Editor editor, String str, long j) {
        if (editor == null || TextUtils.isEmpty(str)) {
            return;
        }
        try {
            editor.putLong(str, j);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "csp", "plv");
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2986a(SharedPreferences.Editor editor, String str, String str2) {
        if (editor != null) {
            try {
                if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2)) {
                    editor.putString(str, str2);
                }
            } catch (Throwable th) {
                C0756ju.m2870a(th, "sp", "ps");
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public static String m2991b(Context context, String str, String str2, String str3) {
        if (context == null) {
            return null;
        }
        try {
            return context.getSharedPreferences(str, 0).getString(str2, str3);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "csp", "gsv");
            return str3;
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2983a(SharedPreferences.Editor editor, String str) {
        if (editor != null) {
            try {
                if (TextUtils.isEmpty(str)) {
                    return;
                }
                editor.remove(str);
            } catch (Throwable th) {
                C0756ju.m2870a(th, "sp", "rk");
            }
        }
    }
}
