package com.amap.api.col.s;

import android.os.SystemClock;
import android.text.TextUtils;
import com.amap.api.col.s.dz;
import com.amap.api.maps.AMapException;
import java.net.URL;
import java.net.URLConnection;
import java.util.HashMap;

/* JADX INFO: compiled from: BaseNetManager.java */
/* JADX INFO: loaded from: classes.dex */
public class dt {
    public static int a = 0;
    public static String b = "";
    public static HashMap<String, String> c;
    public static HashMap<String, String> d;
    public static HashMap<String, String> e;
    private static dt f;

    /* JADX INFO: compiled from: BaseNetManager.java */
    public interface a {
        URLConnection a();
    }

    public dt() {
        bx.d();
    }

    public static dt a() {
        if (f == null) {
            f = new dt();
        }
        return f;
    }

    @Deprecated
    private static ea d(dz dzVar, boolean z) throws bv {
        d(dzVar);
        dzVar.a(z ? dz.c.HTTPS : dz.c.HTTP);
        ea eaVarA = null;
        long jElapsedRealtime = 0;
        boolean z2 = false;
        if (b(dzVar)) {
            boolean zC = c(dzVar);
            try {
                jElapsedRealtime = SystemClock.elapsedRealtime();
                eaVarA = a(dzVar, a(dzVar, zC), c(dzVar, zC));
            } catch (bv e2) {
                if ((e2.f() == 21 && dzVar.o() == dz.a.INTERRUPT_IO) || !zC) {
                    throw e2;
                }
                z2 = true;
            }
        }
        if (eaVarA != null && eaVarA.a != null && eaVarA.a.length > 0) {
            return eaVarA;
        }
        try {
            return a(dzVar, b(dzVar, z2), a(dzVar, jElapsedRealtime));
        } catch (bv e3) {
            throw e3;
        }
    }

    public static ea a(dz dzVar) throws bv {
        return d(dzVar, dzVar.r());
    }

    private static ea a(dz dzVar, dz.b bVar, int i) throws bv {
        try {
            d(dzVar);
            dzVar.a(bVar);
            dzVar.c(i);
            return new dw().b(dzVar);
        } catch (bv e2) {
            throw e2;
        } catch (Throwable th) {
            th.printStackTrace();
            throw new bv(AMapException.ERROR_UNKNOWN);
        }
    }

    protected static dz.b a(dz dzVar, boolean z) {
        if (dzVar.o() == dz.a.FIX) {
            return dz.b.FIX_NONDEGRADE;
        }
        if (dzVar.o() == dz.a.SINGLE) {
            return dz.b.NEVER_GRADE;
        }
        return z ? dz.b.FIRST_NONDEGRADE : dz.b.NEVER_GRADE;
    }

    protected static dz.b b(dz dzVar, boolean z) {
        return dzVar.o() == dz.a.FIX ? z ? dz.b.FIX_DEGRADE_BYERROR : dz.b.FIX_DEGRADE_ONLY : z ? dz.b.DEGRADE_BYERROR : dz.b.DEGRADE_ONLY;
    }

    protected static boolean b(dz dzVar) throws bv {
        d(dzVar);
        try {
            String strA = dzVar.a();
            if (TextUtils.isEmpty(strA)) {
                return false;
            }
            String host = new URL(strA).getHost();
            if (!TextUtils.isEmpty(dzVar.i())) {
                host = dzVar.i();
            }
            return bx.g(host);
        } catch (Throwable unused) {
            return true;
        }
    }

    protected static boolean c(dz dzVar) throws bv {
        d(dzVar);
        try {
            if (!b(dzVar)) {
                return true;
            }
            if (dzVar.b().equals(dzVar.a()) || dzVar.o() == dz.a.SINGLE) {
                return false;
            }
            if (!bx.h) {
                return false;
            }
        } catch (Throwable unused) {
        }
        return true;
    }

    protected static int c(dz dzVar, boolean z) {
        try {
            d(dzVar);
            int iM = dzVar.m();
            int i = bx.e;
            if (dzVar.o() != dz.a.FIX) {
                if (dzVar.o() != dz.a.SINGLE && iM >= i && z) {
                    return i;
                }
            }
            return iM;
        } catch (Throwable unused) {
            return 5000;
        }
    }

    protected static int a(dz dzVar, long j) {
        try {
            d(dzVar);
            long jElapsedRealtime = 0;
            if (j != 0) {
                jElapsedRealtime = SystemClock.elapsedRealtime() - j;
            }
            int iM = dzVar.m();
            if (dzVar.o() != dz.a.FIX && dzVar.o() != dz.a.SINGLE) {
                long j2 = iM;
                if (jElapsedRealtime < j2) {
                    long j3 = j2 - jElapsedRealtime;
                    if (j3 >= 1000) {
                        return (int) j3;
                    }
                }
                return Math.min(1000, dzVar.m());
            }
            return iM;
        } catch (Throwable unused) {
            return 5000;
        }
    }

    protected static void d(dz dzVar) throws bv {
        if (dzVar == null) {
            throw new bv("requeust is null");
        }
        if (dzVar.b() == null || "".equals(dzVar.b())) {
            throw new bv("request url is empty");
        }
    }
}
