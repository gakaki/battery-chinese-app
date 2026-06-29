package com.amap.api.location;

/* JADX INFO: loaded from: classes.dex */
public class CoordUtil {

    /* JADX INFO: renamed from: a */
    private static boolean f2945a = false;

    public static native int convertToGcj(double[] dArr, double[] dArr2);

    public static boolean isLoadedSo() {
        return f2945a;
    }

    public static void setLoadedSo(boolean z) {
        f2945a = z;
    }
}
