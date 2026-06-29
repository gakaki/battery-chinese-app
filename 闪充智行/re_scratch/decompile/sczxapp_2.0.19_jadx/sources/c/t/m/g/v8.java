package c.t.m.g;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.location.Location;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.SparseArray;
import com.alipay.sdk.app.OpenAuthTask;
import java.lang.ref.WeakReference;
import java.util.Locale;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class v8 {
    public static final String i = "v8";
    public b a;
    public SensorManager b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public w8 f198c;
    public r d;
    public x8 e;
    public boolean g;
    public boolean f = false;
    public final k2 h = new a();

    /* JADX INFO: compiled from: TML */
    public class a extends k2 {
        public a() {
        }

        @Override // c.t.m.g.k2
        public void a(j2 j2Var) {
            m2 m2Var;
            if (j2Var.a() == 10001 && (m2Var = (m2) j2Var) != null) {
                n4.b(v8.this.a, 4005, 0, 0, m2Var.a);
            }
        }
    }

    public v8(Context context) {
        this.g = true;
        try {
            x8 x8Var = new x8();
            this.e = x8Var;
            x8Var.a(context);
            this.b = (SensorManager) context.getSystemService("sensor");
            this.d = r.a(context);
            this.f198c = w8.b();
        } catch (Throwable unused) {
            u4.b(i, "TencentDrLocationImpl init fail");
            this.g = false;
        }
    }

    public boolean c() {
        return this.f;
    }

    public boolean d() {
        return this.g;
    }

    public final boolean e() {
        SensorManager sensorManager = this.b;
        if (sensorManager == null) {
            StringBuilder sb = new StringBuilder("sen:");
            sb.append(this.b == null);
            u4.e("DR", sb.toString());
            return false;
        }
        try {
            Sensor defaultSensor = sensorManager.getDefaultSensor(11);
            Sensor defaultSensor2 = this.b.getDefaultSensor(1);
            Sensor defaultSensor3 = this.b.getDefaultSensor(4);
            Sensor defaultSensor4 = this.b.getDefaultSensor(2);
            u4.e("SEN", String.format(Locale.ENGLISH, "has:%.1b,%.1b,%.1b,%.1b,%.1b", Boolean.valueOf(defaultSensor == null), Boolean.valueOf(defaultSensor2 == null), Boolean.valueOf(defaultSensor3 == null), Boolean.valueOf(defaultSensor4 == null), Boolean.valueOf(this.b.getDefaultSensor(9) == null)));
            if (defaultSensor == null || defaultSensor2 == null || defaultSensor3 == null || defaultSensor4 == null) {
                this.g = false;
            }
        } catch (Throwable unused) {
            this.g = false;
        }
        return this.g;
    }

    public final void f() {
        this.d.c();
        this.d.a(this.a);
        this.d.a("set_ar_detect_cycle", "1000");
    }

    public final int g() {
        i2.a().a(this.h);
        return 0;
    }

    public final boolean h() {
        try {
            SensorManager sensorManager = this.b;
            boolean zRegisterListener = sensorManager.registerListener(this.a, sensorManager.getDefaultSensor(11), 10000, this.a);
            SensorManager sensorManager2 = this.b;
            boolean zRegisterListener2 = sensorManager2.registerListener(this.a, sensorManager2.getDefaultSensor(1), 10000, this.a);
            SensorManager sensorManager3 = this.b;
            boolean zRegisterListener3 = sensorManager3.registerListener(this.a, sensorManager3.getDefaultSensor(4), 10000, this.a);
            SensorManager sensorManager4 = this.b;
            boolean zRegisterListener4 = sensorManager4.registerListener(this.a, sensorManager4.getDefaultSensor(2), 10000, this.a);
            SensorManager sensorManager5 = this.b;
            boolean zRegisterListener5 = sensorManager5.registerListener(this.a, sensorManager5.getDefaultSensor(9), 10000, this.a);
            u4.e("Sen", String.format(Locale.ENGLISH, "register:%.1b,%.1b,%.1b,%.1b,%.1b", Boolean.valueOf(zRegisterListener), Boolean.valueOf(zRegisterListener2), Boolean.valueOf(zRegisterListener3), Boolean.valueOf(zRegisterListener4), Boolean.valueOf(zRegisterListener5)));
            return true;
        } catch (Throwable unused) {
            u4.d("SEN_E", "REGISTER ERR");
            return false;
        }
    }

    public void i() {
        if (this.f) {
            u4.e("DR", "shutdown");
            this.b.unregisterListener(this.a);
            i2.a().b(this.h);
            this.d.b(this.a);
            this.d.b();
            a();
            this.f = false;
            this.e.a();
        }
    }

    public int a(int i2) {
        if (this.f) {
            return -2;
        }
        boolean zE = e();
        this.g = zE;
        if (!zE) {
            return -1;
        }
        this.a = new b(l4.c("tc_pdr_thread").getLooper(), this);
        if (!h()) {
            a();
            return -3;
        }
        int iG = g();
        if (iG != 0) {
            a();
            return iG;
        }
        u4.e("DR", "startup," + i2);
        f();
        n4.b(this.a, 4004, i2, 0, null);
        this.f = true;
        return 0;
    }

    public double[] b() {
        if (this.f) {
            return this.f198c.c();
        }
        return null;
    }

    public final void a() {
        n4.b(this.a);
        n4.b(this.a, 4002);
        this.a = null;
    }

    /* JADX INFO: compiled from: TML */
    public static class b extends Handler implements SensorEventListener, s {
        public static final String i = "b";
        public final SparseArray<SensorEvent> a;
        public WeakReference<v8> b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final float[] f199c;
        public final float[] d;
        public final float[] e;
        public double f;
        public double g;
        public double h;

        public b(Looper looper, v8 v8Var) {
            super(looper);
            this.a = new SparseArray<>();
            this.f199c = new float[16];
            this.d = new float[16];
            this.e = new float[]{0.0f, 0.0f, 0.0f};
            this.f = 0.0d;
            this.g = 0.0d;
            this.h = 0.0d;
            this.b = new WeakReference<>(v8Var);
        }

        public final void a(Message message) {
            switch (message.what) {
                case OpenAuthTask.NOT_INSTALLED /* 4001 */:
                    removeMessages(OpenAuthTask.NOT_INSTALLED);
                    sendEmptyMessageDelayed(OpenAuthTask.NOT_INSTALLED, 40L);
                    SensorEvent sensorEvent = this.a.get(1);
                    SensorEvent sensorEvent2 = this.a.get(4);
                    SensorEvent sensorEvent3 = this.a.get(2);
                    SensorEvent sensorEvent4 = this.a.get(11);
                    SensorEvent sensorEvent5 = this.a.get(9);
                    if (sensorEvent4 != null) {
                        SensorManager.getRotationMatrixFromVector(this.f199c, sensorEvent4.values);
                        boolean zA = a(sensorEvent5);
                        if (zA) {
                            SensorManager.remapCoordinateSystem(this.f199c, 1, 3, this.d);
                        }
                        SensorManager.getOrientation(zA ? this.d : this.f199c, this.e);
                    }
                    if (sensorEvent != null && sensorEvent2 != null && sensorEvent3 != null && sensorEvent4 != null) {
                        w8 w8Var = this.b.get().f198c;
                        long j = sensorEvent.timestamp;
                        float[] fArr = sensorEvent.values;
                        float f = fArr[0];
                        float f2 = fArr[1];
                        float f3 = fArr[2];
                        long j2 = sensorEvent2.timestamp;
                        float[] fArr2 = sensorEvent2.values;
                        float f4 = fArr2[0];
                        float f5 = fArr2[1];
                        float f6 = fArr2[2];
                        long j3 = sensorEvent3.timestamp;
                        float[] fArr3 = sensorEvent3.values;
                        float f7 = fArr3[0];
                        float f8 = fArr3[1];
                        float f9 = fArr3[2];
                        long j4 = sensorEvent4.timestamp;
                        float[] fArr4 = this.e;
                        w8Var.a(j, f, f2, f3, j2, f4, f5, f6, j3, f7, f8, f9, j4, fArr4[0], fArr4[1], fArr4[2]);
                        break;
                    }
                    break;
                case 4002:
                    this.b.get().f198c.a();
                    a();
                    removeCallbacksAndMessages(null);
                    l4.b("tc_pdr_thread");
                    break;
                case 4004:
                    int i2 = message.arg1;
                    this.b.get().f198c.d();
                    this.b.get().f198c.a((double[][]) null, i2);
                    n4.b(this, OpenAuthTask.NOT_INSTALLED);
                    break;
                case 4005:
                    Object obj = message.obj;
                    Location location = obj != null ? (Location) obj : null;
                    if (location != null) {
                        this.b.get().f198c.a(System.currentTimeMillis() / 1000.0d, location.getTime() / 1000.0d, location.getLatitude(), location.getLongitude(), location.hasAltitude() ? location.getAltitude() : 9999.0d, location.hasAccuracy() ? location.getAccuracy() : 9999.0d, location.hasSpeed() ? location.getSpeed() : 9999.0d, location.hasBearing() ? location.getBearing() : 9999.0d);
                        u4.c(i, "MSG_ID_GPS_UPDATE, " + location);
                    }
                    break;
                case 4006:
                    Object obj2 = message.obj;
                    q qVar = obj2 != null ? (q) obj2 : null;
                    if (qVar != null) {
                        u4.e("AR", qVar.b() + "," + qVar.a());
                        this.b.get().f198c.a(qVar.b(), qVar.a());
                    }
                    break;
            }
        }

        @Override // c.t.m.g.s
        public void a(q qVar) {
        }

        @Override // c.t.m.g.s
        public void b(q qVar) {
            Message messageObtainMessage = obtainMessage();
            messageObtainMessage.what = 4006;
            messageObtainMessage.obj = qVar;
            n4.a(this, messageObtainMessage);
        }

        @Override // c.t.m.g.s
        public void c(q qVar) {
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                a(message);
            } catch (Exception e) {
                u4.a(i, "handle message err", e);
                e.printStackTrace();
            }
        }

        @Override // android.hardware.SensorEventListener
        public void onAccuracyChanged(Sensor sensor, int i2) {
        }

        @Override // android.hardware.SensorEventListener
        public void onSensorChanged(SensorEvent sensorEvent) {
            synchronized (this.a) {
                sensorEvent.timestamp = System.currentTimeMillis();
                this.a.put(sensorEvent.sensor.getType(), sensorEvent);
            }
        }

        public final boolean a(SensorEvent sensorEvent) {
            if (sensorEvent == null) {
                return false;
            }
            float[] fArr = sensorEvent.values;
            float f = fArr[0];
            double d = f * f;
            float f2 = fArr[1];
            double d2 = f2 * f2;
            float f3 = fArr[2];
            double d3 = f3 * f3;
            double d4 = this.f;
            if (d4 != 0.0d) {
                d = (d * 0.1d) + (d4 * 0.9d);
            }
            this.f = d;
            double d5 = this.g;
            if (d5 != 0.0d) {
                d2 = (d2 * 0.1d) + (d5 * 0.9d);
            }
            this.g = d2;
            double d6 = this.h;
            if (d6 != 0.0d) {
                d3 = (d3 * 0.1d) + (d6 * 0.9d);
            }
            this.h = d3;
            return d + d3 < 25.0d || d2 + d3 < 25.0d;
        }

        public final void a() {
            synchronized (this.a) {
                this.a.clear();
            }
        }
    }
}
