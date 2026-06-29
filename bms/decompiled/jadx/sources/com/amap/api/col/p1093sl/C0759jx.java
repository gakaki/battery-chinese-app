package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Looper;
import java.lang.Thread;
import java.lang.ref.WeakReference;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jx */
/* JADX INFO: compiled from: SDKLogHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0759jx extends C0756ju implements Thread.UncaughtExceptionHandler {

    /* JADX INFO: renamed from: e */
    private static ExecutorService f1896e;

    /* JADX INFO: renamed from: g */
    private static WeakReference<Context> f1898g;

    /* JADX INFO: renamed from: d */
    private Context f1900d;

    /* JADX INFO: renamed from: f */
    private static Set<Integer> f1897f = Collections.synchronizedSet(new HashSet());

    /* JADX INFO: renamed from: h */
    private static final ThreadFactory f1899h = new ThreadFactory() { // from class: com.amap.api.col.3sl.jx.2

        /* JADX INFO: renamed from: a */
        private final AtomicInteger f1904a = new AtomicInteger(1);

        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return new Thread(runnable, "pama#" + this.f1904a.getAndIncrement()) { // from class: com.amap.api.col.3sl.jx.2.1
                @Override // java.lang.Thread, java.lang.Runnable
                public final void run() {
                    try {
                        super.run();
                    } catch (Throwable unused) {
                    }
                }
            };
        }
    };

    /* JADX INFO: renamed from: a */
    public static void m2886a(Context context) {
        if (context == null) {
            return;
        }
        try {
            f1898g = new WeakReference<>(context.getApplicationContext());
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static synchronized C0759jx m2885a(Context context, C0728it c0728it) throws C0715ig {
        try {
            if (c0728it == null) {
                throw new C0715ig("sdk info is null");
            }
            if (c0728it.m2633a() == null || "".equals(c0728it.m2633a())) {
                throw new C0715ig("sdk name is invalid");
            }
            try {
            } catch (Throwable th) {
                th.printStackTrace();
            }
            if (!f1897f.add(Integer.valueOf(c0728it.hashCode()))) {
                return (C0759jx) C0756ju.f1877a;
            }
            if (C0756ju.f1877a == null) {
                C0756ju.f1877a = new C0759jx(context);
            } else {
                C0756ju.f1877a.f1879c = false;
            }
            C0756ju.f1877a.mo2873a(c0728it, C0756ju.f1877a.f1879c);
            return (C0759jx) C0756ju.f1877a;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    /* JADX INFO: renamed from: b */
    public static synchronized void m2891b() {
        try {
            ExecutorService executorService = f1896e;
            if (executorService != null) {
                executorService.shutdown();
            }
            C0781ks.m3000a();
        } catch (Throwable th) {
            th.printStackTrace();
        }
        try {
            if (C0756ju.f1877a != null && Thread.getDefaultUncaughtExceptionHandler() == C0756ju.f1877a && C0756ju.f1877a.f1878b != null) {
                Thread.setDefaultUncaughtExceptionHandler(C0756ju.f1877a.f1878b);
            }
            C0756ju.f1877a = null;
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
    }

    @Override // com.amap.api.col.p1093sl.C0756ju
    /* JADX INFO: renamed from: a */
    protected final void mo2872a(C0728it c0728it, String str, String str2) {
        C0760jy.m2910a(c0728it, this.f1900d, str2, str);
    }

    @Override // com.amap.api.col.p1093sl.C0756ju
    /* JADX INFO: renamed from: a */
    protected final void mo2874a(Throwable th, int i, String str, String str2) {
        C0760jy.m2909a(this.f1900d, th, i, str, str2);
    }

    /* JADX INFO: renamed from: a */
    public static void m2887a(Context context, C0728it c0728it, String str, String str2, String str3) {
        C0760jy.m2905a(context, c0728it, str, 0, str2, str3);
    }

    /* JADX INFO: renamed from: b */
    public static void m2892b(Context context, C0728it c0728it, String str, String str2, String str3) {
        C0760jy.m2905a(context, c0728it, str, 1, str2, str3);
    }

    @Override // com.amap.api.col.p1093sl.C0756ju
    /* JADX INFO: renamed from: a */
    protected final void mo2871a() {
        C0757jv.m2877a(this.f1900d);
    }

    @Override // java.lang.Thread.UncaughtExceptionHandler
    public final void uncaughtException(Thread thread, Throwable th) {
        if (th == null) {
            return;
        }
        mo2874a(th, 0, null, null);
        if (this.f1878b != null) {
            try {
                Thread.setDefaultUncaughtExceptionHandler(this.f1878b);
            } catch (Throwable unused) {
            }
            this.f1878b.uncaughtException(thread, th);
        }
    }

    @Override // com.amap.api.col.p1093sl.C0756ju
    /* JADX INFO: renamed from: a */
    protected final void mo2873a(final C0728it c0728it, final boolean z) {
        try {
            C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.jx.1
                @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                public final void runTask() {
                    try {
                        synchronized (Looper.getMainLooper()) {
                            C0757jv.m2879a(c0728it);
                        }
                        if (z) {
                            C0760jy.m2903a(C0759jx.this.f1900d);
                        }
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
            });
        } catch (RejectedExecutionException unused) {
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m2898b(Throwable th, String str, String str2) {
        if (th == null) {
            return;
        }
        try {
            mo2874a(th, 1, str, str2);
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
    }

    private C0759jx(Context context) {
        this.f1900d = context;
        try {
            this.f1878b = Thread.getDefaultUncaughtExceptionHandler();
            if (this.f1878b == null) {
                Thread.setDefaultUncaughtExceptionHandler(this);
                this.f1879c = true;
                return;
            }
            String string = this.f1878b.toString();
            if (!string.startsWith("com.amap.apis.utils.core.dynamiccore") && (string.indexOf("com.amap.api") != -1 || string.indexOf("com.loc") != -1)) {
                this.f1879c = false;
            } else {
                Thread.setDefaultUncaughtExceptionHandler(this);
                this.f1879c = true;
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: c */
    public static void m2894c() {
        WeakReference<Context> weakReference = f1898g;
        if (weakReference != null && weakReference.get() != null) {
            C0757jv.m2877a(f1898g.get());
        } else if (C0756ju.f1877a != null) {
            C0756ju.f1877a.mo2871a();
        }
    }

    /* JADX INFO: renamed from: c */
    public static void m2895c(Throwable th, String str, String str2) {
        try {
            if (C0756ju.f1877a != null) {
                C0756ju.f1877a.mo2874a(th, 1, str, str2);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2889a(C0728it c0728it, String str, String str2, String str3, String str4) {
        m2890a(c0728it, str, str2, str3, "", str4);
    }

    /* JADX INFO: renamed from: a */
    public static void m2890a(C0728it c0728it, String str, String str2, String str3, String str4, String str5) {
        try {
            if (C0756ju.f1877a != null) {
                C0756ju.f1877a.mo2872a(c0728it, "path:" + str + ",type:" + str2 + ",gsid:" + str3 + ",csid:" + str4 + ",code:" + str5, "networkError");
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    public static void m2893b(C0728it c0728it, String str, String str2) {
        try {
            if (C0756ju.f1877a != null) {
                C0756ju.f1877a.mo2872a(c0728it, str, str2);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2888a(C0728it c0728it, String str, C0715ig c0715ig) {
        if (c0715ig != null) {
            m2890a(c0728it, str, c0715ig.m2397c(), c0715ig.m2398d(), c0715ig.m2399e(), c0715ig.m2396b());
        }
    }

    @Deprecated
    /* JADX INFO: renamed from: d */
    public static synchronized ExecutorService m2896d() {
        try {
            ExecutorService executorService = f1896e;
            if (executorService == null || executorService.isShutdown()) {
                f1896e = new ThreadPoolExecutor(1, 1, 0L, TimeUnit.MILLISECONDS, new LinkedBlockingQueue(256), f1899h);
            }
        } catch (Throwable unused) {
        }
        return f1896e;
    }

    /* JADX INFO: renamed from: e */
    public static synchronized C0759jx m2897e() {
        return (C0759jx) C0756ju.f1877a;
    }
}
