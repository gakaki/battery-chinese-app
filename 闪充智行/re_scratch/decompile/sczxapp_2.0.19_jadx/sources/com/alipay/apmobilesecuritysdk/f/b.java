package com.alipay.apmobilesecuritysdk.f;

import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static b a = new b();
    private Thread b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private LinkedList<Runnable> f260c = new LinkedList<>();

    public static b a() {
        return a;
    }

    public synchronized void a(Runnable runnable) {
        this.f260c.add(runnable);
        if (this.b == null) {
            Thread thread = new Thread(new c(this));
            this.b = thread;
            thread.start();
        }
    }
}
