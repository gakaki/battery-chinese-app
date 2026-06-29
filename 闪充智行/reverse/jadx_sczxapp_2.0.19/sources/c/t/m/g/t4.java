package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class t4 {
    public static double a(double d) {
        return (d * 3.141592653589793d) / 180.0d;
    }

    public static double a(double d, double d2, double d3, double d4) {
        double dA = a(d);
        double dA2 = a(d3);
        return Math.round((((Math.asin(Math.sqrt(Math.pow(Math.sin((dA - dA2) / 2.0d), 2.0d) + ((Math.cos(dA) * Math.cos(dA2)) * Math.pow(Math.sin((a(d2) - a(d4)) / 2.0d), 2.0d)))) * 2.0d) * 6378.137d) * 1000.0d) * 1000.0d) / 1000.0d;
    }
}
