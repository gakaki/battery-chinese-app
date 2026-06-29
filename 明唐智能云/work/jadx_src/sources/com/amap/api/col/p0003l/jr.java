package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: RootTUploadData.java */
/* JADX INFO: loaded from: classes.dex */
public final class jr extends ld {
    public static int a(lc lcVar, int i, int i2, int i3) {
        lcVar.b(3);
        c(lcVar, i3);
        b(lcVar, i2);
        a(lcVar, i);
        return a(lcVar);
    }

    private static void a(lc lcVar, int i) {
        lcVar.b(0, i);
    }

    public static int a(lc lcVar, byte[] bArr) {
        lcVar.a(1, bArr.length, 1);
        for (int length = bArr.length - 1; length >= 0; length--) {
            lcVar.a(bArr[length]);
        }
        return lcVar.a();
    }

    private static void b(lc lcVar, int i) {
        lcVar.b(1, i);
    }

    public static int b(lc lcVar, byte[] bArr) {
        lcVar.a(1, bArr.length, 1);
        for (int length = bArr.length - 1; length >= 0; length--) {
            lcVar.a(bArr[length]);
        }
        return lcVar.a();
    }

    private static void c(lc lcVar, int i) {
        lcVar.b(2, i);
    }

    public static int a(lc lcVar, int[] iArr) {
        lcVar.a(4, iArr.length, 4);
        for (int length = iArr.length - 1; length >= 0; length--) {
            lcVar.a(iArr[length]);
        }
        return lcVar.a();
    }

    private static int a(lc lcVar) {
        return lcVar.b();
    }
}
