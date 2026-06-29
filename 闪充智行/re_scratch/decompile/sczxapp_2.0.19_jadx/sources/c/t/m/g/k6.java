package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class k6 {
    public float b;
    public double g;
    public double j;
    public double d = -1.0d;
    public double e = -1.0d;
    public double f = -1.0d;
    public float a = -1.0f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f134c = -1;
    public double h = 0.0d;
    public double i = 0.0d;

    public double a() {
        return this.d;
    }

    public double b() {
        return this.e;
    }

    public void c() {
        this.f = -1.0d;
        this.a = -1.0f;
        this.f134c = -1L;
        this.h = 0.0d;
        this.i = 0.0d;
    }

    public void a(double d, double d2, double d3, long j) {
        double d4;
        double d5;
        double d6;
        double d7;
        double d8;
        double d9 = d3 < 1.0d ? 1.0d : d3;
        if (f8.d()) {
            f8.b("a", "lat_me:" + d + ",lng_me:" + d2 + ",accuracy:" + d9 + ",time:" + j + ",lat:" + this.d + ",lng:" + this.e);
        }
        if (j - this.f134c >= 20000) {
            if (f8.d()) {
                f8.b("a", "Time:" + j + ",last_time:" + this.f134c);
            }
            c();
        }
        this.a = (float) (Math.abs(d - this.d) * 1000000.0d);
        this.b = (float) (Math.abs(d2 - this.e) * 1000000.0d);
        if (f8.d()) {
            f8.b("a", "Q:" + this.a + ",QLng:" + this.b);
        }
        double d10 = this.f;
        if (d10 < 0.0d) {
            this.f134c = j;
            this.d = d;
            this.e = d2;
            this.f = d9 * d9;
            return;
        }
        long j2 = j - this.f134c;
        if (j2 < 1000) {
            j2 = 1000;
        }
        if (j2 > 0) {
            double d11 = j2;
            this.f = d10 + d11;
            this.g += d11;
        }
        double d12 = this.f;
        double d13 = d9 * d9;
        double d14 = d9;
        double d15 = d12 / ((d12 + d13) + ((double) (this.a * 5.0f)));
        double d16 = this.g;
        double d17 = d16 / ((d16 + d13) + ((double) (this.b * 5.0f)));
        if (f8.d()) {
            d4 = 1.0d;
            f8.b("a", "K:" + d15 + ",KLng:" + d17);
        } else {
            d4 = 1.0d;
        }
        if (d15 < 0.4d || d17 < 0.4d) {
            d5 = d15;
            d6 = d17;
            double d18 = this.h;
            if ((d18 > 0.0d && d - this.d > 0.0d) || (d18 < 0.0d && d - this.d < 0.0d)) {
                this.d += d18 * (j2 / 1000);
            }
            double d19 = this.i;
            if ((d19 > 0.0d && d2 - this.e > 0.0d) || (d19 < 0.0d && d2 - this.e < 0.0d)) {
                this.e += d19 * (j2 / 1000);
            }
            double d20 = j2;
            this.f -= d20;
            this.g -= d20;
        } else {
            double d21 = this.d;
            d6 = d17;
            double d22 = this.h;
            if ((d22 > 0.0d && d - d21 > 0.0d) || (d22 < 0.0d && d - d21 < 0.0d)) {
                this.d = ((j2 / 1000) * d22) + d21;
            }
            double d23 = this.d;
            this.d = d23 + ((d - d23) * d15);
            if (f8.d()) {
                d5 = d15;
                f8.b("a", "lat:" + this.d + ",tmp:" + d21 + ",timeInc:" + j2);
            } else {
                d5 = d15;
            }
            double d24 = this.d - d21;
            double d25 = j2 / 1000;
            this.h = d24 / d25;
            double d26 = this.e;
            double d27 = this.i;
            if ((d27 > 0.0d && d2 - d26 > 0.0d) || (d27 < 0.0d && d2 - d26 < 0.0d)) {
                this.e = (d27 * d25) + d26;
            }
            double d28 = this.e;
            this.e = d28 + ((d2 - d28) * d6);
            if (f8.d()) {
                f8.b("a", "lng:" + this.e + ",tmp:" + d26 + ",timeInc:" + j2);
            }
            this.i = (this.e - d26) / d25;
            this.f = (d4 - d5) * this.f;
            this.g = (d4 - d6) * this.g;
            this.f134c = j;
            if (f8.d()) {
                f8.b("a", "last_metres_per_second:" + this.h + ",last_metres_per_second_lng:" + this.i);
            }
        }
        if (f8.d()) {
            f8.b("a", "variance:" + this.f + ",vaLng:" + this.g);
        }
        if (d14 != 30.0d || d5 < 0.5d || d6 < 0.5d) {
            d7 = d2;
            d8 = d13;
        } else {
            this.d = d;
            d7 = d2;
            this.e = d7;
            this.h = 0.0d;
            this.i = 0.0d;
            this.f134c = j;
            d8 = d13;
            this.f = d8;
        }
        if (this.j > 100.0d && d14 <= 30.0d) {
            this.d = d;
            this.e = d7;
            this.h = 0.0d;
            this.i = 0.0d;
            this.f134c = j;
            this.f = d8;
        }
        this.j = d14;
    }
}
