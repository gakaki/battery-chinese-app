package c.t.m.g;

import java.util.Arrays;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class a4 {
    public static final double[] a = new double[2];

    static {
        Class cls = Integer.TYPE;
    }

    public static void a(h2 h2Var, double d, double d2) {
        if (!w3.a(d, d2)) {
            h2Var.a(d, d2);
            return;
        }
        double[] dArr = a;
        a(dArr, d, d2);
        h2Var.a(d + dArr[0], d2 + dArr[1]);
    }

    public static double b(double d, double d2) {
        double d3 = d * 0.1d;
        return d + 300.0d + (d2 * 2.0d) + (d3 * d) + (d3 * d2) + (Math.sqrt(Math.abs(d)) * 0.1d) + ((((Math.sin((6.0d * d) * 3.141592653589793d) * 20.0d) + (Math.sin((d * 2.0d) * 3.141592653589793d) * 20.0d)) * 2.0d) / 3.0d) + ((((Math.sin(d * 3.141592653589793d) * 20.0d) + (Math.sin((d / 3.0d) * 3.141592653589793d) * 40.0d)) * 2.0d) / 3.0d) + ((((Math.sin((d / 12.0d) * 3.141592653589793d) * 150.0d) + (Math.sin((d / 30.0d) * 3.141592653589793d) * 300.0d)) * 2.0d) / 3.0d);
    }

    public static double a(double d, double d2) {
        double d3 = d * 2.0d;
        double dSqrt = (-100.0d) + d3 + (d2 * 3.0d) + (d2 * 0.2d * d2) + (0.1d * d * d2) + (Math.sqrt(Math.abs(d)) * 0.2d) + ((((Math.sin((6.0d * d) * 3.141592653589793d) * 20.0d) + (Math.sin(d3 * 3.141592653589793d) * 20.0d)) * 2.0d) / 3.0d);
        double d4 = d2 * 3.141592653589793d;
        return dSqrt + ((((Math.sin(d4) * 20.0d) + (Math.sin((d2 / 3.0d) * 3.141592653589793d) * 40.0d)) * 2.0d) / 3.0d) + ((((Math.sin((d2 / 12.0d) * 3.141592653589793d) * 160.0d) + (Math.sin(d4 / 30.0d) * 320.0d)) * 2.0d) / 3.0d);
    }

    public static void a(double[] dArr, double d, double d2) {
        Arrays.fill(dArr, 0.0d);
        double d3 = d2 - 105.0d;
        double d4 = d - 35.0d;
        double dA = a(d3, d4);
        double dB = b(d3, d4);
        double d5 = (d / 180.0d) * 3.141592653589793d;
        double dSin = Math.sin(d5);
        double d6 = 1.0d - ((0.006693421622965943d * dSin) * dSin);
        double dSqrt = Math.sqrt(d6);
        dArr[0] = (dA * 180.0d) / ((6335445.439889961d / (d6 * dSqrt)) * 3.141592653589793d);
        dArr[1] = (dB * 180.0d) / (((6378137.0d / dSqrt) * Math.cos(d5)) * 3.141592653589793d);
    }
}
