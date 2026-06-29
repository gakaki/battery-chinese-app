package c.t.m.g;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Handler;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class n6 implements SensorEventListener {
    public static volatile n6 e;
    public final SensorManager a;
    public final boolean b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f150c;
    public double d;

    public n6(Context context) {
        SensorManager sensorManager = (SensorManager) context.getSystemService("sensor");
        this.a = sensorManager;
        this.b = sensorManager != null;
    }

    public static n6 a(Context context) {
        if (e == null) {
            e = new n6(context);
        }
        return e;
    }

    public void b() {
        if (this.b && this.f150c) {
            this.f150c = false;
            synchronized (this) {
                this.d = Double.NaN;
            }
            this.a.unregisterListener(this);
        }
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(Sensor sensor, int i) {
    }

    @Override // android.hardware.SensorEventListener
    public void onSensorChanged(SensorEvent sensorEvent) {
        try {
            if (sensorEvent.sensor.getType() == 11) {
                float[] fArr = new float[16];
                float[] fArr2 = new float[3];
                SensorManager.getRotationMatrixFromVector(fArr, sensorEvent.values);
                SensorManager.getOrientation(fArr, fArr2);
                double d = fArr2[0];
                synchronized (this) {
                    this.d = (d * 180.0d) / 3.1415926d;
                }
            }
        } catch (Throwable unused) {
        }
    }

    public void a(Handler handler) {
        if (this.b && !this.f150c) {
            try {
                Sensor defaultSensor = this.a.getDefaultSensor(11);
                if (defaultSensor == null || handler == null) {
                    return;
                }
                this.a.registerListener(this, defaultSensor, 3, handler);
                this.f150c = true;
            } catch (Throwable unused) {
            }
        }
    }

    public double a() {
        double d;
        if (!this.f150c) {
            return Double.NaN;
        }
        synchronized (this) {
            d = this.d;
        }
        return d;
    }
}
