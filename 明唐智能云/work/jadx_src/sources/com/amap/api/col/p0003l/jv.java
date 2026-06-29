package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: TCellInfo.java */
/* JADX INFO: loaded from: classes.dex */
public final class jv extends ld {
    public static int a(lc lcVar, byte b, byte b2, short s, byte b3, int i) {
        lcVar.b(5);
        a(lcVar, i);
        a(lcVar, s);
        c(lcVar, b3);
        b(lcVar, b2);
        a(lcVar, b);
        return a(lcVar);
    }

    private static void a(lc lcVar, byte b) {
        lcVar.a(0, b);
    }

    private static void b(lc lcVar, byte b) {
        lcVar.a(1, b);
    }

    private static void a(lc lcVar, short s) {
        lcVar.a(2, s);
    }

    private static void c(lc lcVar, byte b) {
        lcVar.a(3, b);
    }

    private static void a(lc lcVar, int i) {
        lcVar.b(4, i);
    }

    private static int a(lc lcVar) {
        return lcVar.b();
    }
}
