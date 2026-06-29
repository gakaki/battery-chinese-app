package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bk */
/* JADX INFO: compiled from: DTDownloadInfo.java */
/* JADX INFO: loaded from: classes.dex */
@InterfaceC0770kh(m2973a = "update_item_download_info")
class C0530bk {

    /* JADX INFO: renamed from: a */
    @InterfaceC0771ki(m2975a = "mAdcode", m2976b = 6)
    private String f427a;

    /* JADX INFO: renamed from: b */
    @InterfaceC0771ki(m2975a = "fileLength", m2976b = 5)
    private long f428b;

    /* JADX INFO: renamed from: c */
    @InterfaceC0771ki(m2975a = "splitter", m2976b = 2)
    private int f429c;

    /* JADX INFO: renamed from: d */
    @InterfaceC0771ki(m2975a = "startPos", m2976b = 5)
    private long f430d;

    /* JADX INFO: renamed from: e */
    @InterfaceC0771ki(m2975a = "endPos", m2976b = 5)
    private long f431e;

    public C0530bk() {
        this.f427a = "";
        this.f428b = 0L;
        this.f429c = 0;
        this.f430d = 0L;
        this.f431e = 0L;
    }

    public C0530bk(String str, long j, int i, long j2, long j3) {
        this.f427a = str;
        this.f428b = j;
        this.f429c = i;
        this.f430d = j2;
        this.f431e = j3;
    }

    /* JADX INFO: renamed from: a */
    public static String m1125a(String str) {
        return "mAdcode='" + str + "'";
    }
}
