package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: TMainCellGSMHistory.java */
/* JADX INFO: loaded from: classes.dex */
public final class kb extends ld {
    public static int a(lc lcVar, int i, int i2, short s) {
        lcVar.b(4);
        b(lcVar, i2);
        a(lcVar, i);
        a(lcVar, s);
        a(lcVar);
        return b(lcVar);
    }

    private static void a(lc lcVar) {
        lcVar.a(0, (byte) 1);
    }

    private static void a(lc lcVar, int i) {
        lcVar.a(1, i);
    }

    private static void b(lc lcVar, int i) {
        lcVar.a(2, i);
    }

    private static void a(lc lcVar, short s) {
        lcVar.a(3, s);
    }

    private static int b(lc lcVar) {
        return lcVar.b();
    }
}
