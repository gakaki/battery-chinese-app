package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public final class j4 {
    public static double[] a;
    public static double[] b;

    public static void a(double[] dArr, double[] dArr2) {
        int length = dArr.length;
        if (length != dArr2.length) {
            throw new IllegalArgumentException("Mismatched lengths");
        }
        int iNumberOfLeadingZeros = 31 - Integer.numberOfLeadingZeros(length);
        if ((1 << iNumberOfLeadingZeros) != length) {
            throw new IllegalArgumentException("Length is not a power of 2");
        }
        double[] dArr3 = a;
        if (dArr3 == null || dArr3.length != length / 2) {
            int i = length / 2;
            b = new double[i];
            a = new double[i];
            for (int i2 = 0; i2 < i; i2++) {
                double d = (((double) i2) * 6.283185307179586d) / ((double) length);
                b[i2] = Math.cos(d);
                a[i2] = Math.sin(d);
            }
        }
        for (int i3 = 0; i3 < length; i3++) {
            int iReverse = Integer.reverse(i3) >>> (32 - iNumberOfLeadingZeros);
            if (iReverse > i3) {
                double d2 = dArr[i3];
                dArr[i3] = dArr[iReverse];
                dArr[iReverse] = d2;
                double d3 = dArr2[i3];
                dArr2[i3] = dArr2[iReverse];
                dArr2[iReverse] = d3;
            }
        }
        for (int i4 = 2; i4 <= length; i4 *= 2) {
            int i5 = i4 / 2;
            int i6 = length / i4;
            for (int i7 = 0; i7 < length; i7 += i4) {
                int i8 = i7;
                int i9 = 0;
                while (i8 < i7 + i5) {
                    int i10 = i8 + i5;
                    double d4 = dArr[i10];
                    double d5 = b[i9];
                    double d6 = dArr2[i10];
                    double d7 = a[i9];
                    double d8 = (d4 * d5) + (d6 * d7);
                    double d9 = ((-d4) * d7) + (d6 * d5);
                    dArr[i10] = dArr[i8] - d8;
                    dArr2[i10] = dArr2[i8] - d9;
                    dArr[i8] = dArr[i8] + d8;
                    dArr2[i8] = dArr2[i8] + d9;
                    i8++;
                    i9 += i6;
                }
            }
            if (i4 == length) {
                return;
            }
        }
    }
}
