package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.mt */
/* JADX INFO: compiled from: TCell.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0836mt extends C0874od {
    /* JADX INFO: renamed from: a */
    public static int m3402a(C0873oc c0873oc, int i, byte b, int i2, int i3) {
        c0873oc.m3634b(4);
        m3408c(c0873oc, i3);
        m3407b(c0873oc, i2);
        m3405a(c0873oc, i);
        m3404a(c0873oc, b);
        return m3401a(c0873oc);
    }

    /* JADX INFO: renamed from: a */
    private static void m3405a(C0873oc c0873oc, int i) {
        c0873oc.m3635b(0, i);
    }

    /* JADX INFO: renamed from: a */
    private static void m3404a(C0873oc c0873oc, byte b) {
        c0873oc.m3627a(1, b);
    }

    /* JADX INFO: renamed from: b */
    private static void m3407b(C0873oc c0873oc, int i) {
        c0873oc.m3635b(2, i);
    }

    /* JADX INFO: renamed from: a */
    public static int m3403a(C0873oc c0873oc, int[] iArr) {
        c0873oc.m3629a(4, iArr.length, 4);
        for (int length = iArr.length - 1; length >= 0; length--) {
            c0873oc.m3626a(iArr[length]);
        }
        return c0873oc.m3623a();
    }

    /* JADX INFO: renamed from: c */
    private static void m3408c(C0873oc c0873oc, int i) {
        c0873oc.m3635b(3, i);
    }

    /* JADX INFO: renamed from: b */
    public static int m3406b(C0873oc c0873oc, int[] iArr) {
        c0873oc.m3629a(4, iArr.length, 4);
        for (int length = iArr.length - 1; length >= 0; length--) {
            c0873oc.m3626a(iArr[length]);
        }
        return c0873oc.m3623a();
    }

    /* JADX INFO: renamed from: a */
    private static int m3401a(C0873oc c0873oc) {
        return c0873oc.m3633b();
    }
}
