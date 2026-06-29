package com.alibaba.sdk.android.feedback.xblink.b;

/* JADX INFO: loaded from: classes.dex */
public enum a {
    ONLINE(0, "m"),
    PRE(1, "wapa"),
    DAILY(2, "waptest");

    private int d;
    private String e;

    a(int i, String str) {
        this.d = i;
        this.e = str;
    }

    public String a() {
        return "http://api." + this.e + ".taobao.com/rest/api3.do";
    }

    public String b() {
        return "http://h5." + this.e + ".taobao.com/bizcache/2/windvane/config/";
    }
}
