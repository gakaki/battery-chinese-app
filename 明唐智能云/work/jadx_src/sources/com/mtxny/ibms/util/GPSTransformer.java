package com.mtxny.ibms.util;

/* JADX INFO: loaded from: classes2.dex */
public class GPSTransformer {
    public static double a = 6378245.0d;
    public static double ee = 0.006693421622965943d;
    public static double pi = 3.141592653589793d;
    public static double x_pi = 52.35987755982988d;

    public static class GPSPoint {
        public double lat;
        public double lng;
    }

    public static GPSPoint gcj02tobd09(GPSPoint gPSPoint) {
        double dSqrt = Math.sqrt((gPSPoint.lng * gPSPoint.lng) + (gPSPoint.lat * gPSPoint.lat)) + (Math.sin(gPSPoint.lat * x_pi) * 2.0E-5d);
        double dAtan2 = Math.atan2(gPSPoint.lat, gPSPoint.lng) + (Math.cos(gPSPoint.lng * x_pi) * 3.0E-6d);
        GPSPoint gPSPoint2 = new GPSPoint();
        gPSPoint2.lng = (Math.cos(dAtan2) * dSqrt) + 0.0065d;
        gPSPoint2.lat = (dSqrt * Math.sin(dAtan2)) + 0.006d;
        return gPSPoint2;
    }

    public static GPSPoint bd09togcj02(GPSPoint gPSPoint) {
        double d = gPSPoint.lng - 0.0065d;
        double d2 = gPSPoint.lat - 0.006d;
        double dSqrt = Math.sqrt((d * d) + (d2 * d2)) - (Math.sin(x_pi * d2) * 2.0E-5d);
        double dAtan2 = Math.atan2(d2, d) - (Math.cos(d * x_pi) * 3.0E-6d);
        GPSPoint gPSPoint2 = new GPSPoint();
        gPSPoint2.lng = Math.cos(dAtan2) * dSqrt;
        gPSPoint2.lat = dSqrt * Math.sin(dAtan2);
        return gPSPoint2;
    }

    public static GPSPoint wgs84togcj02(GPSPoint gPSPoint) {
        if (OutOfChina(gPSPoint).booleanValue()) {
            return gPSPoint;
        }
        double dTransformlat = transformlat(gPSPoint.lng - 105.0d, gPSPoint.lat - 35.0d);
        double dTransformlng = transformlng(gPSPoint.lng - 105.0d, gPSPoint.lat - 35.0d);
        double d = (gPSPoint.lat / 180.0d) * pi;
        double dSin = Math.sin(d);
        double d2 = 1.0d - ((ee * dSin) * dSin);
        double dSqrt = Math.sqrt(d2);
        double d3 = a;
        double d4 = (dTransformlat * 180.0d) / ((((1.0d - ee) * d3) / (d2 * dSqrt)) * pi);
        double dCos = (dTransformlng * 180.0d) / (((d3 / dSqrt) * Math.cos(d)) * pi);
        GPSPoint gPSPoint2 = new GPSPoint();
        gPSPoint2.lat = gPSPoint.lat + d4;
        gPSPoint2.lng = gPSPoint.lng + dCos;
        return gPSPoint2;
    }

    public static GPSPoint gcj02towgs84(GPSPoint gPSPoint) {
        if (OutOfChina(gPSPoint).booleanValue()) {
            return gPSPoint;
        }
        double dTransformlat = transformlat(gPSPoint.lng - 105.0d, gPSPoint.lat - 35.0d);
        double dTransformlng = transformlng(gPSPoint.lng - 105.0d, gPSPoint.lat - 35.0d);
        double d = (gPSPoint.lat / 180.0d) * pi;
        double dSin = Math.sin(d);
        double d2 = 1.0d - ((ee * dSin) * dSin);
        double dSqrt = Math.sqrt(d2);
        double d3 = a;
        double d4 = (dTransformlat * 180.0d) / ((((1.0d - ee) * d3) / (d2 * dSqrt)) * pi);
        double dCos = (dTransformlng * 180.0d) / (((d3 / dSqrt) * Math.cos(d)) * pi);
        GPSPoint gPSPoint2 = new GPSPoint();
        double d5 = gPSPoint.lat + d4;
        double d6 = gPSPoint.lng + dCos;
        gPSPoint2.lat = (gPSPoint.lat * 2.0d) - d5;
        gPSPoint2.lng = (gPSPoint.lng * 2.0d) - d6;
        return gPSPoint2;
    }

    public static GPSPoint bd09towgs84(GPSPoint gPSPoint) {
        return gcj02towgs84(bd09togcj02(gPSPoint));
    }

    public static GPSPoint wgs84tobd09(GPSPoint gPSPoint) {
        return gcj02tobd09(wgs84togcj02(gPSPoint));
    }

