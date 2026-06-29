package com.amap.apis.utils.core.api;

import com.amap.api.col.p1093sl.C0720il;

/* JADX INFO: loaded from: classes.dex */
public class AMapUtilCoreApi {

    /* JADX INFO: renamed from: a */
    private static NetProxy f3969a = null;

    /* JADX INFO: renamed from: b */
    private static boolean f3970b = true;

    public static boolean getCollectIPEnable() {
        return f3970b;
    }

    public static NetProxy getNetProxy() {
        return f3969a;
    }

    public static void setCollectIPEnable(boolean z) {
        f3970b = z;
    }

    public static void setNetProxy(NetProxy netProxy) {
        f3969a = netProxy;
    }

    public static void setCollectInfoEnable(boolean z) {
        C0720il.m2512a(z);
    }
}
