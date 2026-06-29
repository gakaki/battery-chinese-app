package com.alipay.sdk.m.q;

import com.alipay.sdk.m.y.f;
import java.util.concurrent.LinkedBlockingDeque;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public class a {
    public static final String a = "TaskHelper";
    public static final int b = 4;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile a f320c = null;
    public static int d = 32;
    public static ThreadPoolExecutor e;

    /* JADX INFO: renamed from: com.alipay.sdk.m.q.a$a, reason: collision with other inner class name */
    public class ThreadFactoryC0029a implements ThreadFactory {
        public final AtomicInteger a = new AtomicInteger(1);

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            f.d(a.a, "newThread create coreSize=4 kat=2");
            return new Thread(runnable, "MspTaskHelper NEW #" + this.a.getAndIncrement());
        }
    }

    static {
        try {
            ThreadPoolExecutor threadPoolExecutor = e;
            if (threadPoolExecutor != null) {
                threadPoolExecutor.allowCoreThreadTimeOut(true);
            }
        } catch (Throwable th) {
            f.a(th);
        }
    }

    public static ThreadPoolExecutor a() {
        if (e == null) {
            synchronized (a.class) {
                if (e == null) {
                    ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(4, d, 2L, TimeUnit.SECONDS, new LinkedBlockingDeque(), new ThreadFactoryC0029a());
                    e = threadPoolExecutor;
                    threadPoolExecutor.allowCoreThreadTimeOut(true);
                }
            }
        }
        return e;
    }

    public static a b() {
        if (f320c == null) {
            synchronized (a.class) {
                if (f320c == null) {
                    f320c = new a();
                }
            }
        }
        return f320c;
    }

    public static void a(Runnable runnable) {
        a().execute(runnable);
    }
}
