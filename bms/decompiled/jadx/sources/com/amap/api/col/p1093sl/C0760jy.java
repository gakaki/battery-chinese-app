package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Build;
import java.io.EOFException;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jy */
/* JADX INFO: compiled from: ErrorLogManager.java */
/* JADX INFO: loaded from: classes.dex */
public class C0760jy {

    /* JADX INFO: renamed from: a */
    private static WeakReference<C0796lg> f1906a = null;

    /* JADX INFO: renamed from: b */
    private static boolean f1907b = true;

    /* JADX INFO: renamed from: c */
    private static WeakReference<AbstractC0817ma> f1908c = null;

    /* JADX INFO: renamed from: d */
    private static WeakReference<AbstractC0817ma> f1909d = null;

    /* JADX INFO: renamed from: e */
    private static String[] f1910e = new String[10];

    /* JADX INFO: renamed from: f */
    private static int f1911f = 0;

    /* JADX INFO: renamed from: g */
    private static boolean f1912g = false;

    /* JADX INFO: renamed from: h */
    private static int f1913h;

    /* JADX INFO: renamed from: i */
    private static C0728it f1914i;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.jy$a */
    /* JADX INFO: compiled from: ErrorLogManager.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo2782a(int i);
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2911a(C0728it c0728it) {
        return c0728it != null && c0728it.m2638e();
    }

    /* JADX INFO: renamed from: a */
    private static void m2904a(Context context, C0728it c0728it, int i, String str, String str2) {
        String str3;
        String strM3212a = C0803ln.m3212a();
        String strM3213a = C0803ln.m3213a(context, c0728it);
        C0716ih.m2405a(context);
        String strM3214a = C0803ln.m3214a(strM3213a, strM3212a, i, str, str2);
        if (strM3214a == null || "".equals(strM3214a)) {
            return;
        }
        String strM2592c = C0724ip.m2592c(str2);
        if (i == 1) {
            str3 = C0757jv.f1881b;
        } else if (i == 2) {
            str3 = C0757jv.f1883d;
        } else if (i != 0) {
            return;
        } else {
            str3 = C0757jv.f1882c;
        }
        String str4 = str3;
        C0796lg c0796lgM3211a = C0803ln.m3211a(f1906a);
        C0803ln.m3216a(context, c0796lgM3211a, str4, 1000, 4096000, "1");
        if (c0796lgM3211a.f2203e == null) {
            c0796lgM3211a.f2203e = new C0775km(new C0776kn(new C0778kp(new C0779kq())));
        }
        try {
            C0797lh.m3186a(strM2592c, C0729iu.m2664a(strM3214a.replaceAll("\n", "<br/>")), c0796lgM3211a);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    static void m2903a(Context context) {
        String strM2901a;
        C0728it c0728it;
        List<C0728it> listM2876a = C0757jv.m2876a();
        if (listM2876a == null || listM2876a.size() == 0 || (strM2901a = m2901a(listM2876a)) == null || "".equals(strM2901a) || (c0728it = f1914i) == null) {
            return;
        }
        m2904a(context, c0728it, 2, "ANR", strM2901a);
    }

    /* JADX INFO: renamed from: a */
    public static void m2905a(Context context, C0728it c0728it, String str, int i, String str2, String str3) {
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
        m2904a(context, c0728it, i, str2, sb.toString());
    }

    /* JADX INFO: renamed from: a */
    public static void m2909a(Context context, Throwable th, int i, String str, String str2) {
        String strM2655a = C0729iu.m2655a(th);
        C0728it c0728itM2899a = m2899a(strM2655a);
        if (m2911a(c0728itM2899a)) {
            String strReplaceAll = strM2655a.replaceAll("\n", "<br/>");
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
            m2904a(context, c0728itM2899a, i, string, sb.toString());
        }
    }

    /* JADX INFO: renamed from: a */
    static void m2910a(C0728it c0728it, Context context, String str, String str2) {
        if (!m2911a(c0728it) || str == null || "".equals(str)) {
            return;
        }
        m2904a(context, c0728it, 1, str, str2);
    }

    /* JADX INFO: renamed from: a */
    public static void m2906a(final Context context, final C0728it c0728it, final String str, final C0796lg c0796lg, final String str2) {
        try {
            C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.jy.1
                @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                public final void runTask() {
                    String strM2900a = C0760jy.m2900a(context, c0728it, str, str2);
                    if (c0796lg.f2203e == null) {
                        c0796lg.f2203e = new C0775km(new C0776kn(new C0778kp(new C0779kq())));
                    }
                    try {
                        C0797lh.m3186a(C0724ip.m2592c(strM2900a), C0729iu.m2664a(strM2900a), c0796lg);
                    } catch (Throwable unused) {
                    }
                }
            });
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    static void m2913b(Context context) {
        C0814ly c0814ly = new C0814ly(f1907b);
        f1907b = false;
        m2908a(context, c0814ly, C0757jv.f1882c);
    }

    /* JADX INFO: renamed from: c */
    static void m2914c(Context context) {
        WeakReference<AbstractC0817ma> weakReference = f1908c;
        if (weakReference == null || weakReference.get() == null) {
            f1908c = new WeakReference<>(new C0815lz(context, 3600000, "hKey", new C0818mb(context, false)));
        }
        m2908a(context, f1908c.get(), C0757jv.f1883d);
    }

    /* JADX INFO: renamed from: d */
    static void m2915d(Context context) {
        WeakReference<AbstractC0817ma> weakReference = f1909d;
        if (weakReference == null || weakReference.get() == null) {
            f1909d = new WeakReference<>(new C0815lz(context, 3600000, "gKey", new C0818mb(context, false)));
        }
        m2908a(context, f1909d.get(), C0757jv.f1881b);
    }

    /* JADX INFO: renamed from: a */
    private static void m2908a(final Context context, final AbstractC0817ma abstractC0817ma, final String str) {
        C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.jy.2
            @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
            public final void runTask() {
                try {
                    synchronized (C0760jy.class) {
                        C0796lg c0796lgM3211a = C0803ln.m3211a(C0760jy.f1906a);
                        C0803ln.m3216a(context, c0796lgM3211a, str, 1000, 4096000, "1");
                        c0796lgM3211a.f2204f = abstractC0817ma;
                        if (c0796lgM3211a.f2205g == null) {
                            c0796lgM3211a.f2205g = new C0807lr(new C0806lq(context, new C0811lv(), new C0776kn(new C0778kp(new C0779kq())), "QImtleSI6IiVzIiwicGxhdGZvcm0iOiJhbmRyb2lkIiwiZGl1IjoiJXMiLCJhZGl1IjoiJXMiLCJwa2ciOiIlcyIsIm1vZGVsIjoiJXMiLCJhcHBuYW1lIjoiJXMiLCJhcHB2ZXJzaW9uIjoiJXMiLCJzeXN2ZXJzaW9uIjoiJXMi", C0716ih.m2415f(context), C0720il.m2534k(), C0720il.m2544p(context), C0716ih.m2411c(context), Build.MODEL, C0716ih.m2409b(context), C0716ih.m2413d(context), Build.VERSION.RELEASE));
                        }
                        c0796lgM3211a.f2206h = 3600000;
                        C0797lh.m3184a(c0796lgM3211a);
                    }
                } catch (Throwable th) {
                    C0759jx.m2895c(th, "lg", "pul");
                }
            }
        });
    }

