package com.alibaba.mtl.appmonitor.c;

import com.alibaba.mtl.appmonitor.c.b;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: compiled from: ReuseItemPool.java */
/* JADX INFO: loaded from: classes.dex */
public class c<T extends b> {
    private static AtomicLong c = new AtomicLong(0);
    private static AtomicLong d = new AtomicLong(0);
    private final int m = 20;
    private Integer b = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private AtomicLong f150a = new AtomicLong(0);

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private AtomicLong f152b = new AtomicLong(0);
    private ConcurrentLinkedQueue<T> a = new ConcurrentLinkedQueue<>();

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private Set<Integer> f151b = new HashSet();

    public T a() {
        c.getAndIncrement();
        this.f150a.getAndIncrement();
        T tPoll = this.a.poll();
        if (tPoll != null) {
            this.f151b.remove(Integer.valueOf(System.identityHashCode(tPoll)));
            this.f152b.getAndIncrement();
            d.getAndIncrement();
        }
        return tPoll;
    }

    public void a(T t) {
        t.clean();
        if (this.a.size() < 20) {
            synchronized (this.f151b) {
                int iIdentityHashCode = System.identityHashCode(t);
                if (!this.f151b.contains(Integer.valueOf(iIdentityHashCode))) {
                    this.f151b.add(Integer.valueOf(iIdentityHashCode));
                    this.a.offer(t);
                }
            }
        }
    }
}
