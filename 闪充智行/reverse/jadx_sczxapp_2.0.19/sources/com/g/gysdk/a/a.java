package com.g.gysdk.a;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private long a;
    private long b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f416c;
    private String d;

    public long a() {
        return this.a;
    }

    public void a(int i) {
        this.f416c = i;
    }

    public void a(long j) {
        this.a = j;
    }

    public void a(String str) {
        this.d = str;
    }

    public long b() {
        return this.b;
    }

    public void b(long j) {
        this.b = j;
    }

    public int c() {
        return this.f416c;
    }

    public String d() {
        return this.d;
    }

    public boolean e() {
        return System.currentTimeMillis() > this.b + 604800000;
    }

    public boolean f() {
        if (TextUtils.isEmpty(this.d)) {
            return false;
        }
        if (this.d.contains("{GYUID}")) {
            if (TextUtils.isEmpty(d.h)) {
                return false;
            }
            this.d = this.d.replace("{GYUID}", d.h);
        }
        return true;
    }
}
