package io.dcloud.feature.sensor;

import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import java.util.Locale;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class a implements SensorEventListener {
    String a;
    IWebview b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    b f673c;

    a(b bVar, IWebview iWebview, String str) {
        this.f673c = bVar;
        this.a = str;
        this.b = iWebview;
    }

    void a(float f, float f2, float f3) {
        Deprecated_JSUtil.excCallbackSuccess(this.b, this.a, String.format(Locale.ENGLISH, "{x:%f,y:%f,z:%f}", Float.valueOf(f), Float.valueOf(f2), Float.valueOf(f3)), true, true);
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(Sensor sensor, int i) {
    }

    @Override // android.hardware.SensorEventListener
    public void onSensorChanged(SensorEvent sensorEvent) {
        if (sensorEvent.sensor.getType() == 1) {
            float[] fArr = sensorEvent.values;
            if (fArr != null) {
                a(fArr[0], fArr[1], fArr[2]);
            } else {
                a(0, "NO Accelerometer Message");
            }
            Logger.d("accelerometer", "accelerometer-   x= " + fArr[0] + ";y=" + fArr[1] + ";z=" + fArr[2] + " at " + this.b);
        }
    }

    void a(int i, String str) {
        this.f673c.a(this.b);
        Deprecated_JSUtil.excCallbackError(this.b, this.a, DOMException.toJSON(i, str), true);
    }
}
