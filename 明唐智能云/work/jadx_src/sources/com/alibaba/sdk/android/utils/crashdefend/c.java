package com.alibaba.sdk.android.utils.crashdefend;

import android.util.Log;

/* JADX INFO: compiled from: CrashDefendSDKInfo.java */
/* JADX INFO: loaded from: classes.dex */
public class c implements Cloneable {
    public int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f303a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f305a;
    public int b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public long f306b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f307b;
    public int crashCount;
    public int c = 0;
    public volatile boolean d = false;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public SDKMessageCallback f304a = null;

    public Object clone() {
        try {
            return (c) super.clone();
        } catch (CloneNotSupportedException e) {
            Log.e("CrashSDK", "clone fail:", e);
            return null;
        }
    }
}
