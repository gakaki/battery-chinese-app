package com.xiaomi.push;

import android.os.SystemClock;
import com.xiaomi.push.ff;
import com.xiaomi.push.service.XMPushService;
import com.xiaomi.push.service.bg;
import java.util.Hashtable;

/* JADX INFO: loaded from: classes2.dex */
public class fj {
    private static final int a = ez.PING_RTT.a();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static long f829a = 0;

    static class a {
        static Hashtable<Integer, Long> a = new Hashtable<>();
    }

    public static void a() {
        if (f829a == 0 || SystemClock.elapsedRealtime() - f829a > com.heytap.mcssdk.constant.a.n) {
            f829a = SystemClock.elapsedRealtime();
            a(0, a);
        }
    }

    public static void a(int i) {
        fa faVarM532a = fh.m530a().m532a();
        faVarM532a.a(ez.CHANNEL_STATS_COUNTER.a());
        faVarM532a.c(i);
        fh.m530a().a(faVarM532a);
    }

    public static synchronized void a(int i, int i2) {
        if (i2 < 16777215) {
            a.a.put(Integer.valueOf((i << 24) | i2), Long.valueOf(System.currentTimeMillis()));
        } else {
            com.xiaomi.channel.commonutils.logger.b.d("stats key should less than 16777215");
        }
    }

    public static void a(int i, int i2, int i3, String str, int i4) {
        fa faVarM532a = fh.m530a().m532a();
        faVarM532a.a((byte) i);
        faVarM532a.a(i2);
        faVarM532a.b(i3);
        faVarM532a.b(str);
        faVarM532a.c(i4);
        fh.m530a().a(faVarM532a);
    }

    public static synchronized void a(int i, int i2, String str, int i3) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        int i4 = (i << 24) | i2;
        if (a.a.containsKey(Integer.valueOf(i4))) {
            fa faVarM532a = fh.m530a().m532a();
            faVarM532a.a(i2);
            faVarM532a.b((int) (jCurrentTimeMillis - a.a.get(Integer.valueOf(i4)).longValue()));
            faVarM532a.b(str);
            if (i3 > -1) {
                faVarM532a.c(i3);
            }
            fh.m530a().a(faVarM532a);
            a.a.remove(Integer.valueOf(i2));
        } else {
            com.xiaomi.channel.commonutils.logger.b.d("stats key not found");
        }
    }

    public static void a(XMPushService xMPushService, bg.b bVar) {
        new fc(xMPushService, bVar).a();
    }

    public static void a(String str, int i, Exception exc) {
        fa faVarM532a = fh.m530a().m532a();
        if (fh.a() != null && fh.a().f821a != null) {
            faVarM532a.c(bj.c(fh.a().f821a) ? 1 : 0);
        }
        if (i > 0) {
            faVarM532a.a(ez.GSLB_REQUEST_SUCCESS.a());
            faVarM532a.b(str);
            faVarM532a.b(i);
            fh.m530a().a(faVarM532a);
            return;
        }
        try {
            ff.a aVarA = ff.a(exc);
            faVarM532a.a(aVarA.a.a());
            faVarM532a.c(aVarA.f818a);
            faVarM532a.b(str);
            fh.m530a().a(faVarM532a);
        } catch (NullPointerException unused) {
        }
    }

    public static void a(String str, Exception exc) {
        try {
            ff.a aVarB = ff.b(exc);
            fa faVarM532a = fh.m530a().m532a();
            faVarM532a.a(aVarB.a.a());
            faVarM532a.c(aVarB.f818a);
            faVarM532a.b(str);
            if (fh.a() != null && fh.a().f821a != null) {
                faVarM532a.c(bj.c(fh.a().f821a) ? 1 : 0);
            }
            fh.m530a().a(faVarM532a);
        } catch (NullPointerException unused) {
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static byte[] m536a() {
        fb fbVarM533a = fh.m530a().m533a();
        if (fbVarM533a != null) {
            return it.a(fbVarM533a);
        }
        return null;
    }

    public static void b() {
        a(0, a, null, -1);
    }

    public static void b(String str, Exception exc) {
        try {
            ff.a aVarD = ff.d(exc);
            fa faVarM532a = fh.m530a().m532a();
            faVarM532a.a(aVarD.a.a());
            faVarM532a.c(aVarD.f818a);
            faVarM532a.b(str);
            if (fh.a() != null && fh.a().f821a != null) {
                faVarM532a.c(bj.c(fh.a().f821a) ? 1 : 0);
            }
            fh.m530a().a(faVarM532a);
        } catch (NullPointerException unused) {
        }
    }
}
