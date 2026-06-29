package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.maps.model.LatLng;
import com.autonavi.amap.mapcore.DPoint;
import com.autonavi.util.C1135a;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.an */
/* JADX INFO: compiled from: OffsetUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0506an {

    /* JADX INFO: renamed from: a */
    static double f219a = 3.141592653589793d;

    /* JADX INFO: renamed from: d */
    private static boolean f222d = false;

    /* JADX INFO: renamed from: e */
    private static final double[] f223e = {25.575374d, 120.391111d};

    /* JADX INFO: renamed from: f */
    private static final double[] f224f = {21.405235d, 121.649046d};

    /* JADX INFO: renamed from: g */
    private static final List<LatLng> f225g = new ArrayList(Arrays.asList(new LatLng(23.379947d, 119.757001d), new LatLng(24.983296d, 120.474496d), new LatLng(25.518722d, 121.359866d), new LatLng(25.41329d, 122.443582d), new LatLng(24.862708d, 122.288354d), new LatLng(24.461292d, 122.188319d), new LatLng(21.584761d, 120.968923d), new LatLng(21.830837d, 120.654445d)));

    /* JADX INFO: renamed from: b */
    public static double f220b = 6378245.0d;

    /* JADX INFO: renamed from: c */
    public static double f221c = 0.006693421622965943d;

    /* JADX INFO: renamed from: a */
    public static LatLng m859a(Context context, LatLng latLng) {
        if (context == null) {
            return null;
        }
        if (!C0591dr.m1473a(latLng.latitude, latLng.longitude)) {
            return latLng;
        }
        DPoint dPointM862a = m862a(DPoint.obtain(latLng.longitude, latLng.latitude), f222d);
        LatLng latLng2 = new LatLng(dPointM862a.f3975y, dPointM862a.f3974x, false);
        dPointM862a.recycle();
        return latLng2;
    }

    /* JADX INFO: renamed from: a */
    private static DPoint m862a(DPoint dPoint, boolean z) {
        try {
            if (!C0591dr.m1473a(dPoint.f3975y, dPoint.f3974x)) {
                return dPoint;
            }
            double[] dArrM4777a = new double[2];
            if (!z) {
                dArrM4777a = C1135a.m4777a(dPoint.f3974x, dPoint.f3975y);
            }
            dPoint.recycle();
            return DPoint.obtain(dArrM4777a[0], dArrM4777a[1]);
        } catch (Throwable unused) {
            return dPoint;
        }
    }

    /* JADX INFO: renamed from: b */
    public static LatLng m865b(Context context, LatLng latLng) {
        try {
            if (!C0591dr.m1473a(latLng.latitude, latLng.longitude)) {
                return latLng;
            }
            DPoint dPointM867c = m867c(latLng.longitude, latLng.latitude);
            LatLng latLngM859a = m859a(context, new LatLng(dPointM867c.f3975y, dPointM867c.f3974x, false));
            dPointM867c.recycle();
            return latLngM859a;
        } catch (Throwable th) {
            th.printStackTrace();
            return latLng;
        }
    }

    /* JADX INFO: renamed from: a */
    private static double m858a(double d, double d2) {
        return (Math.cos(d2 / 100000.0d) * (d / 18000.0d)) + (Math.sin(d / 100000.0d) * (d2 / 9000.0d));
    }

    /* JADX INFO: renamed from: b */
    private static double m864b(double d, double d2) {
        return (Math.sin(d2 / 100000.0d) * (d / 18000.0d)) + (Math.cos(d / 100000.0d) * (d2 / 9000.0d));
    }

    /* JADX INFO: renamed from: c */
    private static DPoint m867c(double d, double d2) {
        double d3 = ((long) (d * 100000.0d)) % 36000000;
        double d4 = ((long) (d2 * 100000.0d)) % 36000000;
        double d5 = -m858a(d3, d4);
        Double.isNaN(d3);
        double d6 = -m864b(d3, d4);
        Double.isNaN(d4);
        double d7 = (int) (d5 + d3);
        double d8 = (int) (d6 + d4);
        double d9 = -m858a(d7, d8);
        Double.isNaN(d3);
        double d10 = d9 + d3;
        double d11 = d3 > 0.0d ? 1 : -1;
        Double.isNaN(d11);
        double d12 = (int) (d10 + d11);
        double d13 = -m864b(d12, d8);
        Double.isNaN(d4);
        double d14 = d13 + d4;
        double d15 = d4 <= 0.0d ? -1 : 1;
        Double.isNaN(d15);
        Double.isNaN(d12);
        double d16 = (int) (d14 + d15);
        Double.isNaN(d16);
        return DPoint.obtain(d12 / 100000.0d, d16 / 100000.0d);
    }

    /* JADX INFO: renamed from: a */
    public static LatLng m860a(LatLng latLng) {
        if (latLng != null) {
            try {
                if (C0591dr.m1473a(latLng.latitude, latLng.longitude)) {
                    DPoint dPointM869e = m869e(latLng.longitude, latLng.latitude);
                    LatLng latLng2 = new LatLng(dPointM869e.f3975y, dPointM869e.f3974x, false);
                    dPointM869e.recycle();
                    return latLng2;
                }
                if (!m870f(latLng.latitude, latLng.longitude)) {
                    return latLng;
                }
                DPoint dPointM869e2 = m869e(latLng.longitude, latLng.latitude);
                return m871g(dPointM869e2.f3975y, dPointM869e2.f3974x);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        return latLng;
    }

    /* JADX INFO: renamed from: a */
    private static double m857a(double d) {
        return Math.sin(d * 3000.0d * (f219a / 180.0d)) * 2.0E-5d;
    }

    /* JADX INFO: renamed from: b */
    private static double m863b(double d) {
        return Math.cos(d * 3000.0d * (f219a / 180.0d)) * 3.0E-6d;
    }

    /* JADX INFO: renamed from: d */
    private static DPoint m868d(double d, double d2) {
        DPoint dPointObtain = DPoint.obtain();
        double d3 = (d * d) + (d2 * d2);
        double dCos = (Math.cos(m863b(d) + Math.atan2(d2, d)) * (m857a(d2) + Math.sqrt(d3))) + 0.0065d;
        double dSin = (Math.sin(m863b(d) + Math.atan2(d2, d)) * (m857a(d2) + Math.sqrt(d3))) + 0.006d;
        dPointObtain.f3974x = m866c(dCos);
        dPointObtain.f3975y = m866c(dSin);
        return dPointObtain;
    }

    /* JADX INFO: renamed from: c */
    private static double m866c(double d) {
        return new BigDecimal(d).setScale(8, 4).doubleValue();
    }

    /* JADX INFO: renamed from: e */
    private static DPoint m869e(double d, double d2) {
        DPoint dPointM861a = null;
        double d3 = 0.006401062d;
        double d4 = 0.0060424805d;
        for (int i = 0; i < 2; i++) {
            dPointM861a = m861a(d, d2, d3, d4);
            d3 = d - dPointM861a.f3974x;
            d4 = d2 - dPointM861a.f3975y;
        }
        return dPointM861a;
    }

    /* JADX INFO: renamed from: a */
    private static DPoint m861a(double d, double d2, double d3, double d4) {
        DPoint dPointObtain = DPoint.obtain();
        double d5 = d - d3;
        double d6 = d2 - d4;
        DPoint dPointM868d = m868d(d5, d6);
        dPointObtain.f3974x = m866c((d + d5) - dPointM868d.f3974x);
        dPointObtain.f3975y = m866c((d2 + d6) - dPointM868d.f3975y);
        return dPointObtain;
    }

    /* JADX INFO: renamed from: f */
    private static boolean m870f(double d, double d2) {
        return C0598dy.m1549a(new LatLng(d, d2), f225g);
    }

    /* JADX INFO: renamed from: g */
    private static LatLng m871g(double d, double d2) {
        LatLng latLngM872h = m872h(d, d2);
        return new LatLng((d * 2.0d) - latLngM872h.latitude, (d2 * 2.0d) - latLngM872h.longitude);
    }

    /* JADX INFO: renamed from: h */
    private static LatLng m872h(double d, double d2) {
        double d3 = d2 - 105.0d;
        double d4 = d - 35.0d;
        double dM873i = m873i(d3, d4);
        double dM874j = m874j(d3, d4);
        double d5 = (d / 180.0d) * f219a;
        double dSin = Math.sin(d5);
        double d6 = 1.0d - ((f221c * dSin) * dSin);
        double dSqrt = Math.sqrt(d6);
        double d7 = f220b;
        return new LatLng(d + ((dM873i * 180.0d) / ((((1.0d - f221c) * d7) / (d6 * dSqrt)) * f219a)), d2 + ((dM874j * 180.0d) / (((d7 / dSqrt) * Math.cos(d5)) * f219a)));
    }

    /* JADX INFO: renamed from: i */
    private static double m873i(double d, double d2) {
        double d3 = d * 2.0d;
        return (-100.0d) + d3 + (d2 * 3.0d) + (d2 * 0.2d * d2) + (0.1d * d * d2) + (Math.sqrt(Math.abs(d)) * 0.2d) + ((((Math.sin((d * 6.0d) * f219a) * 20.0d) + (Math.sin(d3 * f219a) * 20.0d)) * 2.0d) / 3.0d) + ((((Math.sin(f219a * d2) * 20.0d) + (Math.sin((d2 / 3.0d) * f219a) * 40.0d)) * 2.0d) / 3.0d) + ((((Math.sin((d2 / 12.0d) * f219a) * 160.0d) + (Math.sin((d2 * f219a) / 30.0d) * 320.0d)) * 2.0d) / 3.0d);
    }

    /* JADX INFO: renamed from: j */
    private static double m874j(double d, double d2) {
        double d3 = d * 0.1d;
        return d + 300.0d + (d2 * 2.0d) + (d3 * d) + (d3 * d2) + (Math.sqrt(Math.abs(d)) * 0.1d) + ((((Math.sin((6.0d * d) * f219a) * 20.0d) + (Math.sin((d * 2.0d) * f219a) * 20.0d)) * 2.0d) / 3.0d) + ((((Math.sin(f219a * d) * 20.0d) + (Math.sin((d / 3.0d) * f219a) * 40.0d)) * 2.0d) / 3.0d) + ((((Math.sin((d / 12.0d) * f219a) * 150.0d) + (Math.sin((d / 30.0d) * f219a) * 300.0d)) * 2.0d) / 3.0d);
    }
}
