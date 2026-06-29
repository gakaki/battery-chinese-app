package com.amap.api.col.s;

/* JADX INFO: compiled from: RequestCacheConfig.java */
/* JADX INFO: loaded from: classes.dex */
final class al {
    private static volatile boolean a = false;

    public static synchronized void a() {
        if (!a) {
            am.a().a("regeo", new ao("/geocode/regeo"));
            am.a().a("placeAround", new ao("/place/around"));
            am.a().a("placeText", new an("/place/text"));
            am.a().a("geo", new an("/geocode/geo"));
            a = true;
        }
    }
}
