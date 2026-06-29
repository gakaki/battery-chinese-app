package c.t.m.g;

import java.util.Locale;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class a0 {
    public long b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public double f72c;
    public p3 e;
    public o3 f;
    public o3 g;
    public boolean a = true;
    public long d = -1;

    public a0(int i) {
        try {
            this.e = new p3(i);
            this.f = new o3(i);
            this.g = new o3(i);
            c();
        } catch (Exception unused) {
        }
    }

    public long a() {
        return this.d;
    }

    public boolean b() {
        return this.a;
    }

    public void c() {
        try {
            this.a = true;
            this.b = 0L;
            this.f72c = -1.0d;
            this.e.a();
            this.f.a();
            this.g.a();
            this.d = -1L;
        } catch (Exception unused) {
        }
    }

    public void a(long j, double d) {
        this.b = j;
        this.f72c = d;
    }

    public void a(long j, int i, double d) {
        try {
            this.e.a(i);
            this.f.a(d);
            this.g.a(j - this.b < 2500 ? this.f72c : -1.0d);
            int iB = this.e.b();
            for (int i2 = 0; i2 < this.e.c(); i2++) {
                int iC = this.e.c(i2);
                double dB = this.f.b(i2);
                double dB2 = this.g.b(i2);
                if (dB2 > 4.2d && dB > 0.9d && (iC == 1 || iC == 2)) {
                    iB--;
                }
                if (dB2 >= 0.0d && dB2 < 0.1d && dB > 0.9d && iC == 2) {
                    iB--;
                }
            }
            boolean z = iB > this.e.b() / 3;
            if (u4.a()) {
                u4.a("ArAvailableChecker", String.format(Locale.ENGLISH, "checkArAvailable,%d,%d,%.4f,%d,%.2f,%d", Long.valueOf(j), Integer.valueOf(i), Double.valueOf(d), Long.valueOf(this.b), Double.valueOf(this.f72c), Integer.valueOf(iB)));
            }
            if (!z) {
                u4.d("AR", "available,false," + (this.e.b() - iB));
                this.d = j;
            }
            if (this.a != z) {
                this.a = z;
            }
        } catch (Exception unused) {
        }
    }
}
