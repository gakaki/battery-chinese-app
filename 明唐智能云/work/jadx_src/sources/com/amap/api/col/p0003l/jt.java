package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: TCell.java */
/* JADX INFO: loaded from: classes.dex */
public final class jt extends ld {
    public static int a(lc lcVar, int i, byte b, int i2, int i3) {
        lcVar.b(4);
        c(lcVar, i3);
        b(lcVar, i2);
        a(lcVar, i);
        a(lcVar, b);
        return a(lcVar);
    }

    private static void a(lc lcVar, int i) {
        lcVar.b(0, i);
    }

    private static void a(lc lcVar, byte b) {
        lcVar.a(1, b);
    }

    private static void b(lc lcVar, int i) {
        lcVar.b(2, i);
    }

    public static int a(lc lcVar, int[] iArr) {
        lcVar.a(4, iArr.length, 4);
        for (int length = iArr.length - 1; length >= 0; length--) {
            lcVar.a(iArr[length]);
        }
        return lcVar.a();
    }

    private static void c(lc lcVar, int i) {
        lcVar.b(3, i);
    }

    public static int b(lc lcVar, int[] iArr) {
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
