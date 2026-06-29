package c.t.m.g;

import androidx.core.location.LocationRequestCompat;
import java.util.Arrays;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class c0 {
    public static final c0 o = new c0();
    public double[] a = new double[141];
    public double[] b = new double[8];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public double[] f86c = new double[7];
    public double[] d = new double[36];
    public double[] e = new double[128];
    public double[] f = new double[128];
    public double[] g = new double[128];
    public double[] h = null;
    public double[] i = null;
    public double[] j = null;
    public double[] k = null;
    public double[] l = null;
    public double[] m = null;
    public double[] n = null;

    /* JADX INFO: compiled from: TML */
    public enum a {
        TIME,
        FFT
    }

    public static double[] b(double[][] dArr) {
        return o.a(dArr);
    }

    public final synchronized double[] a(double[][] dArr) {
        Arrays.fill(this.a, 0.0d);
        double[] dArr2 = dArr[3];
        double[] dArr3 = dArr[4];
        double[] dArr4 = dArr[5];
        for (int i = 0; i < dArr4.length; i++) {
            this.e[i] = dArr4[i] - dArr4[0];
        }
        double d = 1.0d / ((double) t.f181c);
        a(this.a, 0, a.TIME, dArr2, d);
        a(this.a, 8, a.FFT, dArr2, d);
        a(this.a, 15, a.TIME, dArr3, d);
        a(this.a, 23, a.FFT, dArr3, d);
        a(this.a, 30, a.TIME, this.e, d);
        a(this.a, 38, a.FFT, this.e, d);
        a(this.d, dArr2);
        double[] dArr5 = this.d;
        System.arraycopy(dArr5, 0, this.a, 45, dArr5.length);
        a(this.a, 81, a.TIME, dArr[6], d);
        a(this.a, 89, a.FFT, dArr[6], d);
        a(this.a, 96, a.TIME, dArr[7], d);
        a(this.a, LocationRequestCompat.QUALITY_LOW_POWER, a.FFT, dArr[7], d);
        a(this.a, 111, a.TIME, dArr[8], d);
        a(this.a, 119, a.FFT, dArr[8], d);
        a(this.a, 126, a.TIME, dArr[9], d);
        a(this.a, 134, a.FFT, dArr[9], d);
        return this.a;
    }

    public final void b(double[] dArr, double[] dArr2) {
        a(dArr, dArr2, 0, dArr2.length);
    }

    public final void a(double[] dArr, int i, a aVar, double[] dArr2, double d) {
        if (aVar == a.TIME) {
            b(this.b, dArr2);
            double[] dArr3 = this.b;
            System.arraycopy(dArr3, 0, dArr, i, dArr3.length);
        } else if (aVar == a.FFT) {
            a(this.f86c, dArr2, d);
            double[] dArr4 = this.f86c;
            System.arraycopy(dArr4, 0, dArr, i, dArr4.length);
        }
    }

    public final void a(double[] dArr, double[] dArr2) {
        int length = dArr2.length;
        Arrays.fill(dArr, 0.0d);
        System.arraycopy(dArr2, 0, this.f, 0, dArr2.length);
        Arrays.sort(this.f);
        if (length % 2 == 0) {
            double[] dArr3 = this.f;
            int i = length / 2;
            dArr[0] = (dArr3[i - 1] + dArr3[i]) / 2.0d;
        } else {
            dArr[0] = this.f[(int) Math.floor(((double) length) / 2.0d)];
        }
        double[] dArr4 = this.f;
        int i2 = length - 1;
        dArr[1] = (dArr4[0] + dArr4[i2]) / 2.0d;
        double dB = w4.b(dArr2);
        double d = 1.0d / ((double) t.f181c);
        Arrays.fill(this.g, 0.0d);
        double d2 = 0.0d;
        int i3 = 0;
        for (int i4 = 0; i4 < dArr2.length; i4++) {
            double d3 = dArr2[i4];
            if (d3 > dB) {
                this.g[i3] = d3;
                d2 += dArr2[i4];
                i3++;
            }
        }
        if (i3 != 0) {
            d2 /= (double) i3;
        }
        a(this.g, i3, d2);
        double[] dArr5 = this.g;
        int length2 = (dArr5.length - i3) / 2;
        a(this.b, dArr5, length2, length2 + i3);
        dArr[2] = i3;
        double[] dArr6 = this.b;
        System.arraycopy(dArr6, 0, dArr, 3, dArr6.length);
        a(this.f86c, this.g, d);
        double[] dArr7 = this.f86c;
        System.arraycopy(dArr7, 0, dArr, 11, dArr7.length);
        Arrays.fill(this.g, 0.0d);
        double d4 = 0.0d;
        int i5 = 0;
        for (int i6 = 0; i6 < dArr2.length; i6++) {
            double d5 = dArr2[i6];
            if (d5 < dB) {
                this.g[i5] = d5;
                d4 += dArr2[i6];
                i5++;
            }
        }
        if (i5 != 0) {
            d4 /= (double) i5;
        }
        a(this.g, i5, d4);
        double[] dArr8 = this.g;
        int length3 = (dArr8.length - i5) / 2;
        a(this.b, dArr8, length3, length3 + i5);
        dArr[18] = i5;
        double[] dArr9 = this.b;
        System.arraycopy(dArr9, 0, dArr, 19, dArr9.length);
        a(this.f86c, this.g, d);
        double[] dArr10 = this.f86c;
        System.arraycopy(dArr10, 0, dArr, 27, dArr10.length);
        double[] dArr11 = this.f;
        dArr[34] = dArr11[i2] - dB;
        dArr[35] = dB - dArr11[0];
    }

    public final void a(double[] dArr, int i, double d) {
        int length = (dArr.length - i) / 2;
        for (int length2 = dArr.length - 1; length2 >= 0; length2--) {
            if (length2 < i + length && length2 >= length) {
                dArr[length2] = dArr[length2 - length];
            } else {
                dArr[length2] = d;
            }
        }
    }

    public void a(double[] dArr, double[] dArr2, int i, int i2) {
        double d;
        Arrays.fill(dArr, 0.0d);
        int i3 = i2 - i;
        double d2 = 0.0d;
        for (int i4 = i; i4 < i2; i4++) {
            d2 += dArr2[i4];
        }
        double d3 = i3;
        double d4 = d2 / d3;
        double d5 = -1.7976931348623157E308d;
        double d6 = Double.MAX_VALUE;
        int i5 = Integer.MIN_VALUE;
        double d7 = 0.0d;
        double d8 = 0.0d;
        double d9 = 0.0d;
        int i6 = 0;
        int i7 = Integer.MAX_VALUE;
        int i8 = i;
        while (i8 < i2) {
            double d10 = dArr2[i8];
            d8 += (d10 - d4) * (d10 - d4);
            if (d5 < d10) {
                d5 = d10;
            }
            if (d6 > d10) {
                d6 = d10;
            }
            double dSignum = Math.signum(d10 - d4);
            if (i8 > i && dSignum != 0.0d && dSignum != d9) {
                if (i7 == Integer.MAX_VALUE) {
                    i7 = i8;
                }
                i6++;
                i5 = i8;
            }
            i8++;
            d9 = dSignum;
        }
        double dSqrt = Math.sqrt(d8 / d3);
        double d11 = dSqrt != 0.0d ? d4 / dSqrt : 0.0d;
        if (i6 > 1) {
            d = dSqrt;
            d7 = ((double) (i5 - i7)) / (((double) i6) - 1.0d);
        } else {
            d = dSqrt;
        }
        dArr[0] = d4;
        dArr[1] = d;
        dArr[2] = d11;
        dArr[3] = d5;
        dArr[4] = d6;
        dArr[5] = d5 - d6;
        dArr[6] = i6;
        dArr[7] = d7;
    }

    public void a(double[] dArr, double[] dArr2, double d) {
        double[] dArr3;
        int length = dArr2.length;
        int i = length / 2;
        int i2 = i + 1;
        double[] dArr4 = this.h;
        double d2 = 2.0d;
        if (dArr4 == null || dArr4.length != length) {
            this.h = new double[length];
            this.i = new double[length];
            double[] dArr5 = new double[length];
            this.j = dArr5;
            this.k = new double[i2];
            this.l = new double[i2];
            this.m = new double[i2];
            this.n = new double[i2];
            a(dArr5);
            int i3 = 0;
            while (true) {
                double[] dArr6 = this.l;
                if (i3 >= dArr6.length) {
                    break;
                }
                dArr6[i3] = ((((double) i3) * (1.0d / d)) / 2.0d) / ((double) i);
                i3++;
            }
        }
        double d3 = 0.0d;
        Arrays.fill(dArr, 0.0d);
        System.arraycopy(dArr2, 0, this.h, 0, length);
        Arrays.fill(this.i, 0.0d);
        double dB = w4.b(this.h);
        double[] dArr7 = this.h;
        w4.a(dArr7, dArr7, dB);
        int i4 = 0;
        while (true) {
            dArr3 = this.h;
            if (i4 >= dArr3.length) {
                break;
            }
            dArr3[i4] = dArr3[i4] * this.j[i4];
            i4++;
        }
        j4.a(dArr3, this.i);
        Arrays.fill(this.m, 0.0d);
        double d4 = -1.7976931348623157E308d;
        double d5 = 0.0d;
        double d6 = 0.0d;
        int i5 = 0;
        while (i5 < i2) {
            double[] dArr8 = this.k;
            double d7 = d2;
            double d8 = this.h[i5];
            double d9 = this.i[i5];
            double d10 = d3;
            dArr8[i5] = (Math.abs(Math.sqrt((d8 * d8) + (d9 * d9))) * d7) / ((double) i2);
            double d11 = this.k[i5];
            if (d4 <= d11) {
                d4 = d11;
            }
            d5 += d11;
            double d12 = d11 * d11;
            double d13 = d12 * d12;
            d6 += d13;
            this.m[i5] = d13;
            i5++;
            d3 = d10;
            d2 = d7;
        }
        double d14 = d3;
        double length2 = d5 / ((double) this.k.length);
        double d15 = d14;
        double dLog = d15;
        for (int i6 = 0; i6 < i2; i6++) {
            double[] dArr9 = this.m;
            double d16 = d6 == d14 ? d14 : dArr9[i6] / d6;
            dArr9[i6] = d16;
            d15 += d16 * this.l[i6];
            double d17 = d5 == d14 ? d14 : this.k[i6] / d5;
            if (d17 == d14) {
                d17 = 1.0E-7d;
            }
            dLog -= d17 * Math.log(d17);
        }
        w4.a(this.n, this.k, this.l);
        double dB2 = w4.b(this.n);
        double dA = w4.a(this.n, dB2);
        double d18 = dA == d14 ? d14 : dB2 / dA;
        double dA2 = w4.a(this.k, length2);
        dArr[0] = d15;
        dArr[1] = dA2 == d14 ? d14 : length2 / dA2;
        dArr[2] = length2;
        dArr[3] = d4;
        dArr[4] = dB2;
        dArr[5] = d18;
        dArr[6] = dLog;
    }

    public final void a(double[] dArr) {
        int length = dArr.length;
        for (int i = 0; i < length; i++) {
            dArr[i] = 0.5d - (Math.cos((((double) i) * 6.283185307179586d) / ((double) (length - 1))) * 0.5d);
        }
    }
}
