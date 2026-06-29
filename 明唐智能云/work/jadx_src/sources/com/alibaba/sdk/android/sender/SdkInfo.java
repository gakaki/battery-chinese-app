package com.alibaba.sdk.android.sender;

import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class SdkInfo {
    Map<String, String> a;
    private String b;
    private String c;
    private String d;

    String a() {
        return this.b;
    }

    String b() {
        return this.c;
    }

    String c() {
        return this.d;
    }

    public SdkInfo setAppKey(String str) {
        this.d = str;
        return this;
    }

    public SdkInfo setExt(Map<String, String> map) {
        this.a = map;
        return this;
    }

    public SdkInfo setSdkId(String str) {
        this.b = str;
        return this;
    }

    public SdkInfo setSdkVersion(String str) {
        this.c = str;
        return this;
    }
}
