package com.cmic.gen.sdk.view;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static b b;
    public int a = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private a f407c;

    public interface a {
        void a();
    }

    public static b a() {
        if (b == null) {
            synchronized (b.class) {
                if (b == null) {
                    b = new b();
                }
            }
        }
        return b;
    }

    public void a(a aVar) {
        this.a = 1;
        this.f407c = aVar;
    }

    public a b() {
        return this.f407c;
    }

    public void c() {
        if (this.f407c == null || this.a == 1) {
            return;
        }
        this.f407c = null;
        com.cmic.gen.sdk.e.c.b("LoginProxy", "mLoginAuthProxy == null");
    }
}
