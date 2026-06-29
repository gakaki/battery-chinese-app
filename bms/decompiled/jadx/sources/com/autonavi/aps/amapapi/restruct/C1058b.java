package com.autonavi.aps.amapapi.restruct;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Handler;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.taobao.weex.common.Constants;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.b */
/* JADX INFO: compiled from: AmapSensorManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1058b implements SensorEventListener {

    /* JADX INFO: renamed from: a */
    SensorManager f4097a;

    /* JADX INFO: renamed from: b */
    Sensor f4098b;

    /* JADX INFO: renamed from: c */
    Sensor f4099c;

    /* JADX INFO: renamed from: d */
    Sensor f4100d;

    /* JADX INFO: renamed from: s */
    private Context f4115s;

    /* JADX INFO: renamed from: e */
    public boolean f4101e = false;

    /* JADX INFO: renamed from: f */
    public double f4102f = 0.0d;

    /* JADX INFO: renamed from: g */
    public float f4103g = 0.0f;

    /* JADX INFO: renamed from: t */
    private float f4116t = 1013.25f;

    /* JADX INFO: renamed from: u */
    private float f4117u = 0.0f;

    /* JADX INFO: renamed from: h */
    Handler f4104h = new Handler();

    /* JADX INFO: renamed from: i */
    double f4105i = 0.0d;

    /* JADX INFO: renamed from: j */
    double f4106j = 0.0d;

    /* JADX INFO: renamed from: k */
    double f4107k = 0.0d;

    /* JADX INFO: renamed from: l */
    double f4108l = 0.0d;

    /* JADX INFO: renamed from: m */
    double[] f4109m = new double[3];

    /* JADX INFO: renamed from: n */
    volatile double f4110n = 0.0d;

    /* JADX INFO: renamed from: o */
    long f4111o = 0;

    /* JADX INFO: renamed from: p */
    long f4112p = 0;

    /* JADX INFO: renamed from: q */
    final int f4113q = 100;

    /* JADX INFO: renamed from: r */
    final int f4114r = 30;

    /* JADX INFO: renamed from: c */
    public final double m4341c() {
        return this.f4102f;
    }

    /* JADX INFO: renamed from: d */
    public final float m4342d() {
        return this.f4117u;
    }

    /* JADX INFO: renamed from: e */
    public final double m4343e() {
        return this.f4108l;
    }

    @Override // android.hardware.SensorEventListener
    public final void onAccuracyChanged(Sensor sensor, int i) {
    }

    public C1058b(Context context) {
        this.f4115s = null;
        this.f4097a = null;
        this.f4098b = null;
        this.f4099c = null;
        this.f4100d = null;
        try {
            this.f4115s = context;
            if (this.f4097a == null) {
                this.f4097a = (SensorManager) context.getSystemService("sensor");
            }
            try {
                this.f4098b = this.f4097a.getDefaultSensor(6);
            } catch (Throwable unused) {
            }
            try {
                this.f4099c = this.f4097a.getDefaultSensor(11);
            } catch (Throwable unused2) {
            }
            try {
                this.f4100d = this.f4097a.getDefaultSensor(1);
            } catch (Throwable unused3) {
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMapSensorManager", "<init>");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4339a() {
        SensorManager sensorManager = this.f4097a;
        if (sensorManager == null || this.f4101e) {
            return;
        }
        this.f4101e = true;
        try {
            Sensor sensor = this.f4098b;
            if (sensor != null) {
                sensorManager.registerListener(this, sensor, 3, this.f4104h);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMapSensorManager", "registerListener mPressure");
        }
        try {
            Sensor sensor2 = this.f4099c;
            if (sensor2 != null) {
                this.f4097a.registerListener(this, sensor2, 3, this.f4104h);
            }
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "AMapSensorManager", "registerListener mRotationVector");
        }
        try {
            Sensor sensor3 = this.f4100d;
            if (sensor3 != null) {
                this.f4097a.registerListener(this, sensor3, 3, this.f4104h);
            }
        } catch (Throwable th3) {
            C1079b.m4607a(th3, "AMapSensorManager", "registerListener mAcceleroMeterVector");
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m4340b() {
        SensorManager sensorManager = this.f4097a;
        if (sensorManager == null || !this.f4101e) {
            return;
        }
        this.f4101e = false;
        try {
            Sensor sensor = this.f4098b;
            if (sensor != null) {
                sensorManager.unregisterListener(this, sensor);
            }
        } catch (Throwable unused) {
        }
        try {
            Sensor sensor2 = this.f4099c;
            if (sensor2 != null) {
                this.f4097a.unregisterListener(this, sensor2);
            }
        } catch (Throwable unused2) {
        }
        try {
            Sensor sensor3 = this.f4100d;
            if (sensor3 != null) {
                this.f4097a.unregisterListener(this, sensor3);
            }
        } catch (Throwable unused3) {
        }
    }

    /* JADX INFO: renamed from: f */
    public final void m4344f() {
        try {
            m4340b();
            this.f4098b = null;
            this.f4099c = null;
            this.f4097a = null;
            this.f4100d = null;
            this.f4101e = false;
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMapSensorManager", Constants.Event.SLOT_LIFECYCLE.DESTORY);
        }
    }

    @Override // android.hardware.SensorEventListener
    public final void onSensorChanged(SensorEvent sensorEvent) {
        if (sensorEvent == null) {
            return;
        }
        try {
            int type = sensorEvent.sensor.getType();
            if (type == 1) {
                if (this.f4100d != null) {
                    m4336a((float[]) sensorEvent.values.clone());
                    return;
                }
                return;
            }
            if (type != 6) {
                if (type != 11) {
                    return;
                }
                try {
                    if (this.f4099c != null) {
                        m4338c((float[]) sensorEvent.values.clone());
                        return;
                    }
                    return;
                } catch (Throwable unused) {
                    return;
                }
            }
            try {
                if (this.f4098b != null) {
                    float[] fArr = (float[]) sensorEvent.values.clone();
                    if (fArr != null) {
                        this.f4103g = fArr[0];
                    }
                    m4337b(fArr);
                }
            } catch (Throwable unused2) {
            }
        } catch (Throwable unused3) {
        }
    }

    /* JADX INFO: renamed from: a */
    private void m4336a(float[] fArr) {
        double[] dArr = this.f4109m;
        double d = dArr[0] * 0.800000011920929d;
        float f = fArr[0];
        double d2 = f * 0.19999999f;
        Double.isNaN(d2);
        double d3 = d + d2;
        dArr[0] = d3;
        double d4 = dArr[1] * 0.800000011920929d;
        float f2 = fArr[1];
        double d5 = f2 * 0.19999999f;
        Double.isNaN(d5);
        double d6 = d4 + d5;
        dArr[1] = d6;
        double d7 = dArr[2] * 0.800000011920929d;
        float f3 = fArr[2];
        double d8 = 0.19999999f * f3;
        Double.isNaN(d8);
        double d9 = d7 + d8;
        dArr[2] = d9;
        double d10 = f;
        Double.isNaN(d10);
        this.f4105i = d10 - d3;
        double d11 = f2;
        Double.isNaN(d11);
        this.f4106j = d11 - d6;
        double d12 = f3;
        Double.isNaN(d12);
        this.f4107k = d12 - d9;
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - this.f4111o < 100) {
            return;
        }
        double d13 = this.f4105i;
        double d14 = this.f4106j;
        double d15 = (d13 * d13) + (d14 * d14);
        double d16 = this.f4107k;
        double dSqrt = Math.sqrt(d15 + (d16 * d16));
        this.f4112p++;
        this.f4111o = jCurrentTimeMillis;
        this.f4110n += dSqrt;
        if (this.f4112p >= 30) {
            double d17 = this.f4110n;
            double d18 = this.f4112p;
            Double.isNaN(d18);
            this.f4108l = d17 / d18;
            this.f4110n = 0.0d;
            this.f4112p = 0L;
        }
    }

    /* JADX INFO: renamed from: b */
    private void m4337b(float[] fArr) {
        if (fArr != null) {
            this.f4102f = C1087j.m4701a(SensorManager.getAltitude(this.f4116t, fArr[0]));
        }
    }

    /* JADX INFO: renamed from: c */
    private void m4338c(float[] fArr) {
        if (fArr != null) {
            float[] fArr2 = new float[9];
            SensorManager.getRotationMatrixFromVector(fArr2, fArr);
            SensorManager.getOrientation(fArr2, new float[3]);
            float degrees = (float) Math.toDegrees(r3[0]);
            this.f4117u = degrees;
            if (degrees <= 0.0f) {
                degrees += 360.0f;
            }
            this.f4117u = (float) Math.floor(degrees);
        }
    }
}
