package com.amap.api.col.p1093sl;

import android.text.TextUtils;
import java.lang.Thread;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.Executors;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: renamed from: com.amap.api.col.3sl.mc */
/* JADX INFO: compiled from: BasicThreadFactory.java */
/* JADX INFO: loaded from: classes.dex */
public final class ThreadFactoryC0819mc implements ThreadFactory {

    /* JADX INFO: renamed from: k */
    private static final int f2480k;

    /* JADX INFO: renamed from: l */
    private static final int f2481l;

    /* JADX INFO: renamed from: m */
    private static final int f2482m;

    /* JADX INFO: renamed from: a */
    private final AtomicLong f2483a;

    /* JADX INFO: renamed from: b */
    private final ThreadFactory f2484b;

    /* JADX INFO: renamed from: c */
    private final Thread.UncaughtExceptionHandler f2485c;

    /* JADX INFO: renamed from: d */
    private final String f2486d;

    /* JADX INFO: renamed from: e */
    private final Integer f2487e;

    /* JADX INFO: renamed from: f */
    private final Boolean f2488f;

    /* JADX INFO: renamed from: g */
    private final int f2489g;

    /* JADX INFO: renamed from: h */
    private final int f2490h;

    /* JADX INFO: renamed from: i */
    private final BlockingQueue<Runnable> f2491i;

    /* JADX INFO: renamed from: j */
    private final int f2492j;

    /* JADX INFO: renamed from: g */
    private ThreadFactory m3308g() {
        return this.f2484b;
    }

    /* JADX INFO: renamed from: h */
    private String m3309h() {
        return this.f2486d;
    }

    /* JADX INFO: renamed from: i */
    private Boolean m3310i() {
        return this.f2488f;
    }

    /* JADX INFO: renamed from: j */
    private Integer m3311j() {
        return this.f2487e;
    }

    /* JADX INFO: renamed from: k */
    private Thread.UncaughtExceptionHandler m3312k() {
        return this.f2485c;
    }

    /* JADX INFO: renamed from: a */
    public final int m3313a() {
        return this.f2489g;
    }

    /* JADX INFO: renamed from: b */
    public final int m3314b() {
        return this.f2490h;
    }

    /* JADX INFO: renamed from: c */
    public final BlockingQueue<Runnable> m3315c() {
        return this.f2491i;
    }

    /* JADX INFO: renamed from: d */
    public final int m3316d() {
        return this.f2492j;
    }

    /* synthetic */ ThreadFactoryC0819mc(a aVar, byte b) {
        this(aVar);
    }

    private ThreadFactoryC0819mc(a aVar) {
        if (aVar.f2495a == null) {
            this.f2484b = Executors.defaultThreadFactory();
        } else {
            this.f2484b = aVar.f2495a;
        }
        int i = aVar.f2500f;
        this.f2489g = i;
        int i2 = f2482m;
        this.f2490h = i2;
        if (i2 < i) {
            throw new NullPointerException("maxPoolSize must > corePoolSize!");
        }
        this.f2492j = aVar.f2502h;
        if (aVar.f2503i == null) {
            this.f2491i = new LinkedBlockingQueue(256);
        } else {
            this.f2491i = aVar.f2503i;
        }
        if (TextUtils.isEmpty(aVar.f2497c)) {
            this.f2486d = "amap-threadpool";
        } else {
            this.f2486d = aVar.f2497c;
        }
        this.f2487e = aVar.f2498d;
        this.f2488f = aVar.f2499e;
        this.f2485c = aVar.f2496b;
        this.f2483a = new AtomicLong();
    }

    @Override // java.util.concurrent.ThreadFactory
    public final Thread newThread(final Runnable runnable) {
        new Runnable() { // from class: com.amap.api.col.3sl.mc.1
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    runnable.run();
                } catch (Throwable unused) {
                }
            }
        };
        Thread threadNewThread = m3308g().newThread(runnable);
        if (m3309h() != null) {
            threadNewThread.setName(String.format(m3309h() + "-%d", Long.valueOf(this.f2483a.incrementAndGet())));
        }
        if (m3312k() != null) {
            threadNewThread.setUncaughtExceptionHandler(m3312k());
        }
        if (m3311j() != null) {
            threadNewThread.setPriority(m3311j().intValue());
        }
        if (m3310i() != null) {
            threadNewThread.setDaemon(m3310i().booleanValue());
        }
        return threadNewThread;
    }

    static {
        int iAvailableProcessors = Runtime.getRuntime().availableProcessors();
        f2480k = iAvailableProcessors;
        f2481l = Math.max(2, Math.min(iAvailableProcessors - 1, 4));
        f2482m = (iAvailableProcessors * 2) + 1;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.mc$a */
    /* JADX INFO: compiled from: BasicThreadFactory.java */
    public static class a {

        /* JADX INFO: renamed from: a */
        private ThreadFactory f2495a;

        /* JADX INFO: renamed from: b */
        private Thread.UncaughtExceptionHandler f2496b;

        /* JADX INFO: renamed from: c */
        private String f2497c;

        /* JADX INFO: renamed from: d */
        private Integer f2498d;

        /* JADX INFO: renamed from: e */
        private Boolean f2499e;

        /* JADX INFO: renamed from: f */
        private int f2500f = ThreadFactoryC0819mc.f2481l;

        /* JADX INFO: renamed from: g */
        private int f2501g = ThreadFactoryC0819mc.f2482m;

        /* JADX INFO: renamed from: h */
        private int f2502h = 30;

        /* JADX INFO: renamed from: i */
        private BlockingQueue<Runnable> f2503i;

        /* JADX INFO: renamed from: c */
        private void m3320c() {
            this.f2495a = null;
            this.f2496b = null;
            this.f2497c = null;
            this.f2498d = null;
            this.f2499e = null;
        }

        /* JADX INFO: renamed from: a */
        public final a m3326a() {
            this.f2500f = 1;
            return this;
        }

        /* JADX INFO: renamed from: a */
        public final a m3330a(BlockingQueue<Runnable> blockingQueue) {
            this.f2503i = blockingQueue;
            return this;
        }

        /* JADX INFO: renamed from: a */
        public final a m3328a(String str) {
            if (str == null) {
                throw new NullPointerException("Naming pattern must not be null!");
            }
            this.f2497c = str;
            return this;
        }

        /* JADX INFO: renamed from: a */
        public final a m3329a(Thread.UncaughtExceptionHandler uncaughtExceptionHandler) {
            if (uncaughtExceptionHandler == null) {
                throw new NullPointerException("Uncaught exception handler must not be null!");
            }
            this.f2496b = uncaughtExceptionHandler;
            return this;
        }

        /* JADX INFO: renamed from: a */
        public final a m3327a(int i) {
            if (this.f2500f <= 0) {
                throw new NullPointerException("corePoolSize  must > 0!");
            }
            this.f2501g = i;
            return this;
        }

        /* JADX INFO: renamed from: b */
        public final ThreadFactoryC0819mc m3331b() {
            ThreadFactoryC0819mc threadFactoryC0819mc = new ThreadFactoryC0819mc(this, (byte) 0);
            m3320c();
            return threadFactoryC0819mc;
        }
    }
}
