package io.dcloud.p058h.p059a.p064e;

import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: renamed from: io.dcloud.h.a.e.f */
/* JADX INFO: loaded from: classes.dex */
public class C2478f {

    /* JADX INFO: renamed from: a */
    private static C2478f f6350a;

    /* JADX INFO: renamed from: b */
    ThreadPoolExecutor f6351b = new ThreadPoolExecutor(3, 6, 1, TimeUnit.SECONDS, new LinkedBlockingQueue());

    private C2478f() {
    }

    /* JADX INFO: renamed from: a */
    public static C2478f m6557a() {
        if (f6350a == null) {
            synchronized (C2478f.class) {
                if (f6350a == null) {
                    f6350a = new C2478f();
                }
            }
        }
        return f6350a;
    }

    /* JADX INFO: renamed from: a */
    public void m6558a(Runnable runnable) {
        this.f6351b.execute(runnable);
    }
}
