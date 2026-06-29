package com.alibaba.sdk.android.httpdns;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final TimeUnit f203a = TimeUnit.SECONDS;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final ThreadFactory f202a = new ThreadFactory() { // from class: com.alibaba.sdk.android.httpdns.c.1
        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            Thread thread = new Thread(runnable);
            thread.setName("httpdns worker");
            thread.setDaemon(false);
            thread.setUncaughtExceptionHandler(new k());
            return thread;
        }
    };
    private static final ExecutorService a = new ThreadPoolExecutor(0, Integer.MAX_VALUE, 1, f203a, new SynchronousQueue(), f202a);

    public static ExecutorService a() {
        return a;
    }
}
