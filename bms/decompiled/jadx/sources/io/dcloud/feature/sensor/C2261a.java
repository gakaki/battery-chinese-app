package io.dcloud.feature.sensor;

import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import java.util.Locale;

/* JADX INFO: renamed from: io.dcloud.feature.sensor.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2261a implements SensorEventListener {

    /* JADX INFO: renamed from: a */
    String f5919a;

    /* JADX INFO: renamed from: b */
    IWebview f5920b;

    /* JADX INFO: renamed from: c */
    C2262b f5921c;

    C2261a(C2262b c2262b, IWebview iWebview, String str) {
        this.f5921c = c2262b;
        this.f5919a = str;
        this.f5920b = iWebview;
    }

    /* JADX INFO: renamed from: a */
    void m6176a(float f, float f2, float f3) {
        Deprecated_JSUtil.excCallbackSuccess(this.f5920b, this.f5919a, String.format(Locale.ENGLISH, "{x:%f,y:%f,z:%f}", Float.valueOf(f), Float.valueOf(f2), Float.valueOf(f3)), true, true);
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(Sensor sensor, int i) {
    }

    @Override // android.hardware.SensorEventListener
    public void onSensorChanged(SensorEvent sensorEvent) {
        if (sensorEvent.sensor.getType() == 1) {
            float[] fArr = sensorEvent.values;
            if (fArr != null) {
                m6176a(fArr[0], fArr[1], fArr[2]);
            } else {
                m6177a(0, "NO Accelerometer Message");
            }
            Logger.m5244d("accelerometer", "accelerometer-   x= " + fArr[0] + ";y=" + fArr[1] + ";z=" + fArr[2] + " at " + this.f5920b);
        }
    }

    /* JADX INFO: renamed from: a */
    void m6177a(int i, String str) {
        this.f5921c.m6180a(this.f5920b);
        Deprecated_JSUtil.excCallbackError(this.f5920b, this.f5919a, DOMException.toJSON(i, str), true);
    }
}
