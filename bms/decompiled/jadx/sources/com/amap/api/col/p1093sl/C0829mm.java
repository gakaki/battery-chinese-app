package com.amap.api.col.p1093sl;

import android.os.SystemClock;
import com.amap.api.col.p1093sl.C0828ml;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.mm */
/* JADX INFO: compiled from: FpsCollector.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0829mm {

    /* JADX INFO: renamed from: g */
    private static volatile C0829mm f2528g;

    /* JADX INFO: renamed from: h */
    private static Object f2529h = new Object();

    /* JADX INFO: renamed from: c */
    private long f2532c;

    /* JADX INFO: renamed from: d */
    private C0861nr f2533d;

    /* JADX INFO: renamed from: f */
    private C0861nr f2535f = new C0861nr();

    /* JADX INFO: renamed from: a */
    private C0828ml f2530a = new C0828ml();

    /* JADX INFO: renamed from: b */
    private C0830mn f2531b = new C0830mn();

    /* JADX INFO: renamed from: e */
    private C0825mi f2534e = new C0825mi();

    /* JADX INFO: renamed from: com.amap.api.col.3sl.mm$a */
    /* JADX INFO: compiled from: FpsCollector.java */
    public static class a {

        /* JADX INFO: renamed from: a */
        public C0861nr f2536a;

        /* JADX INFO: renamed from: b */
        public List<C0862ns> f2537b;

        /* JADX INFO: renamed from: c */
        public long f2538c;

        /* JADX INFO: renamed from: d */
        public long f2539d;

        /* JADX INFO: renamed from: e */
        public boolean f2540e;

        /* JADX INFO: renamed from: f */
        public long f2541f;

        /* JADX INFO: renamed from: g */
        public byte f2542g;

        /* JADX INFO: renamed from: h */
        public String f2543h;

        /* JADX INFO: renamed from: i */
        public List<AbstractC0855nl> f2544i;

        /* JADX INFO: renamed from: j */
        public boolean f2545j;
    }

    /* JADX INFO: renamed from: a */
    public static C0829mm m3364a() {
        if (f2528g == null) {
            synchronized (f2529h) {
                if (f2528g == null) {
                    f2528g = new C0829mm();
                }
            }
        }
        return f2528g;
    }

    private C0829mm() {
    }

    /* JADX INFO: renamed from: a */
    public final C0831mo m3365a(a aVar) {
        C0831mo c0831mo = null;
        if (aVar == null) {
            return null;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (this.f2533d == null || aVar.f2536a.m3538a(this.f2533d) >= 10.0d) {
            C0828ml.a aVarM3360a = this.f2530a.m3360a(aVar.f2536a, aVar.f2545j, aVar.f2542g, aVar.f2543h, aVar.f2544i);
            List<C0862ns> listM3373a = this.f2531b.m3373a(aVar.f2536a, aVar.f2537b, aVar.f2540e, aVar.f2539d, jCurrentTimeMillis);
            if (aVarM3360a != null || listM3373a != null) {
                C0853nj.m3529a(this.f2535f, aVar.f2536a, aVar.f2541f, jCurrentTimeMillis);
                c0831mo = new C0831mo(0, this.f2534e.m3351a(this.f2535f, aVarM3360a, aVar.f2538c, listM3373a));
            }
            this.f2533d = aVar.f2536a;
            this.f2532c = jElapsedRealtime;
        }
        return c0831mo;
    }
}
