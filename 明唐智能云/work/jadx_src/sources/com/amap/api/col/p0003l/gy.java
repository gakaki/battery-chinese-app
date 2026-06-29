package com.amap.api.col.p0003l;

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

/* JADX INFO: compiled from: SDKLogHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class gy extends gv implements Thread.UncaughtExceptionHandler {
    private static ExecutorService e;
    private static WeakReference<Context> g;
    private Context d;
    private static Set<Integer> f = Collections.synchronizedSet(new HashSet());
    private static final ThreadFactory h = new ThreadFactory() { // from class: com.amap.api.col.3l.gy.2
        private final AtomicInteger a = new AtomicInteger(1);

        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return new Thread(runnable, "pama#" + this.a.getAndIncrement()) { // from class: com.amap.api.col.3l.gy.2.1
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

    public static void a(Context context) {
        if (context == null) {
            return;
        }
        try {
            g = new WeakReference<>(context.getApplicationContext());
        } catch (Throwable unused) {
        }
    }

    public static synchronized gy a(Context context, fu fuVar) throws fi {
        try {
            if (fuVar == null) {
                throw new fi("sdk info is null");
            }
            if (fuVar.a() == null || "".equals(fuVar.a())) {
                throw new fi("sdk name is invalid");
            }
            try {
            } catch (Throwable th) {
                th.printStackTrace();
            }
            if (!f.add(Integer.valueOf(fuVar.hashCode()))) {
                return (gy) gv.a;
            }
            if (gv.a == null) {
                gv.a = new gy(context);
            } else {
                gv.a.c = false;
            }
            gv.a.a(fuVar, gv.a.c);
            return (gy) gv.a;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public static synchronized void b() {
        try {
            if (e != null) {
                e.shutdown();
            }
            ht.a();
        } catch (Throwable th) {
            th.printStackTrace();
        }
        try {
            if (gv.a != null && Thread.getDefaultUncaughtExceptionHandler() == gv.a && gv.a.b != null) {
                Thread.setDefaultUncaughtExceptionHandler(gv.a.b);
            }
            gv.a = null;
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
    }

    @Override // com.amap.api.col.p0003l.gv
    protected final void a(fu fuVar, String str, String str2) {
        gz.a(fuVar, this.d, str2, str);
    }

    @Override // com.amap.api.col.p0003l.gv
    protected final void a(Throwable th, int i, String str, String str2) {
        gz.a(this.d, th, i, str, str2);
    }

    public static void a(Context context, fu fuVar, String str, String str2, String str3) {
        gz.a(context, fuVar, str, 0, str2, str3);
    }

    public static void b(Context context, fu fuVar, String str, String str2, String str3) {
        gz.a(context, fuVar, str, 1, str2, str3);
    }

    @Override // com.amap.api.col.p0003l.gv
    protected final void a() {
        gw.a(this.d);
    }

    @Override // java.lang.Thread.UncaughtExceptionHandler
    public final void uncaughtException(Thread thread, Throwable th) {
        if (th == null) {
            return;
        }
        a(th, 0, null, null);
        if (this.b != null) {
            try {
                Thread.setDefaultUncaughtExceptionHandler(this.b);
            } catch (Throwable unused) {
            }
            this.b.uncaughtException(thread, th);
        }
    }

    @Override // com.amap.api.col.p0003l.gv
    protected final void a(final fu fuVar, final boolean z) {
        try {
            jd.a().a(new je() { // from class: com.amap.api.col.3l.gy.1
                @Override // com.amap.api.col.p0003l.je
                public final void runTask() {
                    try {
                        synchronized (Looper.getMainLooper()) {
                            gw.a(fuVar);
                        }
                        if (z) {
                            gz.a(gy.this.d);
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

    private gy(Context context) {
        this.d = context;
        try {
            this.b = Thread.getDefaultUncaughtExceptionHandler();
            if (this.b == null) {
                Thread.setDefaultUncaughtExceptionHandler(this);
                this.c = true;
                return;
            }
            String string = this.b.toString();
            if (!string.startsWith("com.amap.apis.utils.core.dynamiccore") && (string.indexOf("com.amap.api") != -1 || string.indexOf("com.loc") != -1)) {
                this.c = false;
            } else {
                Thread.setDefaultUncaughtExceptionHandler(this);
                this.c = true;
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public static void c() {
        WeakReference<Context> weakReference = g;
        if (weakReference != null && weakReference.get() != null) {
            gw.a(g.get());
        } else if (gv.a != null) {
            gv.a.a();
        }
    }

    public static void b(Throwable th, String str, String str2) {
        try {
            if (gv.a != null) {
                gv.a.a(th, 1, str, str2);
            }
        } catch (Throwable unused) {
        }
    }

    public static void a(fu fuVar, String str, String str2, String str3, String str4) {
        a(fuVar, str, str2, str3, "", str4);
    }

    public static void a(fu fuVar, String str, String str2, String str3, String str4, String str5) {
        try {
            if (gv.a != null) {
                gv.a.a(fuVar, "path:" + str + ",type:" + str2 + ",gsid:" + str3 + ",csid:" + str4 + ",code:" + str5, "networkError");
            }
        } catch (Throwable unused) {
        }
    }

    public static void b(fu fuVar, String str, String str2) {
        try {
            if (gv.a != null) {
                gv.a.a(fuVar, str, str2);
            }
        } catch (Throwable unused) {
        }
    }

    public static void a(fu fuVar, String str, fi fiVar) {
        if (fiVar != null) {
            a(fuVar, str, fiVar.c(), fiVar.d(), fiVar.e(), fiVar.b());
        }
    }

    @Deprecated
    public static synchronized ExecutorService d() {
        try {
            if (e == null || e.isShutdown()) {
                e = new ThreadPoolExecutor(1, 1, 0L, TimeUnit.MILLISECONDS, new LinkedBlockingQueue(256), h);
            }
        } catch (Throwable unused) {
        }
        return e;
    }
}
