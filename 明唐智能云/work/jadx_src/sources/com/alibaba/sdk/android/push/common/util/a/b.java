package com.alibaba.sdk.android.push.common.util.a;

import com.alibaba.sdk.android.error.ErrorCode;

/* JADX INFO: loaded from: classes.dex */
public class b {
    public String a;
    public int b;
    public ErrorCode c;
    public d d;

    public b() {
        this.c = com.alibaba.sdk.android.push.common.a.d.a;
        this.a = "";
        this.b = 0;
        this.d = d.UNKNOWN_TYPE;
    }

    public b(int i) {
        this.c = com.alibaba.sdk.android.push.common.a.d.a;
        for (d dVar : d.values()) {
            if (dVar.a() == i) {
                this.d = dVar;
            }
        }
        this.a = "";
        this.b = 0;
    }
}
