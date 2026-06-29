package c.t.m.g;

import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class y extends w {
    public z b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public double[] f208c = new double[3];
    public ArrayList<w> a = new ArrayList<>();

    public y() {
        z zVar = new z();
        this.b = zVar;
        this.a.add(zVar);
    }

    @Override // c.t.m.g.w
    public void a() {
        for (int i = 0; i < this.a.size(); i++) {
            this.a.get(i).a();
        }
    }

    @Override // c.t.m.g.w
    public String b() {
        StringBuilder sb = new StringBuilder(this.a.get(0).b());
        for (int i = 1; i < this.a.size(); i++) {
            sb.append('_');
            sb.append(this.a.get(i).b());
        }
        return sb.toString();
    }

    @Override // c.t.m.g.w
    public void c() {
        for (int i = 0; i < this.a.size(); i++) {
            this.a.get(i).c();
        }
    }

    @Override // c.t.m.g.w
    public void d() {
        for (int i = 0; i < this.a.size(); i++) {
            this.a.get(i).d();
        }
    }

    @Override // c.t.m.g.w
    public double[] a(double[] dArr) {
        Arrays.fill(this.f208c, 0.0d);
        double[] dArrA = this.b.a(dArr);
        u4.a("ArAlgoProxy", "pObserver SVM," + r3.a(dArrA, 4, false));
        double[] dArr2 = this.f208c;
        System.arraycopy(dArrA, 0, dArr2, 0, dArr2.length);
        return this.f208c;
    }

    @Override // c.t.m.g.w
    public double[] a(double[][] dArr) {
        return c0.b(dArr);
    }
}
