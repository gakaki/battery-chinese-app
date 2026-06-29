package com.alibaba.sdk.android.crashdefend.a;

import com.alibaba.sdk.android.crashdefend.CrashDefendCallback;

/* JADX INFO: loaded from: classes.dex */
public class b implements Cloneable {
    public String a;
    public String b;
    public int c;
    public int d;
    public int e;
    public long f;
    public long g;
    public int h = 0;
    public long i = 0;
    public volatile boolean j = false;
    public CrashDefendCallback k = null;

    public Object clone() {
        try {
            return (b) super.clone();
        } catch (CloneNotSupportedException e) {
            com.alibaba.sdk.android.crashdefend.c.b.a("CrashSDK", "clone fail: ", e);
            return null;
        }
    }
}
