package com.xiaomi.push;

import android.content.Context;
import android.net.TrafficStats;
import android.os.Process;
import android.os.SystemClock;
import android.text.TextUtils;
import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
public class fg implements fz {
    private int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    fw f820a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    XMPushService f821a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Exception f822a;
    private long e;
    private long f;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private long f819a = 0;
    private long b = 0;
    private long c = 0;
    private long d = 0;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private String f823a = "";

    fg(XMPushService xMPushService) {
        this.e = 0L;
        this.f = 0L;
        this.f821a = xMPushService;
        b();
        int iMyUid = Process.myUid();
        try {
            this.f = TrafficStats.getUidRxBytes(iMyUid);
            this.e = TrafficStats.getUidTxBytes(iMyUid);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("Failed to obtain traffic data during initialization: " + e);
            this.f = -1L;
            this.e = -1L;
        }
    }

    private void b() {
        this.b = 0L;
        this.d = 0L;
        this.f819a = 0L;
        this.c = 0L;
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (bj.b(this.f821a)) {
            this.f819a = jElapsedRealtime;
        }
        if (this.f821a.m804c()) {
            this.c = jElapsedRealtime;
        }
    }

    private synchronized void c() {
        com.xiaomi.channel.commonutils.logger.b.c("stat connpt = " + this.f823a + " netDuration = " + this.b + " ChannelDuration = " + this.d + " channelConnectedTime = " + this.c);
        fa faVar = new fa();
        faVar.f798a = (byte) 0;
        faVar.a(ez.CHANNEL_ONLINE_RATE.a());
        faVar.a(this.f823a);
        faVar.d((int) (System.currentTimeMillis() / 1000));
        faVar.b((int) (this.b / 1000));
        faVar.c((int) (this.d / 1000));
        fh.m530a().a(faVar);
        b();
    }

    Exception a() {
        return this.f822a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized void m529a() {
        if (this.f821a == null) {
            return;
        }
        String strM342a = bj.m342a((Context) this.f821a);
        boolean zC = bj.c(this.f821a);
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (this.f819a > 0) {
            this.b += jElapsedRealtime - this.f819a;
            this.f819a = 0L;
        }
        if (this.c != 0) {
            this.d += jElapsedRealtime - this.c;
            this.c = 0L;
        }
        if (zC) {
            if ((!TextUtils.equals(this.f823a, strM342a) && this.b > 30000) || this.b > 5400000) {
                c();
            }
            this.f823a = strM342a;
            if (this.f819a == 0) {
                this.f819a = jElapsedRealtime;
            }
            if (this.f821a.m804c()) {
                this.c = jElapsedRealtime;
            }
        }
    }

    @Override // com.xiaomi.push.fz
    public void a(fw fwVar) {
        this.a = 0;
        this.f822a = null;
        this.f820a = fwVar;
        this.f823a = bj.m342a((Context) this.f821a);
        fj.a(0, ez.CONN_SUCCESS.a());
    }

    @Override // com.xiaomi.push.fz
    public void a(fw fwVar, int i, Exception exc) {
        long uidTxBytes;
        if (this.a == 0 && this.f822a == null) {
            this.a = i;
            this.f822a = exc;
            fj.b(fwVar.mo559a(), exc);
        }
        if (i == 22 && this.c != 0) {
            long jM557a = fwVar.m557a() - this.c;
            if (jM557a < 0) {
                jM557a = 0;
            }
            this.d += jM557a + ((long) (gc.b() / 2));
            this.c = 0L;
        }
        m529a();
        int iMyUid = Process.myUid();
        long uidRxBytes = -1;
        try {
            uidRxBytes = TrafficStats.getUidRxBytes(iMyUid);
            uidTxBytes = TrafficStats.getUidTxBytes(iMyUid);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("Failed to obtain traffic data: " + e);
            uidTxBytes = -1L;
        }
        com.xiaomi.channel.commonutils.logger.b.c("Stats rx=" + (uidRxBytes - this.f) + ", tx=" + (uidTxBytes - this.e));
        this.f = uidRxBytes;
        this.e = uidTxBytes;
    }

    @Override // com.xiaomi.push.fz
    public void a(fw fwVar, Exception exc) {
        fj.a(0, ez.CHANNEL_CON_FAIL.a(), 1, fwVar.mo559a(), bj.c(this.f821a) ? 1 : 0);
        m529a();
    }

    @Override // com.xiaomi.push.fz
    public void b(fw fwVar) {
        m529a();
        this.c = SystemClock.elapsedRealtime();
        fj.a(0, ez.CONN_SUCCESS.a(), fwVar.mo559a(), fwVar.a());
    }
}