    /* JADX INFO: renamed from: a */
    public static void m2907a(final Context context, final C0796lg c0796lg, final a aVar) {
        try {
            C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.jy.3
                @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                public final void runTask() {
                    try {
                        synchronized (C0760jy.class) {
                            if (c0796lg.f2205g == null) {
                                c0796lg.f2205g = new C0807lr(new C0806lq(context, new C0811lv(), new C0776kn(new C0778kp(new C0779kq())), "QImtleSI6IiVzIiwicGxhdGZvcm0iOiJhbmRyb2lkIiwiZGl1IjoiJXMiLCJhZGl1IjoiJXMiLCJwa2ciOiIlcyIsIm1vZGVsIjoiJXMiLCJhcHBuYW1lIjoiJXMiLCJhcHB2ZXJzaW9uIjoiJXMiLCJzeXN2ZXJzaW9uIjoiJXMi", C0716ih.m2415f(context), C0720il.m2534k(), C0720il.m2544p(context), C0716ih.m2411c(context), Build.MODEL, C0716ih.m2409b(context), C0716ih.m2413d(context), Build.VERSION.RELEASE));
                            }
                            int iM3184a = C0797lh.m3184a(c0796lg);
                            a aVar2 = aVar;
                            if (aVar2 != null) {
                                aVar2.mo2782a(iM3184a);
                            }
                        }
                    } catch (Throwable th) {
                        C0759jx.m2895c(th, "lg", "pul");
                    }
                }
            });
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private static C0728it m2899a(String str) {
        List<C0728it> listM2876a = C0757jv.m2876a();
        if (listM2876a == null) {
            listM2876a = new ArrayList();
        }
        if (str != null && !"".equals(str)) {
            for (C0728it c0728it : listM2876a) {
                if (C0757jv.m2880a(c0728it.m2639f(), str)) {
                    return c0728it;
                }
            }
            if (str.contains("com.amap.api.col")) {
                try {
                    return C0729iu.m2651a();
                } catch (C0715ig e) {
                    e.printStackTrace();
                }
            }
            if (str.contains("com.amap.co") || str.contains("com.amap.opensdk.co") || str.contains("com.amap.location")) {
                try {
                    C0728it c0728itM2665b = C0729iu.m2665b();
                    c0728itM2665b.m2634a(true);
                    return c0728itM2665b;
                } catch (C0715ig e2) {
                    e2.printStackTrace();
                }
            }
        }
        return null;
    }

