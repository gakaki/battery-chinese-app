package com.amap.api.col.s;

import android.content.Context;
import android.os.Looper;
import java.lang.Thread;
import java.lang.ref.WeakReference;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: compiled from: SDKLogHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class df extends dc implements Thread.UncaughtExceptionHandler {
    private static WeakReference<Context> f;
    private Context d;
    private static Set<Integer> e = Collections.synchronizedSet(new HashSet());
    private static final ThreadFactory g = new ThreadFactory() { // from class: com.amap.api.col.s.df.2
        private final AtomicInteger a = new AtomicInteger(1);

        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return new Thread(runnable, "pama#" + this.a.getAndIncrement()) { // from class: com.amap.api.col.s.df.2.1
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

    public static synchronized df a(Context context, ch chVar) throws bv {
        try {
            if (chVar == null) {
                throw new bv("sdk info is null");
            }
            if (chVar.b() == null || "".equals(chVar.b())) {
                throw new bv("sdk name is invalid");
            }
            try {
            } catch (Throwable th) {
                th.printStackTrace();
            }
            if (!e.add(Integer.valueOf(chVar.hashCode()))) {
                return (df) dc.a;
            }
            if (dc.a == null) {
                dc.a = new df(context);
            } else {
                dc.a.c = false;
            }
            dc.a.a(chVar, dc.a.c);
            return (df) dc.a;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    @Override // com.amap.api.col.s.dc
    protected final void a(ch chVar, String str, String str2) {
        dg.a(chVar, this.d, str2, str);
    }

    @Override // com.amap.api.col.s.dc
    protected final void a(Throwable th, int i, String str, String str2) {
        dg.a(this.d, th, i, str, str2);
    }

    @Override // com.amap.api.col.s.dc
    protected final void a() {
        dd.a(this.d);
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

    @Override // com.amap.api.col.s.dc
    protected final void a(final ch chVar, final boolean z) {
        try {
            ex.a().b(new ey() { // from class: com.amap.api.col.s.df.1
                @Override // com.amap.api.col.s.ey
                public final void a() {
                    try {
                        synchronized (Looper.getMainLooper()) {
                            dd.a(chVar);
                        }
                        if (z) {
                            dg.a(df.this.d);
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

    public final void b(Throwable th, String str, String str2) {
        if (th == null) {
            return;
        }
        try {
            a(th, 1, str, str2);
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
    }

    private df(Context context) {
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

    public static void b() {
        WeakReference<Context> weakReference = f;
        if (weakReference != null && weakReference.get() != null) {
            dd.a(f.get());
        } else if (dc.a != null) {
            dc.a.a();
        }
    }

    public static void c(Throwable th, String str, String str2) {
        try {
            if (dc.a != null) {
                dc.a.a(th, 1, str, str2);
            }
        } catch (Throwable unused) {
        }
    }

    public static void a(ch chVar, String str, String str2, String str3, String str4) {
        a(chVar, str, str2, str3, "", str4);
    }

    public static void a(ch chVar, String str, String str2, String str3, String str4, String str5) {
        try {
            if (dc.a != null) {
                dc.a.a(chVar, "path:" + str + ",type:" + str2 + ",gsid:" + str3 + ",csid:" + str4 + ",code:" + str5, "networkError");
            }
        } catch (Throwable unused) {
        }
    }

    public static void b(ch chVar, String str, String str2) {
        try {
            if (dc.a != null) {
                dc.a.a(chVar, str, str2);
            }
        } catch (Throwable unused) {
        }
    }

    public static void a(ch chVar, String str, bv bvVar) {
        a(chVar, str, bvVar.c(), bvVar.d(), bvVar.e(), bvVar.b());
    }

    public static synchronized df c() {
        return (df) dc.a;
    }
}
