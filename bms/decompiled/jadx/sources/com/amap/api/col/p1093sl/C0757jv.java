package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Looper;
import android.text.TextUtils;
import com.taobao.weex.p023el.parse.Operators;
import java.util.List;
import java.util.Vector;
import java.util.concurrent.RejectedExecutionException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jv */
/* JADX INFO: compiled from: Log.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0757jv {

    /* JADX INFO: renamed from: a */
    public static final String f1880a = "/a/";

    /* JADX INFO: renamed from: b */
    static final String f1881b = "b";

    /* JADX INFO: renamed from: c */
    static final String f1882c = "c";

    /* JADX INFO: renamed from: d */
    static final String f1883d = "d";

    /* JADX INFO: renamed from: e */
    public static String f1884e = "s";

    /* JADX INFO: renamed from: f */
    public static final String f1885f = "g";

    /* JADX INFO: renamed from: g */
    public static final String f1886g = "h";

    /* JADX INFO: renamed from: h */
    public static final String f1887h = "e";

    /* JADX INFO: renamed from: i */
    public static final String f1888i = "f";

    /* JADX INFO: renamed from: j */
    public static final String f1889j = "j";

    /* JADX INFO: renamed from: k */
    public static final String f1890k = "k";

    /* JADX INFO: renamed from: l */
    private static long f1891l;

    /* JADX INFO: renamed from: m */
    private static Vector<C0728it> f1892m = new Vector<>();

    /* JADX INFO: renamed from: a */
    public static String m2875a(Context context, String str) {
        return context.getSharedPreferences("AMSKLG_CFG", 0).getString(str, "");
    }

    /* JADX INFO: renamed from: a */
    public static void m2878a(Context context, String str, String str2) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("AMSKLG_CFG", 0).edit();
        editorEdit.putString(str, str2);
        editorEdit.apply();
    }

    /* JADX INFO: renamed from: b */
    public static void m2881b(Context context, String str) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("AMSKLG_CFG", 0).edit();
        editorEdit.remove(str);
        editorEdit.apply();
    }

    /* JADX INFO: renamed from: c */
    public static String m2883c(Context context, String str) {
        return context.getFilesDir().getAbsolutePath() + f1880a + str;
    }

    /* JADX INFO: renamed from: a */
    public static void m2877a(final Context context) {
        try {
            if (System.currentTimeMillis() - f1891l < 60000) {
                return;
            }
            f1891l = System.currentTimeMillis();
            C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.jv.1
                @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                public final void runTask() {
                    try {
                        C0760jy.m2913b(context);
                        C0760jy.m2915d(context);
                        C0760jy.m2914c(context);
                        C0802lm.m3203a(context);
                        C0800lk.m3195a(context);
                    } catch (RejectedExecutionException unused) {
                    } catch (Throwable th) {
                        C0759jx.m2895c(th, "Lg", "proL");
                    }
                }
            });
        } catch (Throwable th) {
            C0759jx.m2895c(th, "Lg", "proL");
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2879a(C0728it c0728it) {
        try {
            synchronized (Looper.getMainLooper()) {
                if (c0728it == null) {
                    return;
                }
                if (f1892m.contains(c0728it)) {
                    return;
                }
                f1892m.add(c0728it);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    static List<C0728it> m2876a() {
        Vector<C0728it> vector;
        try {
            synchronized (Looper.getMainLooper()) {
                vector = f1892m;
            }
            return vector;
        } catch (Throwable th) {
            th.printStackTrace();
            return f1892m;
        }
    }

    /* JADX INFO: renamed from: a */
    static boolean m2880a(String[] strArr, String str) {
        if (strArr != null && str != null) {
            try {
                String[] strArrSplit = str.split("\n");
                for (String str2 : strArrSplit) {
                    String strTrim = str2.trim();
                    if (!TextUtils.isEmpty(strTrim) && strTrim.startsWith("at ") && strTrim.contains("uncaughtException")) {
                        return false;
                    }
                }
                for (String str3 : strArrSplit) {
                    if (m2882b(strArr, str3.trim())) {
                        return true;
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: b */
    static boolean m2882b(String[] strArr, String str) {
        if (strArr != null && str != null) {
            try {
                for (String str2 : strArr) {
                    str = str.trim();
                    if (str.startsWith("at ")) {
                        if (str.contains(str2 + Operators.DOT_STR) && str.endsWith(Operators.BRACKET_END_STR) && !str.contains("uncaughtException")) {
                            return true;
                        }
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        return false;
    }
}
