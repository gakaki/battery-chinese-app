package com.alibaba.sdk.android.tbrest;

import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: compiled from: SendAsyncExecutor.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    public static ScheduledExecutorService a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public static final AtomicInteger f278a = new AtomicInteger();
    public static int g = 1;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public Integer f279a = 2;

    /* JADX INFO: renamed from: com.alibaba.sdk.android.tbrest.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: SendAsyncExecutor.java */
    static class ThreadFactoryC0040a implements ThreadFactory {
        private final int priority;

        public ThreadFactoryC0040a(int i) {
            this.priority = i;
        }

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            Thread thread = new Thread(runnable, "RestSend:" + a.f278a.getAndIncrement());
            thread.setPriority(this.priority);
            return thread;
        }
    }

    public synchronized void a(Runnable runnable) {
        try {
            if (a == null) {
                a = Executors.newScheduledThreadPool(this.f279a.intValue(), new ThreadFactoryC0040a(g));
            }
            a.submit(runnable);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
