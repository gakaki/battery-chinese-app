package com.meizu.flyme.openidsdk;

/* JADX INFO: loaded from: classes2.dex */
public class ValueData {

    /* JADX INFO: renamed from: a */
    public String f4629a;

    /* JADX INFO: renamed from: b */
    public int f4630b;

    /* JADX INFO: renamed from: c */
    public long f4631c = System.currentTimeMillis() + 86400000;

    public ValueData(String str, int i) {
        this.f4629a = str;
        this.f4630b = i;
    }

    public native String toString();
}
