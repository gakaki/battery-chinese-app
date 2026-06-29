package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: DTDownloadInfo.java */
/* JADX INFO: loaded from: classes.dex */
@hi(a = "update_item_download_info")
class bj {

    @hj(a = "mAdcode", b = 6)
    private String a;

    @hj(a = "fileLength", b = 5)
    private long b;

    @hj(a = "splitter", b = 2)
    private int c;

    @hj(a = "startPos", b = 5)
    private long d;

    @hj(a = "endPos", b = 5)
    private long e;

    public bj() {
        this.a = "";
        this.b = 0L;
        this.c = 0;
        this.d = 0L;
        this.e = 0L;
    }

    public bj(String str, long j, int i, long j2, long j3) {
        this.a = "";
        this.b = 0L;
        this.c = 0;
        this.d = 0L;
        this.e = 0L;
        this.a = str;
        this.b = j;
        this.c = i;
        this.d = j2;
        this.e = j3;
    }

    public static String a(String str) {
        return "mAdcode='" + str + "'";
    }
}
