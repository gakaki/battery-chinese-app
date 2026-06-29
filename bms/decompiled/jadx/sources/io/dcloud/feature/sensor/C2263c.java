package io.dcloud.feature.sensor;

import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import java.util.Locale;

/* JADX INFO: renamed from: io.dcloud.feature.sensor.c */
/* JADX INFO: loaded from: classes2.dex */
public class C2263c implements SensorEventListener {

    /* JADX INFO: renamed from: a */
    String f5926a;

    /* JADX INFO: renamed from: b */
    IWebview f5927b;

    /* JADX INFO: renamed from: c */
    private SensorManager f5928c;

    /* JADX INFO: renamed from: d */
    private Sensor f5929d;

    /* JADX INFO: renamed from: e */
    private Sensor f5930e;

    /* JADX INFO: renamed from: f */
    private Sensor f5931f;

    /* JADX INFO: renamed from: k */
    private boolean f5936k = false;

    /* JADX INFO: renamed from: g */
    private float[] f5932g = new float[3];

    /* JADX INFO: renamed from: h */
    private float[] f5933h = new float[3];

    /* JADX INFO: renamed from: i */
    private float[] f5934i = new float[3];

    /* JADX INFO: renamed from: j */
    private float[] f5935j = new float[9];

    C2263c(IWebview iWebview, String str) {
        this.f5926a = str;
        this.f5927b = iWebview;
        SensorManager sensorManager = (SensorManager) iWebview.getContext().getSystemService("sensor");
        this.f5928c = sensorManager;
        this.f5929d = sensorManager.getDefaultSensor(2);
        this.f5930e = this.f5928c.getDefaultSensor(1);
        this.f5931f = this.f5928c.getDefaultSensor(3);
    }

    /* JADX INFO: renamed from: a */
    public void m6182a() {
        this.f5928c.registerListener(this, this.f5929d, 1);
        this.f5928c.registerListener(this, this.f5930e, 1);
        this.f5928c.registerListener(this, this.f5931f, 1);
    }

    /* JADX INFO: renamed from: b */
    public void m6185b() {
        this.f5928c.unregisterListener(this);
        this.f5929d = null;
        this.f5930e = null;
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(Sensor sensor, int i) {
    }

    @Override // android.hardware.SensorEventListener
    public void onSensorChanged(SensorEvent sensorEvent) {
        int type = sensorEvent.sensor.getType();
        if (type != 1) {
            if (type == 2) {
                if (this.f5936k) {
                    return;
                }
                this.f5932g = (float[]) sensorEvent.values.clone();
                return;
            } else {
                if (type != 3) {
                    return;
                }
                if (sensorEvent.values == null) {
                    m6184a(0, "NO Accelerometer Message");
                    return;
                }
                this.f5936k = true;
                m6183a(Math.round(r0[0] * 100.0f) / 100.0f, Math.round(sensorEvent.values[1] * 100.0f) / 100.0f, Math.round(sensorEvent.values[2] * 100.0f) / 100.0f);
                return;
            }
        }
        if (this.f5936k) {
            return;
        }
        float[] fArr = (float[]) sensorEvent.values.clone();
        this.f5933h = fArr;
        float[] fArr2 = this.f5932g;
        if (fArr2 == null) {
            return;
        }
        SensorManager.getRotationMatrix(this.f5935j, null, fArr, fArr2);
        SensorManager.getOrientation(this.f5935j, this.f5934i);
        if (this.f5934i == null) {
            m6184a(0, "NO Accelerometer Message");
            return;
        }
        float degrees = (float) Math.toDegrees(r8[0]);
        if (degrees < 0.0f) {
            degrees += 360.0f;
        }
        float degrees2 = (float) Math.toDegrees(this.f5934i[1]);
        float f = -((float) Math.toDegrees(this.f5934i[2]));
        if (degrees == 0.0f || degrees2 == 0.0f) {
            return;
        }
        m6183a(degrees, degrees2, f);
    }

    /* JADX INFO: renamed from: a */
    void m6183a(float f, float f2, float f3) {
        Deprecated_JSUtil.excCallbackSuccess(this.f5927b, this.f5926a, String.format(Locale.ENGLISH, "{alpha:%f,beta:%f,gamma:%f,magneticHeading:%f,trueHeading:%f,headingAccuracy:%f}", Float.valueOf(f), Float.valueOf(-f2), Float.valueOf(-f3), Float.valueOf(f), Float.valueOf(f), Float.valueOf(0.0f)), true, true);
    }

    /* JADX INFO: renamed from: a */
    void m6184a(int i, String str) {
        m6185b();
        Deprecated_JSUtil.excCallbackError(this.f5927b, this.f5926a, DOMException.toJSON(i, str), true);
    }
}
