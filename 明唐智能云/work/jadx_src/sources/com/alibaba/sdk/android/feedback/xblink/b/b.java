package com.alibaba.sdk.android.feedback.xblink.b;

import android.app.Application;

/* JADX INFO: loaded from: classes.dex */
public class b {
    public static String a = a.ONLINE.a();
    public static String b = a.ONLINE.b();
    public static Application c;
    private static b g;
    private String d;
    private String e;
    private String f;

    private b() {
    }

    public static synchronized b a() {
        if (g == null) {
            g = new b();
        }
        return g;
    }

    public String b() {
        return this.d;
    }

    public String c() {
        return this.e;
    }

    public String d() {
        return this.f;
    }
}
