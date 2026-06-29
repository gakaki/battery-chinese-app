package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: TMainCellCDMAHistory.java */
/* JADX INFO: loaded from: classes.dex */
public final class ka extends ld {
    public static int a(lc lcVar, int i, int i2, int i3, short s) {
        lcVar.b(5);
        c(lcVar, i3);
        b(lcVar, i2);
        a(lcVar, i);
        a(lcVar, s);
        a(lcVar);
        return b(lcVar);
    }

    private static void a(lc lcVar) {
        lcVar.a(0, (byte) 2);
    }

    private static void a(lc lcVar, int i) {
        lcVar.a(1, i);
    }

    private static void b(lc lcVar, int i) {
        lcVar.a(2, i);
    }

    private static void c(lc lcVar, int i) {
        lcVar.a(3, i);
    }

    private static void a(lc lcVar, short s) {
        lcVar.a(4, s);
    }

    private static int b(lc lcVar) {
        return lcVar.b();
    }
}
