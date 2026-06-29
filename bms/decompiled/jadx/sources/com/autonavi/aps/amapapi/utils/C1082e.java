package com.autonavi.aps.amapapi.utils;

import android.content.Context;
import com.amap.api.location.DPoint;
import com.autonavi.util.C1135a;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.utils.e */
/* JADX INFO: compiled from: OffsetUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1082e {

    /* JADX INFO: renamed from: a */
    static double f4385a = 3.141592653589793d;

    /* JADX INFO: renamed from: b */
    private static final List<DPoint> f4386b = new ArrayList(Arrays.asList(new DPoint(23.379947d, 119.757001d), new DPoint(24.983296d, 120.474496d), new DPoint(25.518722d, 121.359866d), new DPoint(25.41329d, 122.443582d), new DPoint(24.862708d, 122.288354d), new DPoint(24.461292d, 122.188319d), new DPoint(21.584761d, 120.968923d), new DPoint(21.830837d, 120.654445d)));

    /* JADX INFO: renamed from: a */
    public static DPoint m4633a(Context context, DPoint dPoint) {
        if (context == null) {
            return null;
        }
        return m4638b(dPoint);
    }

    /* JADX INFO: renamed from: b */
    private static DPoint m4638b(DPoint dPoint) {
        try {
            if (!C1079b.m4608a(dPoint.getLatitude(), dPoint.getLongitude())) {
                return dPoint;
            }
            double[] dArrM4777a = C1135a.m4777a(dPoint.getLongitude(), dPoint.getLatitude());
            return new DPoint(dArrM4777a[1], dArrM4777a[0]);
        } catch (Throwable th) {
            C1079b.m4607a(th, "OffsetUtil", "cover part2");
            return dPoint;
        }
    }

    /* JADX INFO: renamed from: b */
    public static DPoint m4637b(Context context, DPoint dPoint) {
        try {
            return !C1079b.m4608a(dPoint.getLatitude(), dPoint.getLongitude()) ? dPoint : m4633a(context, m4640c(dPoint.getLongitude(), dPoint.getLatitude()));
        } catch (Throwable th) {
            C1079b.m4607a(th, "OffsetUtil", "marbar2G");
            return dPoint;
        }
    }

    /* JADX INFO: renamed from: a */
    private static double m4631a(double d, double d2) {
        return (Math.cos(d2 / 100000.0d) * (d / 18000.0d)) + (Math.sin(d / 100000.0d) * (d2 / 9000.0d));
    }

    /* JADX INFO: renamed from: b */
    private static double m4636b(double d, double d2) {
        return (Math.sin(d2 / 100000.0d) * (d / 18000.0d)) + (Math.cos(d / 100000.0d) * (d2 / 9000.0d));
    }

    /* JADX INFO: renamed from: c */
    private static DPoint m4640c(double d, double d2) {
        double d3 = ((long) (d * 100000.0d)) % 36000000;
        double d4 = ((long) (d2 * 100000.0d)) % 36000000;
        double d5 = -m4631a(d3, d4);
        Double.isNaN(d3);
        double d6 = -m4636b(d3, d4);
        Double.isNaN(d4);
        double d7 = (int) (d5 + d3);
        double d8 = (int) (d6 + d4);
        double d9 = -m4631a(d7, d8);
        Double.isNaN(d3);
        double d10 = d9 + d3;
        double d11 = d3 > 0.0d ? 1 : -1;
        Double.isNaN(d11);
        double d12 = (int) (d10 + d11);
        double d13 = -m4636b(d12, d8);
        Double.isNaN(d4);
        double d14 = d13 + d4;
        double d15 = d4 <= 0.0d ? -1 : 1;
        Double.isNaN(d15);
        Double.isNaN(d12);
        double d16 = (int) (d14 + d15);
        Double.isNaN(d16);
        return new DPoint(d16 / 100000.0d, d12 / 100000.0d);
    }

    /* JADX INFO: renamed from: a */
    public static DPoint m4634a(DPoint dPoint) {
        if (dPoint != null) {
            try {
                if (C1079b.m4608a(dPoint.getLatitude(), dPoint.getLongitude())) {
                    return m4641c(dPoint);
                }
                if (!m4643e(dPoint.getLatitude(), dPoint.getLongitude())) {
                    return dPoint;
                }
                DPoint dPointM4641c = m4641c(dPoint);
                return m4644f(dPointM4641c.getLatitude(), dPointM4641c.getLongitude());
            } catch (Throwable th) {
                C1079b.m4607a(th, "OffsetUtil", "b2G");
            }
        }
        return dPoint;
    }

    /* JADX INFO: renamed from: a */
    private static double m4630a(double d) {
        return Math.sin(d * 3000.0d * (f4385a / 180.0d)) * 2.0E-5d;
    }

    /* JADX INFO: renamed from: b */
    private static double m4635b(double d) {
        return Math.cos(d * 3000.0d * (f4385a / 180.0d)) * 3.0E-6d;
    }

    /* JADX INFO: renamed from: d */
    private static DPoint m4642d(double d, double d2) {
        DPoint dPoint = new DPoint();
        double d3 = (d * d) + (d2 * d2);
        double dCos = (Math.cos(m4635b(d) + Math.atan2(d2, d)) * (m4630a(d2) + Math.sqrt(d3))) + 0.0065d;
        double dSin = (Math.sin(m4635b(d) + Math.atan2(d2, d)) * (m4630a(d2) + Math.sqrt(d3))) + 0.006d;
        dPoint.setLongitude(m4639c(dCos));
        dPoint.setLatitude(m4639c(dSin));
        return dPoint;
    }

    /* JADX INFO: renamed from: c */
    private static double m4639c(double d) {
        return new BigDecimal(d).setScale(8, 4).doubleValue();
    }

    /* JADX INFO: renamed from: c */
    private static DPoint m4641c(DPoint dPoint) {
        DPoint dPointM4632a = null;
        double longitude = 0.006401062d;
        double latitude = 0.0060424805d;
        for (int i = 0; i < 2; i++) {
            dPointM4632a = m4632a(dPoint.getLongitude(), dPoint.getLatitude(), longitude, latitude);
            longitude = dPoint.getLongitude() - dPointM4632a.getLongitude();
            latitude = dPoint.getLatitude() - dPointM4632a.getLatitude();
        }
        return dPointM4632a;
    }

    /* JADX INFO: renamed from: a */
    private static DPoint m4632a(double d, double d2, double d3, double d4) {
        DPoint dPoint = new DPoint();
        double d5 = d - d3;
        double d6 = d2 - d4;
        DPoint dPointM4642d = m4642d(d5, d6);
        dPoint.setLongitude(m4639c((d + d5) - dPointM4642d.getLongitude()));
        dPoint.setLatitude(m4639c((d2 + d6) - dPointM4642d.getLatitude()));
        return dPoint;
    }

    /* JADX INFO: renamed from: e */
    private static boolean m4643e(double d, double d2) {
        return C1079b.m4611a(new DPoint(d, d2), f4386b);
    }

    /* JADX INFO: renamed from: f */
    private static DPoint m4644f(double d, double d2) {
        DPoint dPointM4645g = m4645g(d, d2);
        return new DPoint((d * 2.0d) - dPointM4645g.getLatitude(), (d2 * 2.0d) - dPointM4645g.getLongitude());
    }

    /* JADX INFO: renamed from: g */
    private static DPoint m4645g(double d, double d2) {
        double d3 = d2 - 105.0d;
        double d4 = d - 35.0d;
        double dM4646h = m4646h(d3, d4);
        double dM4647i = m4647i(d3, d4);
        double d5 = (d / 180.0d) * f4385a;
        double dSin = Math.sin(d5);
        double d6 = 1.0d - ((0.006693421622965943d * dSin) * dSin);
        double dSqrt = Math.sqrt(d6);
        return new DPoint(d + ((dM4646h * 180.0d) / ((6335552.717000426d / (d6 * dSqrt)) * f4385a)), d2 + ((dM4647i * 180.0d) / (((6378245.0d / dSqrt) * Math.cos(d5)) * f4385a)));
    }

    /* JADX INFO: renamed from: h */
    private static double m4646h(double d, double d2) {
        double d3 = d * 2.0d;
        return (-100.0d) + d3 + (d2 * 3.0d) + (d2 * 0.2d * d2) + (0.1d * d * d2) + (Math.sqrt(Math.abs(d)) * 0.2d) + ((((Math.sin((d * 6.0d) * f4385a) * 20.0d) + (Math.sin(d3 * f4385a) * 20.0d)) * 2.0d) / 3.0d) + ((((Math.sin(f4385a * d2) * 20.0d) + (Math.sin((d2 / 3.0d) * f4385a) * 40.0d)) * 2.0d) / 3.0d) + ((((Math.sin((d2 / 12.0d) * f4385a) * 160.0d) + (Math.sin((d2 * f4385a) / 30.0d) * 320.0d)) * 2.0d) / 3.0d);
    }

    /* JADX INFO: renamed from: i */
    private static double m4647i(double d, double d2) {
        double d3 = d * 0.1d;
        return d + 300.0d + (d2 * 2.0d) + (d3 * d) + (d3 * d2) + (Math.sqrt(Math.abs(d)) * 0.1d) + ((((Math.sin((6.0d * d) * f4385a) * 20.0d) + (Math.sin((d * 2.0d) * f4385a) * 20.0d)) * 2.0d) / 3.0d) + ((((Math.sin(f4385a * d) * 20.0d) + (Math.sin((d / 3.0d) * f4385a) * 40.0d)) * 2.0d) / 3.0d) + ((((Math.sin((d / 12.0d) * f4385a) * 150.0d) + (Math.sin((d / 30.0d) * f4385a) * 300.0d)) * 2.0d) / 3.0d);
    }
}
