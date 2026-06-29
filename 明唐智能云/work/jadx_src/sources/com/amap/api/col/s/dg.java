package com.amap.api.col.s;

import android.content.Context;
import android.os.Build;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: ErrorLogManager.java */
/* JADX INFO: loaded from: classes.dex */
public class dg {
    private static WeakReference<eb> a = null;
    private static boolean b = true;
    private static WeakReference<eu> c = null;
    private static WeakReference<eu> d = null;
    private static String[] e = new String[10];
    private static int f = 0;
    private static boolean g = false;
    private static int h;
    private static ch i;

    private static boolean a(ch chVar) {
        return chVar != null && chVar.f();
    }

    private static void a(Context context, ch chVar, int i2, String str, String str2) {
        String str3;
        String strA = eh.a();
        String strA2 = eh.a(context, chVar);
        bw.a(context);
        String strA3 = eh.a(strA2, strA, i2, str, str2);
        if (strA3 == null || "".equals(strA3)) {
            return;
        }
        String strB = ce.b(str2);
        if (i2 == 1) {
            str3 = dd.b;
        } else if (i2 == 2) {
            str3 = dd.d;
        } else if (i2 != 0) {
            return;
        } else {
            str3 = dd.c;
        }
        String str4 = str3;
        eb ebVarA = eh.a(a);
        eh.a(context, ebVarA, str4, 1000, 4096000, "1");
        if (ebVarA.e == null) {
            ebVarA.e = new dk(new dl(new dn(new Cdo())));
        }
        try {
            ec.a(strB, ci.a(strA3.replaceAll("\n", "<br/>")), ebVarA);
        } catch (Throwable unused) {
        }
    }

    static void a(Context context) {
        String strA;
        ch chVar;
        List<ch> listA = dd.a();
        if (listA == null || listA.size() == 0 || (strA = a(listA)) == null || "".equals(strA) || (chVar = i) == null) {
            return;
        }
        a(context, chVar, 2, "ANR", strA);
    }

    public static void a(Context context, Throwable th, int i2, String str, String str2) {
        String strA = ci.a(th);
        ch chVarA = a(strA);
        if (a(chVarA)) {
            String strReplaceAll = strA.replaceAll("\n", "<br/>");
            String string = th.toString();
            if (string == null || "".equals(string)) {
                return;
            }
            StringBuilder sb = new StringBuilder();
            if (str != null) {
                sb.append("class:");
                sb.append(str);
            }
            if (str2 != null) {
                sb.append(" method:");
                sb.append(str2);
                sb.append("$<br/>");
            }
            sb.append(strReplaceAll);
            a(context, chVarA, i2, string, sb.toString());
        }
    }

    static void a(ch chVar, Context context, String str, String str2) {
        if (!a(chVar) || str == null || "".equals(str)) {
            return;
        }
        a(context, chVar, 1, str, str2);
    }

    static void b(Context context) {
        es esVar = new es(b);
        b = false;
        a(context, esVar, dd.c);
    }

    static void c(Context context) {
        WeakReference<eu> weakReference = c;
        if (weakReference == null || weakReference.get() == null) {
            c = new WeakReference<>(new et(context, 3600000, "hKey", new ev(context)));
        }
        a(context, c.get(), dd.d);
    }

    static void d(Context context) {
        WeakReference<eu> weakReference = d;
        if (weakReference == null || weakReference.get() == null) {
            d = new WeakReference<>(new et(context, 3600000, "gKey", new ev(context)));
        }
        a(context, d.get(), dd.b);
    }

    private static void a(final Context context, final eu euVar, final String str) {
        ex.a().b(new ey() { // from class: com.amap.api.col.s.dg.1
            @Override // com.amap.api.col.s.ey
            public final void a() {
                try {
                    synchronized (dg.class) {
                        eb ebVarA = eh.a(dg.a);
                        eh.a(context, ebVarA, str, 1000, 4096000, "1");
                        ebVarA.f = euVar;
                        if (ebVarA.g == null) {
                            ebVarA.g = new el(new ek(context, new ep(), new dl(new dn(new Cdo())), "QImtleSI6IiVzIiwicGxhdGZvcm0iOiJhbmRyb2lkIiwiZGl1IjoiJXMiLCJhZGl1IjoiJXMiLCJwa2ciOiIlcyIsIm1vZGVsIjoiJXMiLCJhcHBuYW1lIjoiJXMiLCJhcHB2ZXJzaW9uIjoiJXMiLCJzeXN2ZXJzaW9uIjoiJXMi", bw.f(context), ca.k(), ca.l(context), bw.c(context), Build.MODEL, bw.b(context), bw.d(context), Build.VERSION.RELEASE));
                        }
                        ebVarA.h = 3600000;
                        ec.a(ebVarA);
                    }
                } catch (Throwable th) {
                    df.c(th, "lg", "pul");
                }
            }
        });
    }

    private static ch a(String str) {
        List<ch> listA = dd.a();
        if (listA == null) {
            listA = new ArrayList();
        }
        if (str != null && !"".equals(str)) {
            for (ch chVar : listA) {
                if (dd.a(chVar.g(), str)) {
                    return chVar;
                }
            }
            if (str.contains("com.amap.api.col")) {
                try {
                    return ci.a();
                } catch (bv e2) {
                    e2.printStackTrace();
                }
            }
            if (str.contains("com.amap.co") || str.contains("com.amap.opensdk.co") || str.contains("com.amap.location")) {
                try {
                    ch chVarB = ci.b();
                    chVarB.a();
                    return chVarB;
                } catch (bv e3) {
                    e3.printStackTrace();
                }
            }
        }
        return null;
    }

    /* JADX WARN: Removed duplicated region for block: B:91:0x00ff  */
    /* JADX WARN: Removed duplicated region for block: B:93:0x0104 A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:88:0x00f8 -> B:109:0x00fb). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.lang.String a(java.util.List<com.amap.api.col.s.ch> r11) {
        /*
            Method dump skipped, instruction units count: 261
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.s.dg.a(java.util.List):java.lang.String");
    }

    private static String b() {
        StringBuilder sb = new StringBuilder();
        try {
            for (int i2 = f; i2 < 10 && i2 <= 9; i2++) {
                sb.append(e[i2]);
            }
            for (int i3 = 0; i3 < f; i3++) {
                sb.append(e[i3]);
            }
        } catch (Throwable th) {
            df.c(th, "alg", "gLI");
        }
        return sb.toString();
    }
}
