package com.igexin.base.scheduler;

import android.text.TextUtils;
import com.igexin.base.scheduler.b;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements b.InterfaceC0080b, c {
    private b a;
    private Map<BaseTask, ScheduledFuture> b = new ConcurrentHashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Set<String> f537c = new HashSet();
    private final Map<String, LinkedBlockingQueue<BaseTask>> d = new HashMap();

    public a() {
        b bVar = new b();
        this.a = bVar;
        bVar.a = this;
    }

    private ScheduledFuture b(BaseTask baseTask) {
        BaseTask baseTask2;
        ScheduledFuture<?> scheduledFutureSchedule;
        ScheduledFuture scheduledFuture = this.b.get(baseTask);
        if (scheduledFuture != null) {
            if (scheduledFuture.cancel(false)) {
                this.b.remove(baseTask);
            }
            BlockingQueue<Runnable> queue = this.a.getQueue();
            if (queue != null) {
                queue.remove(scheduledFuture);
            }
        }
        long initDelay = baseTask.getInitDelay();
        if (baseTask.isPeriodic()) {
            long period = baseTask.getPeriod();
            if (period > 0) {
                baseTask2 = baseTask;
                scheduledFutureSchedule = this.a.scheduleAtFixedRate(baseTask2, initDelay, period, TimeUnit.MILLISECONDS);
            } else {
                baseTask2 = baseTask;
                scheduledFutureSchedule = this.a.scheduleWithFixedDelay(baseTask2, initDelay, -period, TimeUnit.MILLISECONDS);
            }
        } else {
            baseTask2 = baseTask;
            scheduledFutureSchedule = this.a.schedule(baseTask2, initDelay, TimeUnit.MILLISECONDS);
        }
        this.b.put(baseTask2, scheduledFutureSchedule);
        return scheduledFutureSchedule;
    }

    @Override // com.igexin.base.scheduler.b.InterfaceC0080b
    public final synchronized void a(BaseTask baseTask) {
        try {
            this.b.remove(baseTask);
            String groupName = baseTask.getGroupName();
            if (!TextUtils.isEmpty(groupName)) {
                LinkedBlockingQueue<BaseTask> linkedBlockingQueue = this.d.get(groupName);
                if (linkedBlockingQueue != null && linkedBlockingQueue.size() > 0) {
                    b(linkedBlockingQueue.poll());
                    return;
                }
                this.f537c.remove(groupName);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.igexin.base.scheduler.c
    public final void execute(BaseTask baseTask) {
        try {
            baseTask.onRunTask();
            baseTask.done();
        } catch (Throwable th) {
            baseTask.onException(th);
        }
    }

    @Override // com.igexin.base.scheduler.c
    public final synchronized void submit(BaseTask baseTask) {
        try {
            String groupName = baseTask.getGroupName();
            boolean zOffer = false;
            if (!TextUtils.isEmpty(groupName)) {
                if (this.f537c.contains(groupName)) {
                    if (this.d.get(groupName) == null) {
                        this.d.put(groupName, new LinkedBlockingQueue<>());
                    }
                    zOffer = this.d.get(groupName).offer(baseTask);
                } else {
                    this.f537c.add(groupName);
                }
            }
            if (zOffer) {
                return;
            }
            b(baseTask);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