    /* JADX WARN: Removed duplicated region for block: B:91:0x00fe  */
    /* JADX WARN: Removed duplicated region for block: B:93:0x0103 A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:88:0x00f7 -> B:107:0x00fa). Please report as a decompilation issue!!! */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static String m2901a(List<C0728it> list) {
        C0782kt c0782kt;
        FileInputStream fileInputStream;
        File file;
        try {
            try {
                file = new File("/data/anr/traces.txt");
            } catch (Throwable th) {
                C0759jx.m2895c(th, "alg", "getA");
            }
        } catch (FileNotFoundException unused) {
            c0782kt = null;
            fileInputStream = null;
        } catch (Throwable th2) {
            th = th2;
            c0782kt = null;
            fileInputStream = null;
        }
        if (!file.exists()) {
            return null;
        }
        fileInputStream = new FileInputStream(file);
        try {
            if (fileInputStream.available() > 1024000) {
                fileInputStream.skip(r3 - 1024000);
            }
            c0782kt = new C0782kt(fileInputStream, C0781ks.f1983b);
            boolean z = false;
            while (true) {
                try {
                    String strTrim = c0782kt.m3053a().trim();
                    if (strTrim.contains("pid")) {
                        while (!strTrim.startsWith("\"main\"")) {
                            strTrim = c0782kt.m3053a();
                        }
                        z = true;
                    }
                    if (!strTrim.equals("") || !z) {
                        if (z) {
                            try {
                                if (f1911f > 9) {
                                    f1911f = 0;
                                }
                                String[] strArr = f1910e;
                                int i = f1911f;
                                strArr[i] = strTrim;
                                f1911f = i + 1;
                            } catch (Throwable th3) {
                                C0759jx.m2895c(th3, "alg", "aDa");
                            }
                            int i2 = f1913h;
                            if (i2 == 5) {
                                break;
                            }
                            if (f1912g) {
                                f1913h = i2 + 1;
                            } else {
                                Iterator<C0728it> it = list.iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        C0728it next = it.next();
                                        boolean zM2882b = C0757jv.m2882b(next.m2639f(), strTrim);
                                        f1912g = zM2882b;
                                        if (zM2882b) {
                                            f1914i = next;
                                            break;
                                        }
                                    }
                                }
                            }
                        }
                    }
                } catch (EOFException unused2) {
                } catch (FileNotFoundException unused3) {
                } catch (Throwable th4) {
                    th = th4;
                    try {
                        C0759jx.m2895c(th, "alg", "getA");
                        if (c0782kt != null) {
                            try {
                                c0782kt.close();
                            } catch (Throwable th5) {
                                C0759jx.m2895c(th5, "alg", "getA");
                            }
                        }
                        if (fileInputStream != null) {
                            fileInputStream.close();
                        }
                        if (f1912g) {
                        }
                    } finally {
                    }
                }
            }
            try {
                c0782kt.close();
            } catch (Throwable th6) {
                C0759jx.m2895c(th6, "alg", "getA");
            }
            fileInputStream.close();
            break;
        } catch (FileNotFoundException unused4) {
            c0782kt = null;
        } catch (Throwable th7) {
            th = th7;
            c0782kt = null;
        }
        if (f1912g) {
            return m2912b();
        }
        return null;
        if (c0782kt != null) {
            try {
                c0782kt.close();
            } catch (Throwable th8) {
                C0759jx.m2895c(th8, "alg", "getA");
            }
        }
        if (fileInputStream != null) {
            fileInputStream.close();
        }
        if (f1912g) {
        }
    }

    /* JADX INFO: renamed from: b */
    private static String m2912b() {
        StringBuilder sb = new StringBuilder();
        try {
            for (int i = f1911f; i < 10 && i <= 9; i++) {
                sb.append(f1910e[i]);
            }
            for (int i2 = 0; i2 < f1911f; i2++) {
                sb.append(f1910e[i2]);
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "alg", "gLI");
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: a */
    static /* synthetic */ String m2900a(Context context, C0728it c0728it, String str, String str2) {
        String strM3212a = C0803ln.m3212a();
        String strM3213a = C0803ln.m3213a(context, c0728it);
        C0716ih.m2405a(context);
        return C0803ln.m3215a(strM3213a, strM3212a, str, str2);
    }
}
