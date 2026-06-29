package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bm */
/* JADX INFO: compiled from: DTInfo.java */
/* JADX INFO: loaded from: classes.dex */
@InterfaceC0770kh(m2973a = "update_item")
public class C0532bm {

    /* JADX INFO: renamed from: h */
    @InterfaceC0771ki(m2975a = "localPath", m2976b = 6)
    protected String f441h;

    /* JADX INFO: renamed from: j */
    @InterfaceC0771ki(m2975a = "mCompleteCode", m2976b = 2)
    protected int f443j;

    /* JADX INFO: renamed from: l */
    @InterfaceC0771ki(m2975a = "mState", m2976b = 2)
    public int f445l;

    /* JADX INFO: renamed from: a */
    @InterfaceC0771ki(m2975a = "title", m2976b = 6)
    protected String f434a = null;

    /* JADX INFO: renamed from: b */
    @InterfaceC0771ki(m2975a = "url", m2976b = 6)
    protected String f435b = null;

    /* JADX INFO: renamed from: c */
    @InterfaceC0771ki(m2975a = "mAdcode", m2976b = 6)
    protected String f436c = null;

    /* JADX INFO: renamed from: d */
    @InterfaceC0771ki(m2975a = "fileName", m2976b = 6)
    protected String f437d = null;

    /* JADX INFO: renamed from: e */
    @InterfaceC0771ki(m2975a = "version", m2976b = 6)
    protected String f438e = "";

    /* JADX INFO: renamed from: f */
    @InterfaceC0771ki(m2975a = "lLocalLength", m2976b = 5)
    protected long f439f = 0;

    /* JADX INFO: renamed from: g */
    @InterfaceC0771ki(m2975a = "lRemoteLength", m2976b = 5)
    protected long f440g = 0;

    /* JADX INFO: renamed from: i */
    @InterfaceC0771ki(m2975a = "isProvince", m2976b = 2)
    protected int f442i = 0;

    /* JADX INFO: renamed from: k */
    @InterfaceC0771ki(m2975a = "mCityCode", m2976b = 6)
    protected String f444k = "";

    /* JADX INFO: renamed from: m */
    @InterfaceC0771ki(m2975a = "mPinyin", m2976b = 6)
    public String f446m = "";

    /* JADX INFO: renamed from: c */
    public final String m1130c() {
        return this.f434a;
    }

    /* JADX INFO: renamed from: c */
    public final void m1131c(String str) {
        this.f436c = str;
    }

    /* JADX INFO: renamed from: d */
    public final String m1132d() {
        return this.f438e;
    }

    /* JADX INFO: renamed from: d */
    public final void m1133d(String str) {
        this.f444k = str;
    }

    /* JADX INFO: renamed from: e */
    public final String m1134e() {
        return this.f436c;
    }

    /* JADX INFO: renamed from: f */
    public final String m1135f() {
        return this.f435b;
    }

    /* JADX INFO: renamed from: g */
    public final int m1136g() {
        return this.f443j;
    }

    /* JADX INFO: renamed from: h */
    public final String m1137h() {
        return this.f446m;
    }

    /* JADX INFO: renamed from: e */
    public static String m1128e(String str) {
        return "mAdcode='" + str + "'";
    }

    /* JADX INFO: renamed from: f */
    public static String m1129f(String str) {
        return "mPinyin='" + str + "'";
    }
}
