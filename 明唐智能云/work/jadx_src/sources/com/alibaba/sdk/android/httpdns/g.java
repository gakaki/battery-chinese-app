package com.alibaba.sdk.android.httpdns;

import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
class g {
    private int b;
    private String e;

    g(int i, String str) {
        this.b = i;
        this.e = new JSONObject(str).getString("code");
    }

    public String b() {
        return this.e;
    }

    public int getErrorCode() {
        return this.b;
    }
}
