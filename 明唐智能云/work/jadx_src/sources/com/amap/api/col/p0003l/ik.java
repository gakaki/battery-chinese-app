package com.amap.api.col.p0003l;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: OfflineLocManager.java */
/* JADX INFO: loaded from: classes.dex */
public class ik {
    static int a = 1000;
    static boolean b = false;
    static int c = 20;
    static int d = 0;
    private static WeakReference<ig> e = null;
    private static int f = 10;

    @Deprecated
    public static synchronized void a(int i, boolean z) {
        a = i;
        b = z;
    }

    public static synchronized void a(int i, boolean z, int i2, int i3) {
        a = i;
        b = z;
        if (i2 < 10 || i2 > 100) {
            i2 = 20;
        }
        c = i2;
        if (i2 / 5 > f) {
            f = i2 / 5;
        }
        d = i3;
    }

    /* JADX INFO: compiled from: OfflineLocManager.java */
    static class a extends je {
        private int a;
        private Context b;
        private ij c;

        a(Context context, int i) {
            this.b = context;
            this.a = i;
        }

        a(Context context, ij ijVar) {
            this(context, 1);
            this.c = ijVar;
        }

        @Override // com.amap.api.col.p0003l.je
        public final void runTask() {
            int i = this.a;
            if (i == 1) {
                try {
                    synchronized (ik.class) {
                        String string = Long.toString(System.currentTimeMillis());
                        ig igVarA = in.a(ik.e);
                        in.a(this.b, igVarA, gw.i, ik.a, 2097152, "6");
                        if (igVarA.e == null) {
                            igVarA.e = new ho(new hq(new hr(new hq())));
                        }
                        ih.a(string, this.c.a(), igVarA);
                    }
                    return;
                } catch (Throwable th) {
                    gy.b(th, "ofm", "aple");
                    return;
                }
            }
            if (i == 2) {
                try {
                    ig igVarA2 = in.a(ik.e);
                    in.a(this.b, igVarA2, gw.i, ik.a, 2097152, "6");
                    igVarA2.h = 14400000;
                    if (igVarA2.g == null) {
                        igVarA2.g = new ir(new iq(this.b, new iv(), new ho(new hq(new hr())), new String(gj.a()), fj.f(this.b), fm.k(), fm.h(), fm.f(this.b), fm.a(), Build.MANUFACTURER, Build.DEVICE, fm.n(), fj.c(this.b), Build.MODEL, fj.d(this.b), fj.b(this.b), fm.e(this.b), fm.a(this.b), String.valueOf(Build.VERSION.SDK_INT), ga.a(this.b).a()));
                    }
                    if (TextUtils.isEmpty(igVarA2.i)) {
                        igVarA2.i = "fKey";
                    }
                    igVarA2.f = new iz(this.b, igVarA2.h, igVarA2.i, new ix(this.b, ik.b, ik.f * 1024, ik.c * 1024, "offLocKey", ik.d * 1024));
                    ih.a(igVarA2);
                } catch (Throwable th2) {
                    gy.b(th2, "ofm", "uold");
                }
            }
        }
    }

    public static synchronized void a(ij ijVar, Context context) {
        jd.a().a(new a(context, ijVar));
    }

    public static void a(Context context) {
        jd.a().a(new a(context, 2));
    }
}
