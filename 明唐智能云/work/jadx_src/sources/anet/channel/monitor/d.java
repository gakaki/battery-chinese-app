package anet.channel.monitor;

import anet.channel.util.ALog;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class d implements Runnable {
    final /* synthetic */ long a;
    final /* synthetic */ long b;
    final /* synthetic */ long c;
    final /* synthetic */ b d;

    d(b bVar, long j, long j2, long j3) {
        this.d = bVar;
        this.a = j;
        this.b = j2;
        this.c = j3;
    }

    @Override // java.lang.Runnable
    public void run() {
        b.a++;
        b.e += this.a;
        if (b.a == 1) {
            b.d = this.b - this.c;
        }
        if (b.a >= 2 && b.a <= 3) {
            if (this.c >= b.c) {
                b.d += this.b - this.c;
            } else if (this.c < b.c && this.b >= b.c) {
                b.d += this.b - this.c;
                b.d -= b.c - this.c;
            }
        }
        b.b = this.c;
        b.c = this.b;
        if (b.a == 3) {
            b.i = (long) this.d.n.a(b.e, b.d);
            b.f++;
            b.b(this.d);
            if (b.f > 30) {
                this.d.n.a();
                b.f = 3L;
            }
            double d = (b.i * 0.68d) + (b.h * 0.27d) + (b.g * 0.05d);
            b.g = b.h;
            b.h = b.i;
            if (b.i < b.g * 0.65d || b.i > b.g * 2.0d) {
                b.i = d;
            }
            if (ALog.isPrintLog(1)) {
                ALog.d("awcn.BandWidthSampler", "NetworkSpeed", null, "mKalmanDataSize", Long.valueOf(b.e), "mKalmanTimeUsed", Long.valueOf(b.d), "speed", Double.valueOf(b.i), "mSpeedKalmanCount", Long.valueOf(b.f));
            }
            if (this.d.m > 5 || b.f == 2) {
                a.a().a(b.i);
                this.d.m = 0;
                this.d.l = b.i < b.j ? 1 : 5;
                ALog.i("awcn.BandWidthSampler", "NetworkSpeed notification!", null, "Send Network quality notification.");
            }
            b.d = 0L;
            b.e = 0L;
            b.a = 0;
        }
    }
}
