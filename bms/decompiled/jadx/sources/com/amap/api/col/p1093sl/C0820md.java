package com.amap.api.col.p1093sl;

import com.amap.api.col.p1093sl.ThreadFactoryC0819mc;
import java.lang.Thread;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: renamed from: com.amap.api.col.3sl.md */
/* JADX INFO: compiled from: ThreadPool.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0820md extends AbstractC0822mf {

    /* JADX INFO: renamed from: c */
    private static Thread.UncaughtExceptionHandler f2504c = new Thread.UncaughtExceptionHandler() { // from class: com.amap.api.col.3sl.md.1
        @Override // java.lang.Thread.UncaughtExceptionHandler
        public final void uncaughtException(Thread thread, Throwable th) {
            C0759jx.m2895c(th, "TPool", "ThreadPool");
        }
    };

    /* JADX INFO: renamed from: d */
    private static C0820md f2505d = new C0820md(new ThreadFactoryC0819mc.a().m3329a(f2504c).m3328a("amap-global-threadPool").m3331b());

    /* JADX INFO: renamed from: a */
    public static C0820md m3332a() {
        return f2505d;
    }

    /* JADX INFO: renamed from: a */
    public static C0820md m3333a(ThreadFactoryC0819mc threadFactoryC0819mc) {
        return new C0820md(threadFactoryC0819mc);
    }

    private C0820md(ThreadFactoryC0819mc threadFactoryC0819mc) {
        try {
            this.f2507a = new ThreadPoolExecutor(threadFactoryC0819mc.m3313a(), threadFactoryC0819mc.m3314b(), threadFactoryC0819mc.m3316d(), TimeUnit.SECONDS, threadFactoryC0819mc.m3315c(), threadFactoryC0819mc);
            this.f2507a.allowCoreThreadTimeOut(true);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "TPool", "ThreadPool");
            th.printStackTrace();
        }
    }

    @Deprecated
    /* JADX INFO: renamed from: b */
    public static synchronized C0820md m3334b() {
        if (f2505d == null) {
            f2505d = new C0820md(new ThreadFactoryC0819mc.a().m3329a(f2504c).m3331b());
        }
        return f2505d;
    }

    @Deprecated
    /* JADX INFO: renamed from: c */
    public static C0820md m3335c() {
        return new C0820md(new ThreadFactoryC0819mc.a().m3329a(f2504c).m3331b());
    }
}
