package c.t.m.g;

import java.io.Serializable;
import java.lang.reflect.Array;
import java.util.Arrays;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class a3 implements Cloneable, Serializable {
    public double[][] a;
    public int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f74c;

    public a3(int i, int i2) {
        this.b = i;
        this.f74c = i2;
        this.a = (double[][]) Array.newInstance((Class<?>) Double.TYPE, i, i2);
    }

    public a3 a() {
        a3 a3Var = new a3(this.b, this.f74c);
        double[][] dArrB = a3Var.b();
        for (int i = 0; i < this.b; i++) {
            for (int i2 = 0; i2 < this.f74c; i2++) {
                dArrB[i][i2] = this.a[i][i2];
            }
        }
        return a3Var;
    }

    public double[][] b() {
        return this.a;
    }

    public int c() {
        return this.f74c;
    }

    public Object clone() {
        return a();
    }

    public int d() {
        return this.b;
    }

    public a3 b(double d) {
        for (int i = 0; i < this.b; i++) {
            for (int i2 = 0; i2 < this.f74c; i2++) {
                double[] dArr = this.a[i];
                dArr[i2] = dArr[i2] * d;
            }
        }
        return this;
    }

    public double a(int i, int i2) {
        return this.a[i][i2];
    }

    public void a(int i, int i2, double d) {
        this.a[i][i2] = d;
    }

    public void a(double d) {
        int i = 0;
        while (true) {
            double[][] dArr = this.a;
            if (i >= dArr.length) {
                return;
            }
            Arrays.fill(dArr[i], d);
            i++;
        }
    }
}
