package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.mw */
/* JADX INFO: compiled from: TData.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0839mw extends C0874od {
    /* JADX INFO: renamed from: a */
    public static int m3421a(C0873oc c0873oc, byte b, int i) {
        c0873oc.m3634b(2);
        m3424a(c0873oc, i);
        m3423a(c0873oc, b);
        return m3420a(c0873oc);
    }

    /* JADX INFO: renamed from: a */
    private static void m3423a(C0873oc c0873oc, byte b) {
        c0873oc.m3627a(0, b);
    }

    /* JADX INFO: renamed from: a */
    private static void m3424a(C0873oc c0873oc, int i) {
        c0873oc.m3635b(1, i);
    }

    /* JADX INFO: renamed from: a */
    public static int m3422a(C0873oc c0873oc, byte[] bArr) {
        c0873oc.m3629a(1, bArr.length, 1);
        for (int length = bArr.length - 1; length >= 0; length--) {
            c0873oc.m3625a(bArr[length]);
        }
        return c0873oc.m3623a();
    }

    /* JADX INFO: renamed from: a */
    private static int m3420a(C0873oc c0873oc) {
        return c0873oc.m3633b();
    }
}
