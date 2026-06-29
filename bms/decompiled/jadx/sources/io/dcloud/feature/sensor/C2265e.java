package io.dcloud.feature.sensor;

import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;

/* JADX INFO: renamed from: io.dcloud.feature.sensor.e */
/* JADX INFO: loaded from: classes2.dex */
public class C2265e implements SensorEventListener {

    /* JADX INFO: renamed from: a */
    SensorManager f5939a;

    /* JADX INFO: renamed from: b */
    IWebview f5940b;

    /* JADX INFO: renamed from: c */
    private Sensor f5941c;

    /* JADX INFO: renamed from: d */
    String f5942d = null;

    /* JADX INFO: renamed from: e */
    String f5943e = null;

    C2265e(IWebview iWebview) {
        this.f5940b = iWebview;
        SensorManager sensorManager = (SensorManager) iWebview.getContext().getSystemService("sensor");
        this.f5939a = sensorManager;
        this.f5941c = sensorManager.getDefaultSensor(8);
    }

    /* JADX INFO: renamed from: b */
    public void m6192b() {
        this.f5939a.unregisterListener(this);
        this.f5942d = null;
        this.f5943e = null;
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(Sensor sensor, int i) {
    }

    @Override // android.hardware.SensorEventListener
    public void onSensorChanged(SensorEvent sensorEvent) {
        if (sensorEvent.sensor.getType() == 8) {
            float[] fArr = sensorEvent.values;
            if (fArr != null) {
                m6190a(fArr[0]);
            } else {
                m6191a(0, "NO Proximity Message");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    void m6190a(float f) {
        String str = this.f5942d;
        if (str != null) {
            Deprecated_JSUtil.execCallback(this.f5940b, str, String.valueOf(f), JSUtil.f5263OK, true, true);
            if (this.f5943e == null) {
                m6192b();
            }
            this.f5942d = null;
        }
        String str2 = this.f5943e;
        if (str2 != null) {
            Deprecated_JSUtil.execCallback(this.f5940b, str2, String.valueOf(f), JSUtil.f5263OK, true, true);
        }
    }

    /* JADX INFO: renamed from: a */
    void m6191a(int i, String str) {
        m6192b();
        String str2 = this.f5942d;
        if (str2 != null) {
            Deprecated_JSUtil.execCallback(this.f5940b, str2, DOMException.toJSON(i, str), JSUtil.ERROR, true, true);
            if (this.f5943e == null) {
                m6192b();
            }
            this.f5942d = null;
        }
        String str3 = this.f5943e;
        if (str3 != null) {
            Deprecated_JSUtil.execCallback(this.f5940b, str3, DOMException.toJSON(i, str), JSUtil.ERROR, true, true);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m6189a() {
        this.f5939a.registerListener(this, this.f5941c, 500000);
    }
}
