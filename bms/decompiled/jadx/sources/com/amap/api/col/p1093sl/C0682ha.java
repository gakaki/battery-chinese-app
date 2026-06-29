package com.amap.api.col.p1093sl;

import java.util.concurrent.BlockingQueue;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ha */
/* JADX INFO: compiled from: ThreadPoolExecutorUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class C0682ha {

    /* JADX INFO: renamed from: c */
    private static volatile C0682ha f1215c;

    /* JADX INFO: renamed from: a */
    private BlockingQueue<Runnable> f1216a = new LinkedBlockingQueue();

    /* JADX INFO: renamed from: b */
    private ExecutorService f1217b;

    /* JADX INFO: renamed from: a */
    public static C0682ha m2232a() {
        if (f1215c == null) {
            synchronized (C0682ha.class) {
                if (f1215c == null) {
                    f1215c = new C0682ha();
                }
            }
        }
        return f1215c;
    }

    /* JADX INFO: renamed from: b */
    public static void m2233b() {
        if (f1215c != null) {
            synchronized (C0682ha.class) {
                if (f1215c != null) {
                    f1215c.f1217b.shutdownNow();
                    f1215c.f1217b = null;
                    f1215c = null;
                }
            }
        }
    }

    private C0682ha() {
        this.f1217b = null;
        int iAvailableProcessors = Runtime.getRuntime().availableProcessors();
        this.f1217b = new ThreadPoolExecutor(iAvailableProcessors, iAvailableProcessors * 2, 1L, TimeUnit.SECONDS, this.f1216a, new ThreadPoolExecutor.AbortPolicy());
    }

    /* JADX INFO: renamed from: a */
    public final void m2234a(Runnable runnable) {
        ExecutorService executorService = this.f1217b;
        if (executorService != null) {
            executorService.execute(runnable);
        }
    }
}
