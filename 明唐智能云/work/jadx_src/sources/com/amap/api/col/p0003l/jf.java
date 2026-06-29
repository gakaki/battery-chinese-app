package com.amap.api.col.p0003l;

import com.amap.api.col.p0003l.je;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Executor;
import java.util.concurrent.Future;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: BasePool.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class jf {
    protected ThreadPoolExecutor a;
    private ConcurrentHashMap<je, Future<?>> c = new ConcurrentHashMap<>();
    protected je.a b = new je.a() { // from class: com.amap.api.col.3l.jf.1
        @Override // com.amap.api.col.3l.je.a
        public final void a(je jeVar) {
            jf.this.a(jeVar, false);
        }

        @Override // com.amap.api.col.3l.je.a
        public final void b(je jeVar) {
            jf.this.a(jeVar, true);
        }
    };

    private synchronized boolean b(je jeVar) {
        boolean zContainsKey;
        try {
            zContainsKey = this.c.containsKey(jeVar);
        } catch (Throwable th) {
            gy.b(th, "TPool", "contain");
            th.printStackTrace();
            zContainsKey = false;
        }
        return zContainsKey;
    }

    private synchronized void a(je jeVar, Future<?> future) {
        try {
            this.c.put(jeVar, future);
        } catch (Throwable th) {
            gy.b(th, "TPool", "addQueue");
            th.printStackTrace();
        }
    }

    protected final synchronized void a(je jeVar, boolean z) {
        try {
            Future<?> futureRemove = this.c.remove(jeVar);
            if (z && futureRemove != null) {
                futureRemove.cancel(true);
            }
        } catch (Throwable th) {
            gy.b(th, "TPool", "removeQueue");
            th.printStackTrace();
        }
    }

    public final void a(je jeVar) {
        ThreadPoolExecutor threadPoolExecutor;
        if (b(jeVar) || (threadPoolExecutor = this.a) == null || threadPoolExecutor.isShutdown()) {
            return;
        }
        jeVar.f = this.b;
        try {
            Future<?> futureSubmit = this.a.submit(jeVar);
            if (futureSubmit == null) {
                return;
            }
            a(jeVar, futureSubmit);
        } catch (RejectedExecutionException e) {
            gy.b(e, "TPool", "addTask");
        }
    }

    public final Executor d() {
        return this.a;
    }

    public final void a(long j, TimeUnit timeUnit) {
        try {
            if (this.a != null) {
                this.a.awaitTermination(j, timeUnit);
            }
        } catch (InterruptedException unused) {
        }
    }

    public final void e() {
        try {
            Iterator<Map.Entry<je, Future<?>>> it = this.c.entrySet().iterator();
            while (it.hasNext()) {
                Future<?> future = this.c.get(it.next().getKey());
                if (future != null) {
                    try {
                        future.cancel(true);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
            this.c.clear();
        } catch (Throwable th) {
            gy.b(th, "TPool", "destroy");
            th.printStackTrace();
        }
        ThreadPoolExecutor threadPoolExecutor = this.a;
        if (threadPoolExecutor != null) {
            threadPoolExecutor.shutdown();
        }
    }
}
