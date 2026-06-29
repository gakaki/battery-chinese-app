package c.t.m.g;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class p5 extends y1 {
    public static volatile p5 j;
    public static SimpleDateFormat k = c4.b("HHmmss");
    public Date e = new Date();
    public int f = 0;
    public int g = 0;
    public long h = 0;
    public int i = 0;

    public static p5 j() {
        if (j == null) {
            synchronized (p5.class) {
                if (j == null) {
                    j = new p5();
                }
            }
        }
        return j;
    }

    public void a(String str, int i, int i2, double d, double d2, double d3, double d4, double d5, double d6, long j2) {
        try {
            if (i()) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                long j3 = (jCurrentTimeMillis - this.h) / 1000;
                this.e.setTime(jCurrentTimeMillis);
                StringBuilder sb = new StringBuilder();
                sb.append(k.format(this.e));
                sb.append(",gnss,");
                sb.append(String.format(Locale.ENGLISH, "%d,%d,%s,%d,%.6f,%.6f,%.2f,%.2f,%.2f,%.2f,%d", Integer.valueOf(i2), Long.valueOf(jCurrentTimeMillis), str, Integer.valueOf(i), Double.valueOf(d), Double.valueOf(d2), Double.valueOf(d3), Double.valueOf(d4), Double.valueOf(d5), Double.valueOf(d6), Long.valueOf(j2)));
                sb.append(com.alipay.sdk.m.w.a.p);
                sb.append(String.format(Locale.ENGLISH, "%d,%d,%d", Long.valueOf(j3), Integer.valueOf(this.f), Integer.valueOf(this.g)));
                sb.append("&0,0,0,0&0,-1,-1.00&0,0,-1.00&");
                sb.append(this.i);
                v1.a().a(h().m(), sb.toString());
            }
        } catch (Throwable th) {
            if (e2.a()) {
                e2.a(a(), "onLocationChanged error.", th);
            }
        }
    }

    @Override // c.t.m.g.y1
    public z1 g() {
        return new o5();
    }

    public void a(int i, int i2) {
        this.f = i;
        this.g = i2;
        this.h = System.currentTimeMillis();
    }

    public void a(int i) {
        this.i = i;
    }
}
