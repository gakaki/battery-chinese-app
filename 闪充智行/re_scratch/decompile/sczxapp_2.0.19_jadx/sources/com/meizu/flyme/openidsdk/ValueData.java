package com.meizu.flyme.openidsdk;

/* JADX INFO: loaded from: classes2.dex */
public class ValueData {
    public String a;
    public int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f540c = System.currentTimeMillis() + 86400000;

    public ValueData(String str, int i) {
        this.a = str;
        this.b = i;
    }

    public native String toString();
}
