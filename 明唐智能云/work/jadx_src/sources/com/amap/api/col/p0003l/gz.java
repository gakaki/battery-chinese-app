package com.amap.api.col.p0003l;

import android.content.Context;
import android.os.Build;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: ErrorLogManager.java */
/* JADX INFO: loaded from: classes.dex */
public class gz {
    private static WeakReference<ig> a = null;
    private static boolean b = true;
    private static WeakReference<ja> c = null;
    private static WeakReference<ja> d = null;
    private static String[] e = new String[10];
    private static int f = 0;
    private static boolean g = false;
    private static int h;
    private static fu i;

    /* JADX INFO: compiled from: ErrorLogManager.java */
    public interface a {
        void a(int i);
    }

    private static boolean a(fu fuVar) {
        return fuVar != null && fuVar.e();
    }

    private static void a(Context context, fu fuVar, int i2, String str, String str2) {
        String str3;
        String strA = in.a();
        String strA2 = in.a(context, fuVar);
        fj.a(context);
        String strA3 = in.a(strA2, strA, i2, str, str2);
        if (strA3 == null || "".equals(strA3)) {
            return;
        }
        String strC = fq.c(str2);
        if (i2 == 1) {
            str3 = gw.b;
        } else if (i2 == 2) {
            str3 = gw.d;
        } else if (i2 != 0) {
            return;
        } else {
            str3 = gw.c;
        }
        String str4 = str3;
        ig igVarA = in.a(a);
        in.a(context, igVarA, str4, 1000, 4096000, "1");
        if (igVarA.e == null) {
            igVarA.e = new hn(new ho(new hq(new hr())));
        }
        try {
            ih.a(strC, fv.a(strA3.replaceAll("\n", "<br/>")), igVarA);
        } catch (Throwable unused) {
        }
    }

    static void a(Context context) {
        String strA;
        fu fuVar;
        List<fu> listA = gw.a();
        if (listA == null || listA.size() == 0 || (strA = a(listA)) == null || "".equals(strA) || (fuVar = i) == null) {
            return;
        }
        a(context, fuVar, 2, "ANR", strA);
    }

    public static void a(Context context, fu fuVar, String str, int i2, String str2, String str3) {
        if (str2 == null || "".equals(str2)) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        if (str2 != null) {
            sb.append("class:");
            sb.append(str2);
        }
        if (str3 != null) {
            sb.append(" method:");
            sb.append(str3);
            sb.append("$<br/>");
        }
        sb.append(str);
        a(context, fuVar, i2, str2, sb.toString());
    }

    public static void a(Context context, Throwable th, int i2, String str, String str2) {
        String strA = fv.a(th);
        fu fuVarA = a(strA);
        if (a(fuVarA)) {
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
            a(context, fuVarA, i2, string, sb.toString());
        }
    }

    static void a(fu fuVar, Context context, String str, String str2) {
        if (!a(fuVar) || str == null || "".equals(str)) {
            return;
        }
        a(context, fuVar, 1, str, str2);
    }

    public static void a(final Context context, final fu fuVar, final String str, final ig igVar, final String str2) {
        try {
            jd.a().a(new je() { // from class: com.amap.api.col.3l.gz.1
                @Override // com.amap.api.col.p0003l.je
                public final void runTask() {
                    String strA = gz.a(context, fuVar, str, str2);
                    if (igVar.e == null) {
                        igVar.e = new hn(new ho(new hq(new hr())));
                    }
                    try {
                        ih.a(fq.c(strA), fv.a(strA), igVar);
                    } catch (Throwable unused) {
                    }
                }
            });
        } catch (Throwable unused) {
        }
    }

    static void b(Context context) {
        iy iyVar = new iy(b);
        b = false;
        a(context, iyVar, gw.c);
    }

    static void c(Context context) {
        WeakReference<ja> weakReference = c;
        if (weakReference == null || weakReference.get() == null) {
            c = new WeakReference<>(new iz(context, 3600000, "hKey", new jb(context, false)));
        }
        a(context, c.get(), gw.d);
    }

