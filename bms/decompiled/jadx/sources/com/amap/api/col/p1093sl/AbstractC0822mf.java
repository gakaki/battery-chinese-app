package com.amap.api.col.p1093sl;

import com.amap.api.col.p1093sl.AbstractRunnableC0821me;
import com.taobao.weex.common.Constants;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Executor;
import java.util.concurrent.Future;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: renamed from: com.amap.api.col.3sl.mf */
/* JADX INFO: compiled from: BasePool.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0822mf {

    /* JADX INFO: renamed from: a */
    protected ThreadPoolExecutor f2507a;

    /* JADX INFO: renamed from: c */
    private ConcurrentHashMap<AbstractRunnableC0821me, Future<?>> f2509c = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: b */
    protected AbstractRunnableC0821me.a f2508b = new AbstractRunnableC0821me.a() { // from class: com.amap.api.col.3sl.mf.1
        @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me.a
        /* JADX INFO: renamed from: a */
        public final void mo3336a(AbstractRunnableC0821me abstractRunnableC0821me) {
            AbstractC0822mf.this.m3342a(abstractRunnableC0821me, false);
        }

        @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me.a
        /* JADX INFO: renamed from: b */
        public final void mo3337b(AbstractRunnableC0821me abstractRunnableC0821me) {
            AbstractC0822mf.this.m3342a(abstractRunnableC0821me, true);
        }
    };

    /* JADX INFO: renamed from: d */
    public final Executor m3343d() {
        return this.f2507a;
    }

    /* JADX INFO: renamed from: b */
    private synchronized boolean m3339b(AbstractRunnableC0821me abstractRunnableC0821me) {
        boolean zContainsKey;
        try {
            zContainsKey = this.f2509c.containsKey(abstractRunnableC0821me);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "TPool", "contain");
            th.printStackTrace();
            zContainsKey = false;
        }
        return zContainsKey;
    }

    /* JADX INFO: renamed from: a */
    private synchronized void m3338a(AbstractRunnableC0821me abstractRunnableC0821me, Future<?> future) {
        try {
            this.f2509c.put(abstractRunnableC0821me, future);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "TPool", "addQueue");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    protected final synchronized void m3342a(AbstractRunnableC0821me abstractRunnableC0821me, boolean z) {
        try {
            Future<?> futureRemove = this.f2509c.remove(abstractRunnableC0821me);
            if (z && futureRemove != null) {
                futureRemove.cancel(true);
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "TPool", "removeQueue");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3341a(AbstractRunnableC0821me abstractRunnableC0821me) {
        ThreadPoolExecutor threadPoolExecutor;
        if (m3339b(abstractRunnableC0821me) || (threadPoolExecutor = this.f2507a) == null || threadPoolExecutor.isShutdown()) {
            return;
        }
        abstractRunnableC0821me.f2506f = this.f2508b;
        try {
            Future<?> futureSubmit = this.f2507a.submit(abstractRunnableC0821me);
            if (futureSubmit == null) {
                return;
            }
            m3338a(abstractRunnableC0821me, futureSubmit);
        } catch (RejectedExecutionException e) {
            C0759jx.m2895c(e, "TPool", "addTask");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3340a(long j, TimeUnit timeUnit) {
        try {
            ThreadPoolExecutor threadPoolExecutor = this.f2507a;
            if (threadPoolExecutor != null) {
                threadPoolExecutor.awaitTermination(j, timeUnit);
            }
        } catch (InterruptedException unused) {
        }
    }

    /* JADX INFO: renamed from: e */
    public final void m3344e() {
        try {
            Iterator<Map.Entry<AbstractRunnableC0821me, Future<?>>> it = this.f2509c.entrySet().iterator();
            while (it.hasNext()) {
                Future<?> future = this.f2509c.get(it.next().getKey());
                if (future != null) {
                    try {
                        future.cancel(true);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
            this.f2509c.clear();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "TPool", Constants.Event.SLOT_LIFECYCLE.DESTORY);
            th.printStackTrace();
        }
        ThreadPoolExecutor threadPoolExecutor = this.f2507a;
        if (threadPoolExecutor != null) {
            threadPoolExecutor.shutdown();
        }
    }
}
