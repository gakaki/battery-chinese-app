package com.amap.api.col.p1093sl;

import com.amap.api.col.p1093sl.C0728it;
import com.amap.api.services.core.ServiceSettings;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fp */
/* JADX INFO: compiled from: ConfigableConst.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0643fp {

    /* JADX INFO: renamed from: a */
    public static final String[] f1037a = {"com.amap.api.services", "com.amap.api.search.admic"};

    /* JADX INFO: renamed from: a */
    public static String m1896a() {
        return ServiceSettings.getInstance().getProtocol() == 1 ? "http://restsdk.amap.com/v3" : "https://restsdk.amap.com/v3";
    }

    /* JADX INFO: renamed from: b */
    public static String m1897b() {
        return ServiceSettings.getInstance().getProtocol() == 1 ? "http://restsdk.amap.com/v4" : "https://restsdk.amap.com/v4";
    }

    /* JADX INFO: renamed from: c */
    public static String m1898c() {
        return ServiceSettings.getInstance().getProtocol() == 1 ? "http://restsdk.amap.com/v5" : "https://restsdk.amap.com/v5";
    }

    /* JADX INFO: renamed from: d */
    public static String m1899d() {
        return ServiceSettings.getInstance().getProtocol() == 1 ? "http://yuntuapi.amap.com" : "https://yuntuapi.amap.com";
    }

    /* JADX INFO: renamed from: e */
    public static String m1900e() {
        return ServiceSettings.getInstance().getProtocol() == 1 ? "http://restsdk.amap.com/rest/me/cpoint" : "https://restsdk.amap.com/rest/me/cpoint";
    }

    /* JADX INFO: renamed from: f */
    public static String m1901f() {
        return ServiceSettings.getInstance().getProtocol() == 1 ? "http://apistore.amap.com" : "https://apistore.amap.com";
    }

    /* JADX INFO: renamed from: a */
    public static C0728it m1895a(boolean z) {
        try {
            return new C0728it.a("sea", "9.7.2", "AMAP SDK Android Search 9.7.2").m2649a(f1037a).m2648a(z).m2647a("9.7.2").m2650a();
        } catch (C0715ig e) {
            C0644fq.m1911a(e, "ConfigableConst", "getSDKInfo");
            return null;
        }
    }

    /* JADX INFO: renamed from: g */
    public static String m1902g() {
        return ServiceSettings.getInstance().getProtocol() == 1 ? "http://m5.amap.com/ws/mapapi/shortaddress/transform" : "https://m5.amap.com/ws/mapapi/shortaddress/transform";
    }
}
