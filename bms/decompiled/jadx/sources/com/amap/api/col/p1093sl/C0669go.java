package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.go */
/* JADX INFO: compiled from: RequestCacheConfig.java */
/* JADX INFO: loaded from: classes.dex */
final class C0669go {

    /* JADX INFO: renamed from: a */
    private static volatile boolean f1132a = false;

    /* JADX INFO: renamed from: a */
    public static synchronized void m2113a() {
        if (!f1132a) {
            C0670gp.m2114a().m2120a("regeo", new C0672gr("/geocode/regeo"));
            C0670gp.m2114a().m2120a("placeAround", new C0672gr("/place/around"));
            C0670gp.m2114a().m2120a("placeText", new C0671gq("/place/text"));
            C0670gp.m2114a().m2120a("geo", new C0671gq("/geocode/geo"));
            f1132a = true;
        }
    }
}
