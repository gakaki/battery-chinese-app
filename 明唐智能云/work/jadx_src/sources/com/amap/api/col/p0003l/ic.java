package com.amap.api.col.p0003l;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import com.amap.api.col.p0003l.id;
import com.amap.api.col.p0003l.jc;
import com.amap.api.maps.AMapException;
import java.util.Map;

/* JADX INFO: compiled from: NetManger.java */
/* JADX INFO: loaded from: classes.dex */
public final class ic extends hw {
    private static ic f;
    private jd g;
    private Handler h;

    public static ic b() {
        return a(true);
    }

    public static ic c() {
        return a(false);
    }

    private static synchronized ic a(boolean z) {
        try {
            if (f == null) {
                f = new ic(z);
            } else if (z && f.g == null) {
                f.g = jd.a(new jc.a().a("amap-netmanger-threadpool-%d").b());
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return f;
    }

    private ic(boolean z) {
        if (z) {
            try {
                this.g = jd.a(new jc.a().a("amap-netmanger-threadpool-%d").b());
            } catch (Throwable th) {
                gy.b(th, "NetManger", "NetManger1");
                th.printStackTrace();
                return;
            }
        }
        if (Looper.myLooper() == null) {
            this.h = new a(Looper.getMainLooper(), (byte) 0);
        } else {
            this.h = new a();
        }
    }

    @Deprecated
    public static Map<String, String> d(id idVar, boolean z) throws fi {
        d(idVar);
        idVar.setHttpProtocol(z ? id.c.HTTPS : id.c.HTTP);
        Map<String, String> mapA = null;
        long jElapsedRealtime = 0;
        boolean z2 = false;
        if (b(idVar)) {
            boolean zC = c(idVar);
            try {
                jElapsedRealtime = SystemClock.elapsedRealtime();
                mapA = a(idVar, a(idVar, zC), c(idVar, zC));
            } catch (fi e) {
                if (!zC) {
                    throw e;
                }
                z2 = true;
            }
        }
        if (mapA != null) {
            return mapA;
        }
        try {
            return a(idVar, b(idVar, z2), a(idVar, jElapsedRealtime));
        } catch (fi e2) {
            throw e2;
        }
    }

    private static Map<String, String> a(id idVar, id.b bVar, int i) throws fi {
        try {
            d(idVar);
            idVar.setDegradeType(bVar);
            idVar.setReal_max_timeout(i);
            return new ia().a(idVar);
        } catch (fi e) {
            throw e;
        } catch (Throwable th) {
            th.printStackTrace();
            throw new fi(AMapException.ERROR_UNKNOWN);
        }
    }

    @Deprecated
    private static ie e(id idVar, boolean z) throws fi {
        d(idVar);
        idVar.setHttpProtocol(z ? id.c.HTTPS : id.c.HTTP);
        ie ieVarB = null;
        long jElapsedRealtime = 0;
        boolean z2 = false;
        if (b(idVar)) {
            boolean zC = c(idVar);
            try {
                jElapsedRealtime = SystemClock.elapsedRealtime();
                ieVarB = b(idVar, a(idVar, zC), c(idVar, zC));
            } catch (fi e) {
                if ((e.f() == 21 && idVar.getDegradeAbility() == id.a.INTERRUPT_IO) || !zC) {
                    throw e;
                }
                z2 = true;
            }
        }
        if (ieVarB != null && ieVarB.a != null && ieVarB.a.length > 0) {
            return ieVarB;
        }
        try {
            return b(idVar, b(idVar, z2), a(idVar, jElapsedRealtime));
        } catch (fi e2) {
            throw e2;
        }
    }

    public static ie e(id idVar) throws fi {
        return e(idVar, idVar.isHttps());
    }

    private static ie b(id idVar, id.b bVar, int i) throws fi {
        try {
            d(idVar);
            idVar.setDegradeType(bVar);
            idVar.setReal_max_timeout(i);
            return new ia().b(idVar);
        } catch (fi e) {
            throw e;
        } catch (Throwable th) {
            th.printStackTrace();
            throw new fi(AMapException.ERROR_UNKNOWN);
        }
    }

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
