package com.amap.api.col.p1093sl;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.view.WindowManager;
import com.amap.api.maps.model.Marker;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;

/* JADX INFO: renamed from: com.amap.api.col.3sl.af */
/* JADX INFO: compiled from: SensorEventHelper.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0498af implements SensorEventListener {

    /* JADX INFO: renamed from: a */
    private SensorManager f183a;

    /* JADX INFO: renamed from: b */
    private Sensor f184b;

    /* JADX INFO: renamed from: c */
    private Sensor f185c;

    /* JADX INFO: renamed from: d */
    private Sensor f186d;

    /* JADX INFO: renamed from: e */
    private Context f187e;

    /* JADX INFO: renamed from: f */
    private IAMapDelegate f188f;

    /* JADX INFO: renamed from: g */
    private Marker f189g;

    /* JADX INFO: renamed from: h */
    private float f190h;

    /* JADX INFO: renamed from: i */
    private float[] f191i = new float[3];

    /* JADX INFO: renamed from: j */
    private float[] f192j = new float[3];

    /* JADX INFO: renamed from: k */
    private float[] f193k = new float[3];

    /* JADX INFO: renamed from: l */
    private float[] f194l = new float[9];

    /* JADX INFO: renamed from: m */
    private boolean f195m = true;

    /* JADX INFO: renamed from: a */
    public final void m827a(Marker marker) {
        this.f189g = marker;
    }

    /* JADX INFO: renamed from: a */
    public final void m828a(boolean z) {
        this.f195m = z;
    }

    @Override // android.hardware.SensorEventListener
    public final void onAccuracyChanged(Sensor sensor, int i) {
    }

    public C0498af(Context context, IAMapDelegate iAMapDelegate) {
        this.f187e = context.getApplicationContext();
        this.f188f = iAMapDelegate;
        try {
            SensorManager sensorManager = (SensorManager) context.getSystemService("sensor");
            this.f183a = sensorManager;
            if (sensorManager != null && m825c()) {
                this.f184b = this.f183a.getDefaultSensor(3);
            } else {
                this.f185c = this.f183a.getDefaultSensor(1);
                this.f186d = this.f183a.getDefaultSensor(2);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: c */
    private boolean m825c() {
        SensorManager sensorManager = this.f183a;
        if (sensorManager == null) {
            return false;
        }
        for (Sensor sensor : sensorManager.getSensorList(-1)) {
            int type = sensor.getType();
            sensor.getStringType();
            if (type == 3) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    public final void m826a() {
        Sensor sensor;
        Sensor sensor2;
        SensorManager sensorManager = this.f183a;
        if (sensorManager != null && (sensor2 = this.f184b) != null) {
            sensorManager.registerListener(this, sensor2, 3);
        }
        SensorManager sensorManager2 = this.f183a;
        if (sensorManager2 == null || (sensor = this.f185c) == null || this.f186d == null) {
            return;
        }
        sensorManager2.registerListener(this, sensor, 3);
        this.f183a.registerListener(this, this.f186d, 3);
    }

    /* JADX INFO: renamed from: b */
    public final void m829b() {
        Sensor sensor;
        Sensor sensor2;
        SensorManager sensorManager = this.f183a;
        if (sensorManager != null && (sensor2 = this.f184b) != null) {
            sensorManager.unregisterListener(this, sensor2);
        }
        SensorManager sensorManager2 = this.f183a;
        if (sensorManager2 == null || (sensor = this.f185c) == null || this.f186d == null) {
            return;
        }
        sensorManager2.unregisterListener(this, sensor);
        this.f183a.unregisterListener(this, this.f186d);
    }

    @Override // android.hardware.SensorEventListener
    public final void onSensorChanged(SensorEvent sensorEvent) {
        try {
            if (this.f188f.getGLMapEngine() == null || this.f188f.getGLMapEngine().getAnimateionsCount() <= 0) {
                int type = sensorEvent.sensor.getType();
                if (type == 3) {
                    float f = sensorEvent.values[0];
                    float fM820a = m820a(f);
                    if (Math.abs(this.f190h - f) < 3.0f) {
                        return;
                    }
                    this.f190h = fM820a;
                    m824c(fM820a);
                    return;
                }
                if (type == 1) {
                    this.f191i = (float[]) sensorEvent.values.clone();
                } else if (type == 2) {
                    this.f192j = (float[]) sensorEvent.values.clone();
                }
                float fM821a = m821a(this.f191i, this.f192j);
                if (Math.abs(this.f190h - fM821a) < 3.0f) {
                    return;
                }
                this.f190h = fM821a;
                m824c(fM821a);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private float m820a(float f) {
        return m823b(f);
    }

    /* JADX INFO: renamed from: a */
    private float m821a(float[] fArr, float[] fArr2) {
        if (!SensorManager.getRotationMatrix(this.f194l, null, fArr, fArr2)) {
            return 0.0f;
        }
        SensorManager.getOrientation(this.f194l, this.f193k);
        this.f193k[0] = (float) Math.toDegrees(r3[0]);
        return this.f193k[0];
    }

    /* JADX INFO: renamed from: b */
    private float m823b(float f) {
        float fM822a = (f + m822a(this.f187e)) % 360.0f;
        if (fM822a > 180.0f) {
            fM822a -= 360.0f;
        } else if (fM822a < -180.0f) {
            fM822a += 360.0f;
        }
        if (Float.isNaN(fM822a)) {
            return 0.0f;
        }
        return fM822a;
    }

    /* JADX INFO: renamed from: c */
    private void m824c(float f) {
        Marker marker = this.f189g;
        if (marker != null) {
            try {
                if (this.f195m) {
                    this.f188f.moveCamera(C0505am.m856d(f));
                    this.f189g.setRotateAngle(-f);
                } else {
                    marker.setRotateAngle(360.0f - f);
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static int m822a(Context context) {
        WindowManager windowManager;
        if (context == null || (windowManager = (WindowManager) context.getSystemService("window")) == null) {
            return 0;
        }
        try {
            int rotation = windowManager.getDefaultDisplay().getRotation();
            if (rotation == 1) {
                return 90;
            }
            if (rotation != 2) {
                return rotation != 3 ? 0 : -90;
            }
            return 180;
        } catch (Throwable unused) {
            return 0;
        }
    }
}
