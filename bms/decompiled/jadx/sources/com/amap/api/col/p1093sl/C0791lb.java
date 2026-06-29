package com.amap.api.col.p1093sl;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import com.amap.api.col.p1093sl.AbstractC0792lc;
import com.amap.api.col.p1093sl.ThreadFactoryC0819mc;
import com.amap.api.maps.AMapException;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lb */
/* JADX INFO: compiled from: NetManger.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0791lb extends C0784kv {

    /* JADX INFO: renamed from: f */
    private static C0791lb f2150f;

    /* JADX INFO: renamed from: g */
    private C0820md f2151g;

    /* JADX INFO: renamed from: h */
    private Handler f2152h;

    /* JADX INFO: renamed from: b */
    public static C0791lb m3164b() {
        return m3162a(true);
    }

    /* JADX INFO: renamed from: c */
    public static C0791lb m3166c() {
        return m3162a(false);
    }

    /* JADX INFO: renamed from: a */
    private static synchronized C0791lb m3162a(boolean z) {
        try {
            C0791lb c0791lb = f2150f;
            if (c0791lb == null) {
                f2150f = new C0791lb(z);
            } else if (z && c0791lb.f2151g == null) {
                c0791lb.f2151g = C0820md.m3333a(new ThreadFactoryC0819mc.a().m3328a("amap-netmanger-threadpool-%d").m3331b());
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return f2150f;
    }

    private C0791lb(boolean z) {
        if (z) {
            try {
                this.f2151g = C0820md.m3333a(new ThreadFactoryC0819mc.a().m3328a("amap-netmanger-threadpool-%d").m3331b());
            } catch (Throwable th) {
                C0759jx.m2895c(th, "NetManger", "NetManger1");
                th.printStackTrace();
                return;
            }
        }
        if (Looper.myLooper() == null) {
            this.f2152h = new a(Looper.getMainLooper(), (byte) 0);
        } else {
            this.f2152h = new a();
        }
    }

    @Deprecated
    /* JADX INFO: renamed from: d */
    public static Map<String, String> m3167d(AbstractC0792lc abstractC0792lc, boolean z) throws C0715ig {
        m3064d(abstractC0792lc);
        abstractC0792lc.setHttpProtocol(z ? AbstractC0792lc.c.HTTPS : AbstractC0792lc.c.HTTP);
        Map<String, String> mapM3163a = null;
        long jElapsedRealtime = 0;
        boolean z2 = false;
        if (m3060b(abstractC0792lc)) {
            boolean zC = m3062c(abstractC0792lc);
            try {
                jElapsedRealtime = SystemClock.elapsedRealtime();
                mapM3163a = m3163a(abstractC0792lc, m3056a(abstractC0792lc, zC), m3061c(abstractC0792lc, zC));
            } catch (C0715ig e) {
                if (!zC) {
                    throw e;
                }
                z2 = true;
            }
        }
        return mapM3163a == null ? m3163a(abstractC0792lc, m3059b(abstractC0792lc, z2), m3054a(abstractC0792lc, jElapsedRealtime)) : mapM3163a;
    }

    /* JADX INFO: renamed from: a */
    private static Map<String, String> m3163a(AbstractC0792lc abstractC0792lc, AbstractC0792lc.b bVar, int i) throws C0715ig {
        try {
            m3064d(abstractC0792lc);
            abstractC0792lc.setDegradeType(bVar);
            abstractC0792lc.setReal_max_timeout(i);
            return new C0788kz().m3113a(abstractC0792lc);
        } catch (C0715ig e) {
            throw e;
        } catch (Throwable th) {
            th.printStackTrace();
            throw new C0715ig(AMapException.ERROR_UNKNOWN);
        }
    }

    @Deprecated
    /* JADX INFO: renamed from: e */
    private static C0793ld m3169e(AbstractC0792lc abstractC0792lc, boolean z) throws C0715ig {
        m3064d(abstractC0792lc);
        abstractC0792lc.setHttpProtocol(z ? AbstractC0792lc.c.HTTPS : AbstractC0792lc.c.HTTP);
        C0793ld c0793ldM3165b = null;
        long jElapsedRealtime = 0;
        boolean z2 = false;
        if (m3060b(abstractC0792lc)) {
            boolean zC = m3062c(abstractC0792lc);
            try {
                jElapsedRealtime = SystemClock.elapsedRealtime();
                c0793ldM3165b = m3165b(abstractC0792lc, m3056a(abstractC0792lc, zC), m3061c(abstractC0792lc, zC));
            } catch (C0715ig e) {
                if ((e.m2400f() == 21 && abstractC0792lc.getDegradeAbility() == AbstractC0792lc.a.INTERRUPT_IO) || !zC) {
                    throw e;
                }
                z2 = true;
            }
        }
        return (c0793ldM3165b == null || c0793ldM3165b.f2185a == null || c0793ldM3165b.f2185a.length <= 0) ? m3165b(abstractC0792lc, m3059b(abstractC0792lc, z2), m3054a(abstractC0792lc, jElapsedRealtime)) : c0793ldM3165b;
    }

    /* JADX INFO: renamed from: e */
    public static C0793ld m3168e(AbstractC0792lc abstractC0792lc) throws C0715ig {
        return m3169e(abstractC0792lc, abstractC0792lc.isHttps());
    }

    /* JADX INFO: renamed from: b */
    private static C0793ld m3165b(AbstractC0792lc abstractC0792lc, AbstractC0792lc.b bVar, int i) throws C0715ig {
        try {
            m3064d(abstractC0792lc);
            abstractC0792lc.setDegradeType(bVar);
            abstractC0792lc.setReal_max_timeout(i);
            return new C0788kz().m3117b(abstractC0792lc);
        } catch (C0715ig e) {
            throw e;
        } catch (Throwable th) {
            th.printStackTrace();
            throw new C0715ig(AMapException.ERROR_UNKNOWN);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.lb$a */
    /* JADX INFO: compiled from: NetManger.java */
    static class a extends Handler {
        /* synthetic */ a(Looper looper, byte b) {
            this(looper);
        }

        private a(Looper looper) {
            super(looper);
        }

        public a() {
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            try {
                int i = message.what;
                if (i == 0) {
                    Object obj = message.obj;
                } else {
                    if (i != 1) {
                        return;
                    }
                    Object obj2 = message.obj;
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }
}