    private static Boolean OutOfChina(GPSPoint gPSPoint) {
        if (gPSPoint.lng < 72.004d || gPSPoint.lng > 137.8347d || gPSPoint.lat < 0.8293d || gPSPoint.lat > 55.8271d) {
            return true;
        }
        return false;
    }

    private static double transformlat(double d, double d2) {
        double d3 = d * 2.0d;
        return (-100.0d) + d3 + (d2 * 3.0d) + (d2 * 0.2d * d2) + (0.1d * d * d2) + (Math.sqrt(Math.abs(d)) * 0.2d) + ((((Math.sin((d * 6.0d) * pi) * 20.0d) + (Math.sin(d3 * pi) * 20.0d)) * 2.0d) / 3.0d) + ((((Math.sin(pi * d2) * 20.0d) + (Math.sin((d2 / 3.0d) * pi) * 40.0d)) * 2.0d) / 3.0d) + ((((Math.sin((d2 / 12.0d) * pi) * 160.0d) + (Math.sin((d2 * pi) / 30.0d) * 320.0d)) * 2.0d) / 3.0d);
    }

    private static double transformlng(double d, double d2) {
        double d3 = d * 0.1d;
        return d + 300.0d + (d2 * 2.0d) + (d3 * d) + (d3 * d2) + (Math.sqrt(Math.abs(d)) * 0.1d) + ((((Math.sin((6.0d * d) * pi) * 20.0d) + (Math.sin((d * 2.0d) * pi) * 20.0d)) * 2.0d) / 3.0d) + ((((Math.sin(pi * d) * 20.0d) + (Math.sin((d / 3.0d) * pi) * 40.0d)) * 2.0d) / 3.0d) + ((((Math.sin((d / 12.0d) * pi) * 150.0d) + (Math.sin((d / 30.0d) * pi) * 300.0d)) * 2.0d) / 3.0d);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:23:0x0049  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static com.mtxny.ibms.util.GPSTransformer.GPSPoint transform(com.mtxny.ibms.util.GPSTransformer.GPSPoint r6, java.lang.String r7) {
        /*
            int r0 = r7.hashCode()
            r1 = 5
            r2 = 4
            r3 = 3
            r4 = 2
            r5 = 1
            switch(r0) {
                case -1293563264: goto L3f;
                case -1292646760: goto L35;
                case 89468676: goto L2b;
                case 89514968: goto L21;
                case 1622319060: goto L17;
                case 1623281856: goto Ld;
                default: goto Lc;
            }
        Lc:
            goto L49
        Ld:
            java.lang.String r0 = "火星转百度"
            boolean r7 = r7.equals(r0)
            if (r7 == 0) goto L49
            r7 = 4
            goto L4a
        L17:
            java.lang.String r0 = "火星转84"
            boolean r7 = r7.equals(r0)
            if (r7 == 0) goto L49
            r7 = 2
            goto L4a
        L21:
            java.lang.String r0 = "84转百度"
            boolean r7 = r7.equals(r0)
            if (r7 == 0) goto L49
            r7 = 5
            goto L4a
        L2b:
            java.lang.String r0 = "84转火星"
            boolean r7 = r7.equals(r0)
            if (r7 == 0) goto L49
            r7 = 3
            goto L4a
        L35:
            java.lang.String r0 = "百度转火星"
            boolean r7 = r7.equals(r0)
            if (r7 == 0) goto L49
            r7 = 0
            goto L4a
        L3f:
            java.lang.String r0 = "百度转84"
            boolean r7 = r7.equals(r0)
            if (r7 == 0) goto L49
            r7 = 1
            goto L4a
        L49:
            r7 = -1
        L4a:
            if (r7 == 0) goto L70
            if (r7 == r5) goto L6b
            if (r7 == r4) goto L66
            if (r7 == r3) goto L61
            if (r7 == r2) goto L5c
            if (r7 == r1) goto L57
            return r6
        L57:
            com.mtxny.ibms.util.GPSTransformer$GPSPoint r6 = wgs84tobd09(r6)
            return r6
        L5c:
            com.mtxny.ibms.util.GPSTransformer$GPSPoint r6 = gcj02tobd09(r6)
            return r6
        L61:
            com.mtxny.ibms.util.GPSTransformer$GPSPoint r6 = wgs84togcj02(r6)
            return r6
        L66:
            com.mtxny.ibms.util.GPSTransformer$GPSPoint r6 = gcj02towgs84(r6)
            return r6
        L6b:
            com.mtxny.ibms.util.GPSTransformer$GPSPoint r6 = bd09towgs84(r6)
            return r6
        L70:
            com.mtxny.ibms.util.GPSTransformer$GPSPoint r6 = bd09togcj02(r6)
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mtxny.ibms.util.GPSTransformer.transform(com.mtxny.ibms.util.GPSTransformer$GPSPoint, java.lang.String):com.mtxny.ibms.util.GPSTransformer$GPSPoint");
    }
}
