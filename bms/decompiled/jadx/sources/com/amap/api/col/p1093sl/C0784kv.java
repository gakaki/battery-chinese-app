package com.amap.api.col.p1093sl;

import android.os.SystemClock;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.AbstractC0792lc;
import com.amap.api.maps.AMapException;
import java.net.URL;
import java.net.URLConnection;
import java.util.HashMap;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kv */
/* JADX INFO: compiled from: BaseNetManager.java */
/* JADX INFO: loaded from: classes.dex */
public class C0784kv {

    /* JADX INFO: renamed from: a */
    public static int f2030a = 0;

    /* JADX INFO: renamed from: b */
    public static String f2031b = "";

    /* JADX INFO: renamed from: c */
    public static HashMap<String, String> f2032c;

    /* JADX INFO: renamed from: d */
    public static HashMap<String, String> f2033d;

    /* JADX INFO: renamed from: e */
    public static HashMap<String, String> f2034e;

    /* JADX INFO: renamed from: f */
    private static C0784kv f2035f;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.kv$a */
    /* JADX INFO: compiled from: BaseNetManager.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        URLConnection m3065a();
    }

    public C0784kv() {
        C0717ii.m2458e();
    }

    /* JADX INFO: renamed from: a */
    public static C0784kv m3055a() {
        if (f2035f == null) {
            f2035f = new C0784kv();
        }
        return f2035f;
    }

    @Deprecated
    /* JADX INFO: renamed from: d */
    private static C0793ld m3063d(AbstractC0792lc abstractC0792lc, boolean z) throws C0715ig {
        m3064d(abstractC0792lc);
        abstractC0792lc.setHttpProtocol(z ? AbstractC0792lc.c.HTTPS : AbstractC0792lc.c.HTTP);
        C0793ld c0793ldM3058a = null;
        long jElapsedRealtime = 0;
        boolean z2 = false;
        if (m3060b(abstractC0792lc)) {
            boolean zM3062c = m3062c(abstractC0792lc);
            try {
                jElapsedRealtime = SystemClock.elapsedRealtime();
                c0793ldM3058a = m3058a(abstractC0792lc, m3056a(abstractC0792lc, zM3062c), m3061c(abstractC0792lc, zM3062c));
            } catch (C0715ig e) {
                if ((e.m2400f() == 21 && abstractC0792lc.getDegradeAbility() == AbstractC0792lc.a.INTERRUPT_IO) || !zM3062c) {
                    throw e;
                }
                z2 = true;
            }
        }
        return (c0793ldM3058a == null || c0793ldM3058a.f2185a == null || c0793ldM3058a.f2185a.length <= 0) ? m3058a(abstractC0792lc, m3059b(abstractC0792lc, z2), m3054a(abstractC0792lc, jElapsedRealtime)) : c0793ldM3058a;
    }

    /* JADX INFO: renamed from: a */
    public static C0793ld m3057a(AbstractC0792lc abstractC0792lc) throws C0715ig {
        return m3063d(abstractC0792lc, abstractC0792lc.isHttps());
    }

    /* JADX INFO: renamed from: a */
    private static C0793ld m3058a(AbstractC0792lc abstractC0792lc, AbstractC0792lc.b bVar, int i) throws C0715ig {
        try {
            m3064d(abstractC0792lc);
            abstractC0792lc.setDegradeType(bVar);
            abstractC0792lc.setReal_max_timeout(i);
            return new C0788kz().m3119c(abstractC0792lc);
        } catch (C0715ig e) {
            throw e;
        } catch (Throwable th) {
            th.printStackTrace();
            throw new C0715ig(AMapException.ERROR_UNKNOWN);
        }
    }

    /* JADX INFO: renamed from: a */
    protected static AbstractC0792lc.b m3056a(AbstractC0792lc abstractC0792lc, boolean z) {
        if (abstractC0792lc.getDegradeAbility() == AbstractC0792lc.a.FIX) {
            return AbstractC0792lc.b.FIX_NONDEGRADE;
        }
        if (abstractC0792lc.getDegradeAbility() == AbstractC0792lc.a.SINGLE) {
            return AbstractC0792lc.b.NEVER_GRADE;
        }
        return z ? AbstractC0792lc.b.FIRST_NONDEGRADE : AbstractC0792lc.b.NEVER_GRADE;
    }

