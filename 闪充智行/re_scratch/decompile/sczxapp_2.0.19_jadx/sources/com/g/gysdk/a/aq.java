package com.g.gysdk.a;

import android.os.Handler;
import android.os.Looper;
import java.lang.Thread;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public class aq {
    private static final AtomicInteger d = new AtomicInteger(1);
    private final Handler a;
    private final ThreadPoolExecutor b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final ThreadPoolExecutor f425c;

    private static class a {
        private static final aq a = new aq();
    }

    public enum b {
        Unknown,
        UI,
        Queue,
        Work,
        Current
    }

    private aq() {
        this.a = new Handler(Looper.getMainLooper());
        this.b = new ThreadPoolExecutor(4, 4, 3L, TimeUnit.MINUTES, new LinkedBlockingQueue(), new ThreadFactory() { // from class: com.g.gysdk.a.aq.1
            @Override // java.util.concurrent.ThreadFactory
            public Thread newThread(Runnable runnable) {
                Thread thread = new Thread(runnable);
                thread.setPriority(10);
                thread.setName("Gy-Work-Thread-" + aq.d.getAndIncrement());
                thread.setUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: com.g.gysdk.a.aq.1.1
                    @Override // java.lang.Thread.UncaughtExceptionHandler
                    public void uncaughtException(Thread thread2, Throwable th) {
                        ap.e("caught an exception from " + thread2.getName(), th);
                    }
                });
                return thread;
            }
        });
        this.f425c = new ThreadPoolExecutor(1, 1, 3L, TimeUnit.MINUTES, new LinkedBlockingQueue(), new ThreadFactory() { // from class: com.g.gysdk.a.aq.2
            @Override // java.util.concurrent.ThreadFactory
            public Thread newThread(Runnable runnable) {
                Thread thread = new Thread(runnable);
                thread.setName("Gy-Queue-Thread");
                thread.setUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: com.g.gysdk.a.aq.2.1
                    @Override // java.lang.Thread.UncaughtExceptionHandler
                    public void uncaughtException(Thread thread2, Throwable th) {
                        ap.e("caught an exception from " + thread2.getName(), th);
                    }
                });
                return thread;
            }
        });
    }

    public static void a(b bVar, Runnable runnable) {
        a(bVar, runnable, false);
    }

    public static void a(final b bVar, final Runnable runnable, long j) {
        if (j <= 0) {
            a(bVar, runnable, false);
        } else {
            final Timer timer = new Timer();
            timer.schedule(new TimerTask() { // from class: com.g.gysdk.a.aq.3
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    timer.cancel();
                    aq.a(bVar, runnable, true);
                }
            }, j);
        }
    }

    public static void a(b bVar, Runnable runnable, boolean z) {
        try {
            a.a.b(bVar, runnable, z);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    private b b() {
        try {
        } catch (Throwable th) {
            th.printStackTrace();
        }
        if (Looper.getMainLooper().getThread() == Thread.currentThread()) {
            return b.UI;
        }
        String name = Thread.currentThread().getName();
        if (name.equals("Gy-Queue-Thread")) {
            return b.Queue;
        }
        if (name.startsWith("Gy-Work-Thread-")) {
            return b.Work;
        }
        return b.Unknown;
    }

    /* JADX WARN: Removed duplicated region for block: B:14:0x0019 A[Catch: all -> 0x0035, TryCatch #0 {all -> 0x0035, blocks: (B:2:0x0000, B:4:0x0006, B:7:0x000c, B:9:0x0010, B:22:0x002a, B:12:0x0015, B:14:0x0019, B:15:0x001b, B:17:0x001f, B:19:0x0023, B:20:0x0026, B:24:0x0030), top: B:30:0x0000 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void b(com.g.gysdk.a.aq.b r2, java.lang.Runnable r3, boolean r4) {
        /*
            r1 = this;
            com.g.gysdk.a.aq$b r0 = r1.b()     // Catch: java.lang.Throwable -> L35
            if (r4 != 0) goto L10
            com.g.gysdk.a.aq$b r4 = com.g.gysdk.a.aq.b.Current     // Catch: java.lang.Throwable -> L35
            if (r2 == r4) goto Lc
            if (r2 != r0) goto L10
        Lc:
            r3.run()     // Catch: java.lang.Throwable -> L35
            return
        L10:
            com.g.gysdk.a.aq$b r4 = com.g.gysdk.a.aq.b.UI     // Catch: java.lang.Throwable -> L35
            if (r2 != r4) goto L15
            goto L2a
        L15:
            com.g.gysdk.a.aq$b r4 = com.g.gysdk.a.aq.b.Queue     // Catch: java.lang.Throwable -> L35
            if (r2 != r4) goto L1f
        L19:
            java.util.concurrent.ThreadPoolExecutor r2 = r1.f425c     // Catch: java.lang.Throwable -> L35
        L1b:
            r2.execute(r3)     // Catch: java.lang.Throwable -> L35
            return
        L1f:
            com.g.gysdk.a.aq$b r4 = com.g.gysdk.a.aq.b.Work     // Catch: java.lang.Throwable -> L35
            if (r2 != r4) goto L26
        L23:
            java.util.concurrent.ThreadPoolExecutor r2 = r1.b     // Catch: java.lang.Throwable -> L35
            goto L1b
        L26:
            com.g.gysdk.a.aq$b r2 = com.g.gysdk.a.aq.b.UI     // Catch: java.lang.Throwable -> L35
            if (r0 != r2) goto L30
        L2a:
            android.os.Handler r2 = r1.a     // Catch: java.lang.Throwable -> L35
            r2.post(r3)     // Catch: java.lang.Throwable -> L35
            return
        L30:
            com.g.gysdk.a.aq$b r2 = com.g.gysdk.a.aq.b.Queue     // Catch: java.lang.Throwable -> L35
            if (r0 != r2) goto L23
            goto L19
        L35:
            r2 = move-exception
            java.lang.String r3 = "runOnThreadInner exception:"
            com.g.gysdk.a.ao.a(r3, r2)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.g.gysdk.a.aq.b(com.g.gysdk.a.aq$b, java.lang.Runnable, boolean):void");
    }
}
