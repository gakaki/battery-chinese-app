package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: TData.java */
/* JADX INFO: loaded from: classes.dex */
public final class jw extends ld {
    public static int a(lc lcVar, byte b, int i) {
        lcVar.b(2);
        a(lcVar, i);
        a(lcVar, b);
        return a(lcVar);
    }

    private static void a(lc lcVar, byte b) {
        lcVar.a(0, b);
    }

    private static void a(lc lcVar, int i) {
        lcVar.b(1, i);
    }

    public static int a(lc lcVar, byte[] bArr) {
        lcVar.a(1, bArr.length, 1);
        for (int length = bArr.length - 1; length >= 0; length--) {
            lcVar.a(bArr[length]);
        }
        return lcVar.a();
    }

    private static int a(lc lcVar) {
        return lcVar.b();
    }
}