    /* JADX INFO: renamed from: b */
    protected static AbstractC0792lc.b m3059b(AbstractC0792lc abstractC0792lc, boolean z) {
        return abstractC0792lc.getDegradeAbility() == AbstractC0792lc.a.FIX ? z ? AbstractC0792lc.b.FIX_DEGRADE_BYERROR : AbstractC0792lc.b.FIX_DEGRADE_ONLY : z ? AbstractC0792lc.b.DEGRADE_BYERROR : AbstractC0792lc.b.DEGRADE_ONLY;
    }

    /* JADX INFO: renamed from: b */
    protected static boolean m3060b(AbstractC0792lc abstractC0792lc) throws C0715ig {
        m3064d(abstractC0792lc);
        try {
            String ipv6url = abstractC0792lc.getIPV6URL();
            if (TextUtils.isEmpty(ipv6url)) {
                return false;
            }
            String host = new URL(ipv6url).getHost();
            if (!TextUtils.isEmpty(abstractC0792lc.getIPDNSName())) {
                host = abstractC0792lc.getIPDNSName();
            }
            return C0717ii.m2464g(host);
        } catch (Throwable unused) {
            return true;
        }
    }

    /* JADX INFO: renamed from: c */
    protected static boolean m3062c(AbstractC0792lc abstractC0792lc) throws C0715ig {
        m3064d(abstractC0792lc);
        try {
            if (!m3060b(abstractC0792lc)) {
                return true;
            }
            if (abstractC0792lc.getURL().equals(abstractC0792lc.getIPV6URL()) || abstractC0792lc.getDegradeAbility() == AbstractC0792lc.a.SINGLE) {
                return false;
            }
            if (!C0717ii.f1483h) {
                return false;
            }
        } catch (Throwable unused) {
        }
        return true;
    }

    /* JADX INFO: renamed from: c */
    protected static int m3061c(AbstractC0792lc abstractC0792lc, boolean z) {
        try {
            m3064d(abstractC0792lc);
            int conntectionTimeout = abstractC0792lc.getConntectionTimeout();
            int i = C0717ii.f1480e;
            if (abstractC0792lc.getDegradeAbility() != AbstractC0792lc.a.FIX) {
                if (abstractC0792lc.getDegradeAbility() != AbstractC0792lc.a.SINGLE && conntectionTimeout >= i && z) {
                    return i;
                }
            }
            return conntectionTimeout;
        } catch (Throwable unused) {
            return 5000;
        }
    }

    /* JADX INFO: renamed from: a */
    protected static int m3054a(AbstractC0792lc abstractC0792lc, long j) {
        try {
            m3064d(abstractC0792lc);
            long jElapsedRealtime = 0;
            if (j != 0) {
                jElapsedRealtime = SystemClock.elapsedRealtime() - j;
            }
            int conntectionTimeout = abstractC0792lc.getConntectionTimeout();
            if (abstractC0792lc.getDegradeAbility() != AbstractC0792lc.a.FIX && abstractC0792lc.getDegradeAbility() != AbstractC0792lc.a.SINGLE) {
                long j2 = conntectionTimeout;
                if (jElapsedRealtime < j2) {
                    long j3 = j2 - jElapsedRealtime;
                    if (j3 >= 1000) {
                        return (int) j3;
                    }
                }
                return Math.min(1000, abstractC0792lc.getConntectionTimeout());
            }
            return conntectionTimeout;
        } catch (Throwable unused) {
            return 5000;
        }
    }

    /* JADX INFO: renamed from: d */
    protected static void m3064d(AbstractC0792lc abstractC0792lc) throws C0715ig {
        if (abstractC0792lc == null) {
            throw new C0715ig("requeust is null");
        }
        if (abstractC0792lc.getURL() == null || "".equals(abstractC0792lc.getURL())) {
            throw new C0715ig("request url is empty");
        }
    }
}
