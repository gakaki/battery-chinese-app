package c.t.m.g;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class n3 {
    public static n3 e = new n3();
    public static final Comparator<double[]> f = new a();
    public final List<double[]> a = new ArrayList(32);
    public final List<double[]> b = new ArrayList(32);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f149c = 0;
    public int d = 4096;

    /* JADX INFO: compiled from: TML */
    public class a implements Comparator<double[]> {
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(double[] dArr, double[] dArr2) {
            return dArr.length - dArr2.length;
        }
    }

    public static n3 a() {
        return e;
    }

    public final synchronized void b() {
        while (this.f149c > this.d) {
            double[] dArrRemove = this.a.remove(0);
            this.b.remove(dArrRemove);
            this.f149c -= dArrRemove.length;
        }
    }

    public synchronized double[] a(int i) {
        for (int i2 = 0; i2 < this.b.size(); i2++) {
            double[] dArr = this.b.get(i2);
            if (dArr.length == i) {
                this.f149c -= dArr.length;
                this.b.remove(i2);
                this.a.remove(dArr);
                return dArr;
            }
        }
        return new double[i];
    }

    public synchronized void a(double[] dArr) {
        if (dArr != null) {
            if (dArr.length <= this.d) {
                Arrays.fill(dArr, 0.0d);
                this.a.add(dArr);
                int iBinarySearch = Collections.binarySearch(this.b, dArr, f);
                if (iBinarySearch < 0) {
                    iBinarySearch = (-iBinarySearch) - 1;
                }
                this.b.add(iBinarySearch, dArr);
                this.f149c += dArr.length;
                b();
            }
        }
    }
}
