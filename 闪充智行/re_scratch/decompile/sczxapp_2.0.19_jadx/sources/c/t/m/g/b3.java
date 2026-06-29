package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class b3 {
    public static void a(a3 a3Var, a3 a3Var2, a3 a3Var3) {
        int i = a3Var.b;
        int i2 = a3Var2.b;
        if (i == i2) {
            int i3 = a3Var.f74c;
            int i4 = a3Var2.f74c;
            if (i3 == i4 && i2 == a3Var3.b && i4 == a3Var3.f74c) {
                for (int i5 = 0; i5 < a3Var.b; i5++) {
                    for (int i6 = 0; i6 < a3Var.f74c; i6++) {
                        a3Var.a[i5][i6] = a3Var2.a[i5][i6] * a3Var3.a[i5][i6];
                    }
                }
                return;
            }
        }
        a();
        throw null;
    }

    public static void b(a3 a3Var, a3 a3Var2, a3 a3Var3) {
        if (a3Var == a3Var2 || a3Var == a3Var3) {
            throw new IllegalArgumentException("resMatrix cannot be mA,mB.");
        }
        if (a3Var.b != a3Var2.b || a3Var.f74c != a3Var3.f74c || a3Var2.f74c != a3Var3.b) {
            a();
            throw null;
        }
        for (int i = 0; i < a3Var.b; i++) {
            for (int i2 = 0; i2 < a3Var.f74c; i2++) {
                double d = 0.0d;
                for (int i3 = 0; i3 < a3Var2.f74c; i3++) {
                    d += a3Var2.a[i][i3] * a3Var3.a[i3][i2];
                }
                a3Var.a[i][i2] = d;
            }
        }
    }

    public static void a(a3 a3Var, double[][] dArr) {
        a(a3Var.a, dArr);
    }

    public static void a(double[][] dArr, double[][] dArr2) {
        if (dArr.length == dArr2.length && (dArr.length == 0 || dArr[0].length == dArr2[0].length)) {
            for (int i = 0; i < dArr.length; i++) {
                double[] dArr3 = dArr2[i];
                System.arraycopy(dArr3, 0, dArr[i], 0, dArr3.length);
            }
            return;
        }
        a();
        throw null;
    }

    public static void a() {
        throw new IllegalArgumentException("Illegal matrix dimensions.");
    }
}
