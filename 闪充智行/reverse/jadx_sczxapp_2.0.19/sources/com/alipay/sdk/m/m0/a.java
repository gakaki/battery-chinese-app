package com.alipay.sdk.m.m0;

/* JADX INFO: loaded from: classes.dex */
public class a {
    public long a;
    public String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f302c;
    public int d;

    public a(String str) {
        this.f302c = str;
    }

    public void a(int i) {
        this.d = i;
    }

    public void a(long j) {
        this.a = j;
    }

    public void a(String str) {
        this.b = str;
    }

    public boolean a() {
        return this.a > System.currentTimeMillis();
    }

    public void b() {
        this.a = 0L;
    }
}
