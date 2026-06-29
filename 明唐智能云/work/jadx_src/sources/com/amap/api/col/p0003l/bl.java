package com.amap.api.col.p0003l;

import com.taobao.android.tlog.protocol.Constants;

/* JADX INFO: compiled from: DTInfo.java */
/* JADX INFO: loaded from: classes.dex */
@hi(a = "update_item")
public class bl {

    @hj(a = "localPath", b = 6)
    protected String h;

    @hj(a = "mCompleteCode", b = 2)
    protected int j;

    @hj(a = "mState", b = 2)
    public int l;

    @hj(a = "title", b = 6)
    protected String a = null;

    @hj(a = "url", b = 6)
    protected String b = null;

    @hj(a = "mAdcode", b = 6)
    protected String c = null;

    @hj(a = Constants.KEY_FILE_NAME, b = 6)
    protected String d = null;

    @hj(a = "version", b = 6)
    protected String e = "";

    @hj(a = "lLocalLength", b = 5)
    protected long f = 0;

    @hj(a = "lRemoteLength", b = 5)
    protected long g = 0;

    @hj(a = "isProvince", b = 2)
    protected int i = 0;

    @hj(a = "mCityCode", b = 6)
    protected String k = "";

    @hj(a = "mPinyin", b = 6)
    public String m = "";

    public final String c() {
        return this.a;
    }

    public final String d() {
        return this.e;
    }

    public final String e() {
        return this.c;
    }

    public final void c(String str) {
        this.c = str;
    }

    public final String f() {
        return this.b;
    }

    public final int g() {
        return this.j;
    }

    public final void d(String str) {
        this.k = str;
    }

    public final String h() {
        return this.m;
    }

    public static String e(String str) {
        return "mAdcode='" + str + "'";
    }

    public static String f(String str) {
        return "mPinyin='" + str + "'";
    }
}