    static void d(Context context) {
        WeakReference<ja> weakReference = d;
        if (weakReference == null || weakReference.get() == null) {
            d = new WeakReference<>(new iz(context, 3600000, "gKey", new jb(context, false)));
        }
        a(context, d.get(), gw.b);
    }

    private static void a(final Context context, final ja jaVar, final String str) {
        jd.a().a(new je() { // from class: com.amap.api.col.3l.gz.2
            @Override // com.amap.api.col.p0003l.je
            public final void runTask() {
                try {
                    synchronized (gz.class) {
                        ig igVarA = in.a(gz.a);
                        in.a(context, igVarA, str, 1000, 4096000, "1");
                        igVarA.f = jaVar;
                        if (igVarA.g == null) {
                            igVarA.g = new ir(new iq(context, new iv(), new ho(new hq(new hr())), "QImtleSI6IiVzIiwicGxhdGZvcm0iOiJhbmRyb2lkIiwiZGl1IjoiJXMiLCJhZGl1IjoiJXMiLCJwa2ciOiIlcyIsIm1vZGVsIjoiJXMiLCJhcHBuYW1lIjoiJXMiLCJhcHB2ZXJzaW9uIjoiJXMiLCJzeXN2ZXJzaW9uIjoiJXMi", fj.f(context), fm.k(), fm.p(context), fj.c(context), Build.MODEL, fj.b(context), fj.d(context), Build.VERSION.RELEASE));
                        }
                        igVarA.h = 3600000;
                        ih.a(igVarA);
                    }
                } catch (Throwable th) {
                    gy.b(th, "lg", "pul");
                }
            }
        });
    }

    public static void a(final Context context, final ig igVar, final a aVar) {
        try {
            jd.a().a(new je() { // from class: com.amap.api.col.3l.gz.3
                @Override // com.amap.api.col.p0003l.je
                public final void runTask() {
                    try {
                        synchronized (gz.class) {
                            if (igVar.g == null) {
                                igVar.g = new ir(new iq(context, new iv(), new ho(new hq(new hr())), "QImtleSI6IiVzIiwicGxhdGZvcm0iOiJhbmRyb2lkIiwiZGl1IjoiJXMiLCJhZGl1IjoiJXMiLCJwa2ciOiIlcyIsIm1vZGVsIjoiJXMiLCJhcHBuYW1lIjoiJXMiLCJhcHB2ZXJzaW9uIjoiJXMiLCJzeXN2ZXJzaW9uIjoiJXMi", fj.f(context), fm.k(), fm.p(context), fj.c(context), Build.MODEL, fj.b(context), fj.d(context), Build.VERSION.RELEASE));
                            }
                            int iA = ih.a(igVar);
                            if (aVar != null) {
                                aVar.a(iA);
                            }
                        }
                    } catch (Throwable th) {
                        gy.b(th, "lg", "pul");
                    }
                }
            });
        } catch (Throwable unused) {
        }
    }

    private static fu a(String str) {
        List<fu> listA = gw.a();
        if (listA == null) {
            listA = new ArrayList();
        }
        if (str != null && !"".equals(str)) {
            for (fu fuVar : listA) {
                if (gw.a(fuVar.f(), str)) {
                    return fuVar;
                }
            }
            if (str.contains("com.amap.api.col")) {
                try {
                    return fv.a();
                } catch (fi e2) {
                    e2.printStackTrace();
                }
            }
            if (str.contains("com.amap.co") || str.contains("com.amap.opensdk.co") || str.contains("com.amap.location")) {
                try {
                    fu fuVarB = fv.b();
                    fuVarB.a(true);
                    return fuVarB;
                } catch (fi e3) {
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
    private static java.lang.String a(java.util.List<com.amap.api.col.p0003l.fu> r11) {
        /*
            Method dump skipped, instruction units count: 261
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.p0003l.gz.a(java.util.List):java.lang.String");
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
            gy.b(th, "alg", "gLI");
        }
        return sb.toString();
    }

    static /* synthetic */ String a(Context context, fu fuVar, String str, String str2) {
        String strA = in.a();
        String strA2 = in.a(context, fuVar);
        fj.a(context);
        return in.a(strA2, strA, str, str2);
    }
}
