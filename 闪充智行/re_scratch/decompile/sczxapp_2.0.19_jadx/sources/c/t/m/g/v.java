package c.t.m.g;

import io.dcloud.WebAppActivity;
import java.util.Arrays;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class v {
    public a3 f;
    public a3 g;
    public a3 h;
    public a3 i;
    public a3 j;
    public a3 k;
    public double l;
    public volatile double d = -1.0d;
    public volatile long e = 0;
    public double[] m = new double[7];
    public boolean n = true;
    public boolean o = true;
    public double[] p = new double[3];
    public b0 b = new b0();
    public w a = new y();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public a0 f191c = new a0(15);

    public v() {
        int i = t.a;
        this.l = 1.0d / ((double) i);
        a3 a3Var = new a3(i, i);
        this.f = a3Var;
        b3.a(a3Var, t.e);
        this.g = new a3(t.a, 1);
        this.k = new a3(t.a, 1);
        this.h = new a3(t.a, 1);
        this.i = new a3(t.a, 1);
        this.j = new a3(t.a, 1);
        this.g.a(this.l);
        this.h.a(this.l);
        this.i.a(this.l);
        this.j.a(this.l);
        c();
    }

    public void a(long j, double d) {
        this.e = j;
        this.d = d;
        this.f191c.a(j, d);
    }

    public double[] b(long j, double[][] dArr) {
        double[] dArr2;
        boolean z;
        int i = 1;
        while (true) {
            try {
                dArr2 = dArr[3];
                if (i >= dArr2.length) {
                    z = true;
                    break;
                }
                if (dArr2[i] != dArr2[i - 1]) {
                    z = false;
                    break;
                }
                i++;
            } catch (Throwable th) {
                n0.a("ArStrategy", "classify error.", th);
                this.m[0] = 1.0d;
                u.l[0] = 1.0d;
                if (this.o) {
                    u4.d("ar", n0.a(th));
                    this.o = true;
                }
                return this.m;
            }
        }
        double dB = w4.b(dArr2);
        if (!z && Math.abs(dB) >= 1.0E-10d) {
            this.n = true;
            if (w4.a(dArr[3], dB) < 0.06d) {
                n0.a("ArStrategy", "detect still.");
                e();
                this.h.a(0.0d);
                this.h.a(0, 0, 1.0d);
                return a();
            }
            if (this.b.a(dArr)) {
                n0.a("ArStrategy", "detect tilting.");
                e();
                this.m[6] = 1.0d;
                u.l[6] = 1.0d;
                return this.m;
            }
            double[] dArrA = this.a.a(dArr);
            n0.a("DATA_AR", "#DATA,AR," + System.currentTimeMillis() + ",FEA," + r3.a(dArrA, 4, false));
            return a(dArrA);
        }
        this.m[0] = 1.0d;
        u.l[0] = 1.0d;
        if (this.n) {
            this.n = false;
            u4.d("ar", "acc exp");
        }
        return this.m;
    }

    public void c() {
        n0.a("ArStrategy", "init start[" + this.a.b() + ", f=" + t.f181c + ", t=" + String.format("%.2f", Float.valueOf(128.0f / t.f181c)) + ",size=128,numClass=" + t.a + ",SVM feaLen=141,LR feaLen=141]");
        this.a.c();
        n0.a("ArStrategy", "init finished.");
        this.f191c.c();
    }

    public void d() {
        n0.a("ArStrategy", "reset().");
        e();
        this.g.a(this.l);
    }

    public final void e() {
        n0.a("ArStrategy", "resetAlgo().");
        this.a.d();
    }

    public double[] a(long j, double[][] dArr) {
        Arrays.fill(this.m, 0.0d);
        Arrays.fill(u.l, 0.0d);
        if (!this.f191c.b()) {
            if (t.i) {
                long jA = this.f191c.a();
                if (jA != -1 && j - jA > 60000) {
                    this.f191c.c();
                }
                double[] dArr2 = this.m;
                dArr2[0] = 1.0d;
                u.l[0] = 1.0d;
                return dArr2;
            }
            this.f191c.c();
        }
        double[] dArrB = b(j, dArr);
        int iA = w4.a(u.l);
        this.f191c.a(j, iA, u.l[iA]);
        return dArrB;
    }

    public final double[] a(double[] dArr) {
        double[] dArrA = this.a.a(dArr);
        for (int i = 0; i < dArrA.length; i++) {
            this.h.a(i, 0, dArrA[i]);
        }
        return a();
    }

    public final double[] a() {
        char c2 = 1;
        char c3 = 0;
        boolean z = System.currentTimeMillis() - this.e <= WebAppActivity.SPLASH_SECOND && this.d > 2.5d && this.d < 1000.0d;
        double d = this.d == 0.0d ? 1.0E-5d : this.d;
        a(this.f, this.l);
        a(this.g, this.l);
        a(this.h, this.l);
        a(this.i, this.l);
        a(this.j, this.l);
        Arrays.fill(this.p, this.l);
        a(this.h);
        b3.b(this.k, this.f, this.g);
        b3.a(this.g, this.k, this.h);
        a(this.g);
        b3.b(this.k, this.f, this.i);
        b3.a(this.i, this.k, this.h);
        a(this.i);
        a(u.l, this.g);
        if (z) {
            double dLog = Math.log(d);
            double dSqrt = Math.sqrt(6.283185307179586d);
            int i = 0;
            while (i < 3) {
                double[] dArr = t.f[i];
                double d2 = dLog - dArr[c2];
                double[] dArr2 = this.p;
                double d3 = dArr[c3];
                double d4 = dArr[2];
                dArr2[i] = (((d3 * Math.exp(((-d2) * d2) / ((2.0d * d4) * d4))) / t.f[i][2]) / dSqrt) / d;
                i++;
                c2 = 1;
                c3 = 0;
            }
            double d5 = w4.d(this.p);
            for (int i2 = 0; i2 < 3; i2++) {
                double[] dArr3 = this.p;
                double d6 = dArr3[i2] / d5;
                dArr3[i2] = d6;
                this.j.a(i2, 0, d6);
            }
            a3 a3Var = this.i;
            b3.a(a3Var, a3Var, this.j);
            a(this.i);
        }
        a(this.m, this.i);
        return this.m;
    }

    public final void a(double[] dArr, a3 a3Var) {
        int i = 0;
        while (i < a3Var.d()) {
            int i2 = i + 1;
            dArr[i2] = a3Var.a(i, 0);
            i = i2;
        }
    }

    public final void a(a3 a3Var) {
        double dA = 0.0d;
        for (int i = 0; i < a3Var.d(); i++) {
            dA += a3Var.a(i, 0);
        }
        a3Var.b(1.0d / dA);
    }

    public final void a(a3 a3Var, double d) {
        if (Double.isNaN(a3Var.a(0, 0)) || Double.isNaN(a3Var.a(a3Var.d() - 1, a3Var.c() - 1))) {
            a3Var.a(d);
        }
    }

    public void b() {
        n0.a("ArStrategy", "destroy().");
        this.a.a();
        this.f191c.c();
        this.e = 0L;
        this.d = -1.0d;
    }
}
