package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.if */
/* JADX INFO: compiled from: AESMD5Util.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0714if {

    /* JADX INFO: renamed from: a */
    private static int f1452a = 6;

    /* JADX INFO: renamed from: a */
    private static byte[] m2387a() {
        try {
            return m2388a("16,99,86,77,511,98,86,97,511,99,86,77,511,18,48,97,511,99,86,77,511,58,601,77,511,58,48,77,511,58,86,87,511,18,48,97,511,58,86,87,511,18,48,97,511,98,48,87,511,98,48,97,511,99,86,77,511,58,221,77,511,98,601,87");
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMU", "grk");
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    private static byte[] m2390b() {
        try {
            return m2388a("16,18,86,97,511,18,48,97,511,18,86,97,511,58,86,77,511,18,86,97,511,58,48,77,511,18,86,97,511,58,601,77,511,18,86,97,511,58,221,77,511,18,86,97,511,58,86,87,511,18,86,97,511,58,48,87,511,18,86,97,511,58,601,87");
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMU", "giv");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m2388a(String str) {
        try {
            String[] strArrSplit = new StringBuffer(str).reverse().toString().split(",");
            int length = strArrSplit.length;
            byte[] bArr = new byte[length];
            for (int i = 0; i < length; i++) {
                bArr[i] = Byte.parseByte(strArrSplit[i]);
            }
            String[] strArrSplit2 = new StringBuffer(new String(C0747jl.m2821a(new String(bArr)), "UTF-8")).reverse().toString().split(",");
            byte[] bArr2 = new byte[strArrSplit2.length];
            for (int i2 = 0; i2 < strArrSplit2.length; i2++) {
                bArr2[i2] = Byte.parseByte(strArrSplit2[i2]);
            }
            return bArr2;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMU", "rcs");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m2389a(byte[] bArr) {
        try {
            return C0721im.m2570b(m2387a(), bArr, m2390b());
        } catch (Throwable unused) {
            return new byte[0];
        }
    }

    /* JADX INFO: renamed from: b */
    public static byte[] m2391b(byte[] bArr) {
        try {
            return C0721im.m2567a(m2387a(), bArr, m2390b());
        } catch (Exception unused) {
            return new byte[0];
        }
    }
}
