package com.xiaomi.push.service;

import com.xiaomi.push.fh;
import com.xiaomi.push.service.XMPushService.e;

/* JADX INFO: loaded from: classes2.dex */
class bq {
    private static int d = 300000;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private XMPushService f1408a;
    private int b = 0;
    private int c = 0;
    private int a = 500;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private long f1407a = 0;

    public bq(XMPushService xMPushService) {
        this.f1408a = xMPushService;
    }

    private int a() {
        if (this.b > 8) {
            return 300000;
        }
        double dRandom = (Math.random() * 2.0d) + 1.0d;
        int i = this.b;
        if (i > 4) {
            return (int) (dRandom * 60000.0d);
        }
        if (i > 1) {
            return (int) (dRandom * 10000.0d);
        }
        if (this.f1407a == 0) {
            return 0;
        }
        if (System.currentTimeMillis() - this.f1407a >= 310000) {
            this.a = 1000;
            this.c = 0;
            return 0;
        }
        int i2 = this.a;
        int i3 = d;
        if (i2 >= i3) {
            return i2;
        }
        int i4 = this.c + 1;
        this.c = i4;
        if (i4 >= 4) {
            return i3;
        }
        this.a = (int) (((double) i2) * 1.5d);
        return i2;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m854a() {
        this.f1407a = System.currentTimeMillis();
        this.f1408a.a(1);
        this.b = 0;
    }

    public void a(boolean z) {
        if (!this.f1408a.m799a()) {
            com.xiaomi.channel.commonutils.logger.b.c("should not reconnect as no client or network.");
            return;
        }
        if (z) {
            if (!this.f1408a.m800a(1)) {
                this.b++;
            }
            this.f1408a.a(1);
            XMPushService xMPushService = this.f1408a;
            xMPushService.getClass();
            xMPushService.a(xMPushService.new e());
            return;
        }
        if (this.f1408a.m800a(1)) {
            return;
        }
        int iA = a();
        this.b++;
        com.xiaomi.channel.commonutils.logger.b.m235a("schedule reconnect in " + iA + "ms");
        XMPushService xMPushService2 = this.f1408a;
        xMPushService2.getClass();
        xMPushService2.a(xMPushService2.new e(), (long) iA);
        if (this.b == 2 && fh.m530a().m535a()) {
            ap.b();
        }
        if (this.b == 3) {
            ap.a();
        }
    }
}
