package com.amap.api.col.s;

import com.amap.api.col.s.ey;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Future;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;

/* JADX INFO: compiled from: BasePool.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class ez {
    protected ThreadPoolExecutor a;
    private ConcurrentHashMap<ey, Future<?>> c = new ConcurrentHashMap<>();
    protected ey.a b = new ey.a() { // from class: com.amap.api.col.s.ez.1
        @Override // com.amap.api.col.s.ey.a
        public final void a(ey eyVar) {
            ez.this.a(eyVar);
        }
    };

    private synchronized boolean c(ey eyVar) {
        boolean zContainsKey;
        try {
            zContainsKey = this.c.containsKey(eyVar);
        } catch (Throwable th) {
            df.c(th, "TPool", "contain");
            th.printStackTrace();
            zContainsKey = false;
        }
        return zContainsKey;
    }

    private synchronized void a(ey eyVar, Future<?> future) {
        try {
            this.c.put(eyVar, future);
        } catch (Throwable th) {
            df.c(th, "TPool", "addQueue");
            th.printStackTrace();
        }
    }

    protected final synchronized void a(ey eyVar) {
        try {
            this.c.remove(eyVar);
        } catch (Throwable th) {
            df.c(th, "TPool", "removeQueue");
            th.printStackTrace();
        }
    }

    public final void b(ey eyVar) {
        ThreadPoolExecutor threadPoolExecutor;
        if (c(eyVar) || (threadPoolExecutor = this.a) == null || threadPoolExecutor.isShutdown()) {
            return;
        }
        eyVar.e = this.b;
        try {
            Future<?> futureSubmit = this.a.submit(eyVar);
            if (futureSubmit == null) {
                return;
            }
            a(eyVar, futureSubmit);
        } catch (RejectedExecutionException e) {
            df.c(e, "TPool", "addTask");
        }
    }
}
