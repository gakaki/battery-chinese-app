package c.t.m.g;

import java.util.List;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class b4 extends ScheduledThreadPoolExecutor {
    public final ConcurrentHashMap<Integer, Long> a;
    public long b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f81c;

    public b4(int i, int i2, long j, TimeUnit timeUnit, ThreadFactory threadFactory) {
        super(i, threadFactory);
        setKeepAliveTime(j, timeUnit);
        setMaximumPoolSize(i2);
        this.a = new ConcurrentHashMap<>();
        allowCoreThreadTimeOut(true);
    }

    public long a() {
        if (getCompletedTaskCount() > 0) {
            long j = this.f81c;
            if (j > 0) {
                return j / getCompletedTaskCount();
            }
        }
        return 0L;
    }

    @Override // java.util.concurrent.ThreadPoolExecutor
    public void afterExecute(Runnable runnable, Throwable th) {
        Long lRemove;
        super.afterExecute(runnable, th);
        if (runnable == null || (lRemove = this.a.remove(Integer.valueOf(runnable.hashCode()))) == null) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis() - lRemove.longValue();
        this.f81c += jCurrentTimeMillis;
        this.b = Math.max(jCurrentTimeMillis, this.b);
    }

    public long b() {
        return this.b;
    }

    @Override // java.util.concurrent.ThreadPoolExecutor
    public void beforeExecute(Thread thread, Runnable runnable) {
        super.beforeExecute(thread, runnable);
        if (runnable == null) {
            return;
        }
        this.a.put(Integer.valueOf(runnable.hashCode()), Long.valueOf(System.currentTimeMillis()));
    }

    @Override // java.util.concurrent.ScheduledThreadPoolExecutor, java.util.concurrent.ThreadPoolExecutor
    public BlockingQueue<Runnable> getQueue() {
        return super.getQueue();
    }

    @Override // java.util.concurrent.ScheduledThreadPoolExecutor, java.util.concurrent.ThreadPoolExecutor, java.util.concurrent.ExecutorService
    public void shutdown() {
        super.shutdown();
        u4.c("ThreadPool", String.format("thread pool shutdown, AvgCostTime: %d, MaxCostTime: %d, TaskCount: %d, CompletedTaskCount: %d", Long.valueOf(a()), Long.valueOf(b()), Long.valueOf(getTaskCount()), Long.valueOf(getCompletedTaskCount())));
    }

    @Override // java.util.concurrent.ScheduledThreadPoolExecutor, java.util.concurrent.ThreadPoolExecutor, java.util.concurrent.ExecutorService
    public List<Runnable> shutdownNow() {
        u4.c("ThreadPool", String.format("thread pool shutdownNow, AvgCostTime: %d, MaxCostTime: %d, TaskCount: %d, CompletedTaskCount: %d", Long.valueOf(a()), Long.valueOf(b()), Long.valueOf(getTaskCount()), Long.valueOf(getCompletedTaskCount())));
        return super.shutdownNow();
    }
}
