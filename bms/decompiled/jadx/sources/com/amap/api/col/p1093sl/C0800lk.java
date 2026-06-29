package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import java.lang.ref.WeakReference;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lk */
/* JADX INFO: compiled from: OfflineLocManager.java */
/* JADX INFO: loaded from: classes.dex */
public class C0800lk {

    /* JADX INFO: renamed from: a */
    static int f2214a = 1000;

    /* JADX INFO: renamed from: b */
    static boolean f2215b = false;

    /* JADX INFO: renamed from: c */
    static int f2216c = 20;

    /* JADX INFO: renamed from: d */
    static int f2217d = 0;

    /* JADX INFO: renamed from: e */
    private static WeakReference<C0796lg> f2218e = null;

    /* JADX INFO: renamed from: f */
    private static int f2219f = 10;

    @Deprecated
    /* JADX INFO: renamed from: a */
    public static synchronized void m3193a(int i, boolean z) {
        f2214a = i;
        f2215b = z;
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m3194a(int i, boolean z, int i2, int i3) {
        f2214a = i;
        f2215b = z;
        if (i2 < 10 || i2 > 100) {
            i2 = 20;
        }
        f2216c = i2;
        if (i2 / 5 > f2219f) {
            f2219f = i2 / 5;
        }
        f2217d = i3;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.lk$a */
    /* JADX INFO: compiled from: OfflineLocManager.java */
    static class a extends AbstractRunnableC0821me {

        /* JADX INFO: renamed from: a */
        private int f2220a;

        /* JADX INFO: renamed from: b */
        private Context f2221b;

        /* JADX INFO: renamed from: c */
        private C0799lj f2222c;

        a(Context context, int i) {
            this.f2221b = context;
            this.f2220a = i;
        }

        a(Context context, C0799lj c0799lj) {
            this(context, 1);
            this.f2222c = c0799lj;
        }

        @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
        public final void runTask() {
            int i = this.f2220a;
            if (i == 1) {
                try {
                    synchronized (C0800lk.class) {
                        String string = Long.toString(System.currentTimeMillis());
                        C0796lg c0796lgM3211a = C0803ln.m3211a(C0800lk.f2218e);
                        C0803ln.m3216a(this.f2221b, c0796lgM3211a, C0757jv.f1888i, C0800lk.f2214a, 2097152, "6");
                        if (c0796lgM3211a.f2203e == null) {
                            c0796lgM3211a.f2203e = new C0776kn(new C0778kp(new C0779kq(new C0778kp())));
                        }
                        C0797lh.m3186a(string, this.f2222c.m3191a(), c0796lgM3211a);
                    }
                    return;
                } catch (Throwable th) {
                    C0759jx.m2895c(th, "ofm", "aple");
                    return;
                }
            }
            if (i == 2) {
                try {
                    C0796lg c0796lgM3211a2 = C0803ln.m3211a(C0800lk.f2218e);
                    C0803ln.m3216a(this.f2221b, c0796lgM3211a2, C0757jv.f1888i, C0800lk.f2214a, 2097152, "6");
                    c0796lgM3211a2.f2206h = 14400000;
                    if (c0796lgM3211a2.f2205g == null) {
                        c0796lgM3211a2.f2205g = new C0807lr(new C0806lq(this.f2221b, new C0811lv(), new C0776kn(new C0778kp(new C0779kq())), new String(C0744ji.m2808a()), C0716ih.m2415f(this.f2221b), C0720il.m2534k(), C0720il.m2527h(), C0720il.m2524f(this.f2221b), C0720il.m2506a(), Build.MANUFACTURER, Build.DEVICE, C0720il.m2539n(), C0716ih.m2411c(this.f2221b), Build.MODEL, C0716ih.m2413d(this.f2221b), C0716ih.m2409b(this.f2221b), C0720il.m2522e(this.f2221b), C0720il.m2507a(this.f2221b), String.valueOf(Build.VERSION.SDK_INT), C0734iz.m2724a(this.f2221b).m2729a()));
                    }
                    if (TextUtils.isEmpty(c0796lgM3211a2.f2207i)) {
                        c0796lgM3211a2.f2207i = "fKey";
                    }
                    c0796lgM3211a2.f2204f = new C0815lz(this.f2221b, c0796lgM3211a2.f2206h, c0796lgM3211a2.f2207i, new C0813lx(this.f2221b, C0800lk.f2215b, C0800lk.f2219f * 1024, C0800lk.f2216c * 1024, "offLocKey", C0800lk.f2217d * 1024));
                    C0797lh.m3184a(c0796lgM3211a2);
                } catch (Throwable th2) {
                    C0759jx.m2895c(th2, "ofm", "uold");
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m3196a(C0799lj c0799lj, Context context) {
        C0820md.m3332a().m3341a(new a(context, c0799lj));
    }

    /* JADX INFO: renamed from: a */
    public static void m3195a(Context context) {
        C0820md.m3332a().m3341a(new a(context, 2));
    }
}
