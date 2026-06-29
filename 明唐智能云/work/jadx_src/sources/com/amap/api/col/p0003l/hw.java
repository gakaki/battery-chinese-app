package com.amap.api.col.p0003l;

import android.os.SystemClock;
import android.text.TextUtils;
import com.amap.api.col.p0003l.id;
import com.amap.api.maps.AMapException;
import java.net.URL;
import java.net.URLConnection;
import java.util.HashMap;

/* JADX INFO: compiled from: BaseNetManager.java */
/* JADX INFO: loaded from: classes.dex */
public class hw {
    public static int a = 0;
    public static String b = "";
    public static HashMap<String, String> c;
    public static HashMap<String, String> d;
    public static HashMap<String, String> e;
    private static hw f;

    /* JADX INFO: compiled from: BaseNetManager.java */
    public interface a {
        URLConnection a();
    }

    public hw() {
        fk.e();
    }

    public static hw a() {
        if (f == null) {
            f = new hw();
        }
        return f;
    }

    @Deprecated
    private static ie d(id idVar, boolean z) throws fi {
        d(idVar);
        idVar.setHttpProtocol(z ? id.c.HTTPS : id.c.HTTP);
        ie ieVarA = null;
        long jElapsedRealtime = 0;
        boolean z2 = false;
        if (b(idVar)) {
            boolean zC = c(idVar);
            try {
                jElapsedRealtime = SystemClock.elapsedRealtime();
                ieVarA = a(idVar, a(idVar, zC), c(idVar, zC));
            } catch (fi e2) {
                if ((e2.f() == 21 && idVar.getDegradeAbility() == id.a.INTERRUPT_IO) || !zC) {
                    throw e2;
                }
                z2 = true;
            }
        }
        if (ieVarA != null && ieVarA.a != null && ieVarA.a.length > 0) {
            return ieVarA;
        }
        try {
            return a(idVar, b(idVar, z2), a(idVar, jElapsedRealtime));
        } catch (fi e3) {
            throw e3;
        }
    }

    public static ie a(id idVar) throws fi {
        return d(idVar, idVar.isHttps());
    }

    private static ie a(id idVar, id.b bVar, int i) throws fi {
        try {
            d(idVar);
            idVar.setDegradeType(bVar);
            idVar.setReal_max_timeout(i);
            return new ia().c(idVar);
        } catch (fi e2) {
            throw e2;
        } catch (Throwable th) {
            th.printStackTrace();
            throw new fi(AMapException.ERROR_UNKNOWN);
        }
    }

    protected static id.b a(id idVar, boolean z) {
        if (idVar.getDegradeAbility() == id.a.FIX) {
            return id.b.FIX_NONDEGRADE;
        }
        if (idVar.getDegradeAbility() == id.a.SINGLE) {
            return id.b.NEVER_GRADE;
        }
        return z ? id.b.FIRST_NONDEGRADE : id.b.NEVER_GRADE;
    }

    protected static id.b b(id idVar, boolean z) {
        return idVar.getDegradeAbility() == id.a.FIX ? z ? id.b.FIX_DEGRADE_BYERROR : id.b.FIX_DEGRADE_ONLY : z ? id.b.DEGRADE_BYERROR : id.b.DEGRADE_ONLY;
    }

    protected static boolean b(id idVar) throws fi {
        d(idVar);
        try {
            String ipv6url = idVar.getIPV6URL();
            if (TextUtils.isEmpty(ipv6url)) {
                return false;
            }
            String host = new URL(ipv6url).getHost();
            if (!TextUtils.isEmpty(idVar.getIPDNSName())) {
                host = idVar.getIPDNSName();
            }
            return fk.g(host);
        } catch (Throwable unused) {
            return true;
        }
    }

    protected static boolean c(id idVar) throws fi {
        d(idVar);
        try {
            if (!b(idVar)) {
                return true;
            }
            if (idVar.getURL().equals(idVar.getIPV6URL()) || idVar.getDegradeAbility() == id.a.SINGLE) {
                return false;
            }
            if (!fk.h) {
                return false;
            }
        } catch (Throwable unused) {
        }
        return true;
    }

    protected static int c(id idVar, boolean z) {
        try {
            d(idVar);
            int conntectionTimeout = idVar.getConntectionTimeout();
            int i = fk.e;
            if (idVar.getDegradeAbility() != id.a.FIX) {
                if (idVar.getDegradeAbility() != id.a.SINGLE && conntectionTimeout >= i && z) {
                    return i;
                }
            }
            return conntectionTimeout;
        } catch (Throwable unused) {
            return 5000;
        }
    }

    protected static int a(id idVar, long j) {
        try {
            d(idVar);
            long jElapsedRealtime = 0;
            if (j != 0) {
                jElapsedRealtime = SystemClock.elapsedRealtime() - j;
            }
            int conntectionTimeout = idVar.getConntectionTimeout();
            if (idVar.getDegradeAbility() != id.a.FIX && idVar.getDegradeAbility() != id.a.SINGLE) {
                long j2 = conntectionTimeout;
                if (jElapsedRealtime < j2) {
                    long j3 = j2 - jElapsedRealtime;
                    if (j3 >= 1000) {
                        return (int) j3;
                    }
                }
                return Math.min(1000, idVar.getConntectionTimeout());
            }
            return conntectionTimeout;
        } catch (Throwable unused) {
            return 5000;
        }
    }

    protected static void d(id idVar) throws fi {
        if (idVar == null) {
            throw new fi("requeust is null");
        }
        if (idVar.getURL() == null || "".equals(idVar.getURL())) {
            throw new fi("request url is empty");
        }
    }
}
