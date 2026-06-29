package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: TWifiInfo.java */
/* JADX INFO: loaded from: classes.dex */
public final class ke extends ld {
    public static int a(lc lcVar, boolean z, long j, short s, int i, short s2, short s3) {
        lcVar.b(6);
        a(lcVar, j);
        a(lcVar, i);
        c(lcVar, s3);
        b(lcVar, s2);
        a(lcVar, s);
        a(lcVar, z);
        return a(lcVar);
    }

    private static void a(lc lcVar, boolean z) {
        lcVar.a(z);
    }

    private static void a(lc lcVar, long j) {
        lcVar.a(1, j);
    }

    private static void a(lc lcVar, short s) {
        lcVar.a(2, s);
    }

    private static void a(lc lcVar, int i) {
        lcVar.b(3, i);
    }

    private static void b(lc lcVar, short s) {
        lcVar.a(4, s);
    }

    private static void c(lc lcVar, short s) {
        lcVar.a(5, s);
    }

    private static int a(lc lcVar) {
        return lcVar.b();
    }
}
