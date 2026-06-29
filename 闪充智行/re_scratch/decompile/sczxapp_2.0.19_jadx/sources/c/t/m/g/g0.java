package c.t.m.g;

import android.hardware.SensorEvent;
import android.hardware.SensorManager;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import c.t.m.g.u0;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class g0 extends j3 {
    public a d = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public SensorManager f114c = (SensorManager) x3.a().getSystemService("sensor");

    @Override // c.t.m.g.k3
    public String a() {
        return "ArSensorPro";
    }

    @Override // c.t.m.g.j3
    public int b(Looper looper) {
        if (this.f114c == null) {
            return -1;
        }
        a aVar = new a(looper);
        this.d = aVar;
        u0.a(1, 40000, aVar);
        u0.a(4, 40000, this.d);
        this.d.sendEmptyMessageDelayed(2001, 100L);
        n0.a("ArSensorPro", "status:[start] false, false]");
        return 0;
    }

    @Override // c.t.m.g.k3
    public void d() {
        u0.a(this.d);
        a aVar = this.d;
        if (aVar != null) {
            aVar.removeCallbacksAndMessages(null);
        }
        this.d = null;
        n0.a("ArSensorPro", "status:[shutdown]");
    }

    /* JADX INFO: compiled from: TML */
    public static class a extends Handler implements u0.a {
        public static final float[] i = {0.0f, 0.0f, 0.0f};
        public volatile SensorEvent a;
        public volatile SensorEvent b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public volatile long f115c;
        public long d;
        public long e;
        public long f;
        public int g;
        public volatile double h;

        public a(Looper looper) {
            super(looper);
            this.f115c = 0L;
            this.d = 0L;
            this.e = 0L;
            this.f = 0L;
            this.g = 0;
            this.h = 50.0d;
            this.d = 40L;
        }

        public final void a(Message message) {
            if (message.what != 2001) {
                return;
            }
            removeMessages(2001);
            sendEmptyMessageDelayed(2001, 20L);
            long jCurrentTimeMillis = System.currentTimeMillis();
            if ((this.a == null || this.b == null) && Math.abs(jCurrentTimeMillis - this.f) >= 30000) {
                StringBuilder sb = new StringBuilder("acc:");
                sb.append(this.a == null);
                sb.append(",gyr:");
                sb.append(this.b == null);
                u4.d("AR", sb.toString());
                this.f = jCurrentTimeMillis;
            }
            if (jCurrentTimeMillis - this.e < this.d) {
                return;
            }
            this.e = jCurrentTimeMillis;
            int i2 = (this.a == null || this.b != null) ? (this.a != null || this.b == null) ? (this.a == null || this.b == null) ? 4 : 3 : 2 : 1;
            if (i2 == 2 || i2 == 4) {
                return;
            }
            int i3 = m0.d ? 1 : i2;
            float[] fArr = (this.a == null || this.a.accuracy <= 1) ? i : this.a.values;
            float[] fArr2 = i3 == 1 ? null : this.b.values;
            int i4 = this.a.accuracy;
            int i5 = i3 == 1 ? -1 : this.b.accuracy;
            if (Math.abs(jCurrentTimeMillis - this.f) >= 30000) {
                u4.d("AR", "accuracy:acc=" + i4 + ", gyr=" + i5);
                this.f = jCurrentTimeMillis;
            }
            if (d0.c() != null) {
                d0.c().a(jCurrentTimeMillis, fArr, fArr2, i3);
            }
            if (jCurrentTimeMillis - this.f115c > 2500 || this.h < 20.0d) {
                n0.a("SensorHandler", "Ar reset by sensor:" + (jCurrentTimeMillis - this.f115c) + "," + z4.a(this.h, 2));
                if (d0.c() != null) {
                    d0.c().d();
                }
                this.b = null;
                this.a = null;
            }
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                a(message);
            } catch (Throwable th) {
                n0.a("SensorHandler", Thread.currentThread().getName() + " error.", th);
            }
        }

        @Override // c.t.m.g.u0.a
        public void a(SensorEvent sensorEvent) {
            int type = sensorEvent.sensor.getType();
            if (type != 1) {
                if (type != 4) {
                    return;
                }
                this.b = sensorEvent;
                return;
            }
            this.a = sensorEvent;
            int i2 = this.g + 1;
            this.g = i2;
            if (i2 == 25 || this.f115c == 0) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                if (this.f115c != 0) {
                    this.h = jCurrentTimeMillis != this.f115c ? 1000.0d / ((jCurrentTimeMillis - this.f115c) / 25.0d) : 50.0d;
                } else {
                    this.h = 50.0d;
                }
                this.f115c = jCurrentTimeMillis;
                this.g = 0;
            }
        }
    }
}
