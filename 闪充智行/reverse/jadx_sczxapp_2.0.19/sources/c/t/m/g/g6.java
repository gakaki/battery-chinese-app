package c.t.m.g;

import java.util.Arrays;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class g6 {
    public static volatile g6 e;
    public float a = 0.0f;
    public float b = 0.0f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f119c = 100.0f;
    public boolean d = false;

    public static g6 a() {
        if (e == null) {
            synchronized (g6.class) {
                if (e == null) {
                    e = new g6();
                }
            }
        }
        return e;
    }

    public boolean a(List<Float> list, int i) {
        float fFloatValue;
        if (list.size() >= 5) {
            int size = list.size();
            float[] fArr = new float[size];
            int i2 = 0;
            while (true) {
                fFloatValue = 0.0f;
                if (i2 >= size) {
                    break;
                }
                Float f = list.get(i2);
                if (f != null) {
                    fFloatValue = f.floatValue();
                }
                fArr[i2] = fFloatValue;
                i2++;
            }
            Arrays.sort(fArr);
            float[] fArr2 = new float[5];
            for (int i3 = 0; i3 < 5; i3++) {
                float f2 = fArr[(size - 1) - i3];
                fArr2[i3] = f2;
                fFloatValue += f2;
            }
            float f3 = fFloatValue / 5.0f;
            float f4 = fArr2[0];
            if (this.b < f3) {
                this.b = f3;
            }
            if (this.f119c > f3) {
                this.f119c = f3;
            }
            this.a = f3;
            if (f3 - f3 > 2.0f) {
                this.d = false;
            }
            if (f3 > (this.b + this.f119c) / 2.0f) {
                this.d = true;
            } else if (f3 < 22.0f) {
                this.d = false;
            }
        }
        return this.d;
    }
}
