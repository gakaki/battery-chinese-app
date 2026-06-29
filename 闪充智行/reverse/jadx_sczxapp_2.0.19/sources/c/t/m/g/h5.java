package c.t.m.g;

import com.taobao.weex.el.parse.Operators;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class h5 {
    public static final AtomicLong a = new AtomicLong();
    public static final a b = new a("TxLocThPool");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile b4 f123c = null;
    public static final Hashtable<Integer, b4> d = new Hashtable<>();
    public static final Hashtable<ScheduledFuture<?>, r4> e;
    public static volatile long f;

    /* JADX INFO: compiled from: TML */
    public static class a implements ThreadFactory {
        public static final Set<Thread> b = new CopyOnWriteArraySet();
        public final String a;

        public a(String str) {
            this.a = str + Operators.SUB;
        }

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            Thread thread = new Thread(null, runnable, this.a, 0L);
            thread.setName(this.a + thread.getId());
            Set<Thread> set = b;
            set.add(thread);
            int size = set.size();
            for (Thread thread2 : set) {
                if (!thread2.isAlive() && thread2 != thread) {
                    b.remove(thread2);
                }
            }
            int size2 = b.size();
            u4.c("ThreadPoolUtil", "create newThread: " + thread.getName() + ", curThreadSetSize=" + size2 + ", add 1, clear " + (size2 - size));
            return thread;
        }
    }

    static {
        c();
        e = new Hashtable<>();
        f = 0L;
    }

    public static void a(r4 r4Var) {
        a(r4Var, 0L);
    }

    public static void b(r4 r4Var) {
        if (r4Var == null) {
            return;
        }
        r4Var.a(a.getAndIncrement());
        r4Var.b(System.currentTimeMillis());
    }

    public static synchronized void c() {
        if (f123c == null) {
            f123c = new b4(10, 10, 30L, TimeUnit.SECONDS, b);
            f123c.allowCoreThreadTimeOut(true);
        }
    }

    public static long d(int i) {
        if (i != 102) {
            return f123c.getCompletedTaskCount();
        }
        Iterator<b4> it = d.values().iterator();
        int completedTaskCount = 0;
        while (it.hasNext()) {
            completedTaskCount = (int) (((long) completedTaskCount) + it.next().getCompletedTaskCount());
        }
        return completedTaskCount;
    }

    public static long e(int i) {
        if (i != 102) {
            return f123c.b();
        }
        Iterator<b4> it = d.values().iterator();
        long jMax = 0;
        while (it.hasNext()) {
            jMax = Math.max(jMax, it.next().b());
        }
        return jMax;
    }

    public static long f(int i) {
        if (i != 102) {
            return a(f123c);
        }
        Iterator<b4> it = d.values().iterator();
        long jMax = 0;
        while (it.hasNext()) {
            jMax = Math.max(a(it.next()), jMax);
        }
        return jMax;
    }

    public static int g(int i) {
        if (i != 102) {
            return f123c.getQueue().size();
        }
        Iterator<b4> it = d.values().iterator();
        int size = 0;
        while (it.hasNext()) {
            size += it.next().getQueue().size();
        }
        return size;
    }

    public static synchronized b4 h(int i) {
        b4 b4Var;
        Hashtable<Integer, b4> hashtable = d;
        b4Var = hashtable.get(Integer.valueOf(i));
        if (b4Var == null) {
            b4 b4Var2 = new b4(1, 1, 3L, TimeUnit.MINUTES, b);
            b4Var2.allowCoreThreadTimeOut(true);
            hashtable.put(Integer.valueOf(i), b4Var2);
            b4Var = b4Var2;
        }
        return b4Var;
    }

    public static long i(int i) {
        if (i != 102) {
            return f123c.getTaskCount();
        }
        Iterator<b4> it = d.values().iterator();
        long taskCount = 0;
        while (it.hasNext()) {
            taskCount += it.next().getTaskCount();
        }
        return taskCount;
    }

    public static ScheduledFuture<?> a(r4 r4Var, long j) {
        if (r4Var == null) {
            return null;
        }
        b(r4Var);
        if (j <= 0) {
            f123c.execute(r4Var);
            return null;
        }
        ScheduledFuture<?> scheduledFutureSchedule = f123c.schedule(r4Var, j, TimeUnit.MILLISECONDS);
        a(scheduledFutureSchedule, r4Var);
        return scheduledFutureSchedule;
    }

    public static int b() {
        Iterator it = a.b.iterator();
        int i = 0;
        while (it.hasNext()) {
            if (((Thread) it.next()).isAlive()) {
                i++;
            }
        }
        return i;
    }

    public static long b(int i) {
        if (i == 102) {
            Iterator<b4> it = d.values().iterator();
            long jMax = 0;
            while (it.hasNext()) {
                jMax = Math.max(jMax, it.next().a());
            }
            return jMax;
        }
        return f123c.a();
    }

    public static long c(int i) {
        long size;
        long jB;
        if (i == 102) {
            size = 0;
            jB = 0;
            for (b4 b4Var : d.values()) {
                size += (long) b4Var.getQueue().size();
                jB += b(b4Var);
            }
        } else {
            size = f123c.getQueue().size();
            jB = b(f123c);
        }
        long j = size > 0 ? jB / size : 0L;
        if (u4.a()) {
            u4.c("ThreadPoolUtil", "sumTime:" + jB + ", size: " + size + ", avgWaitTime: " + j);
        }
        return j;
    }

    public static void a(int i, r4 r4Var) {
        a(i, r4Var, 0L);
    }

    public static ScheduledFuture<?> a(int i, r4 r4Var, long j) {
        if (r4Var == null) {
            return null;
        }
        b(r4Var);
        b4 b4VarH = h(i);
        if (j <= 0) {
            b4VarH.execute(r4Var);
            return null;
        }
        ScheduledFuture<?> scheduledFutureSchedule = b4VarH.schedule(r4Var, j, TimeUnit.MILLISECONDS);
        a(scheduledFutureSchedule, r4Var);
        return scheduledFutureSchedule;
    }

    public static long b(b4 b4Var) {
        a();
        long jCurrentTimeMillis = System.currentTimeMillis();
        Iterator it = b4Var.getQueue().iterator();
        long j = 0;
        while (it.hasNext()) {
            ScheduledFuture scheduledFuture = (ScheduledFuture) ((Runnable) it.next());
            r4 r4Var = e.get(scheduledFuture);
            if (!scheduledFuture.isDone() && r4Var != null) {
                long jA = jCurrentTimeMillis - r4Var.a();
                r4Var.c(jA);
                j += jA;
            }
        }
        return j;
    }

    public static int a(int i) {
        int activeCount = f123c.getActiveCount();
        if (i == 102) {
            Iterator<b4> it = d.values().iterator();
            activeCount = 0;
            while (it.hasNext()) {
                activeCount += it.next().getActiveCount();
            }
        }
        return activeCount;
    }

    public static long a(b4 b4Var) {
        b(b4Var);
        Iterator it = b4Var.getQueue().iterator();
        long jMax = 0;
        while (it.hasNext()) {
            ScheduledFuture scheduledFuture = (ScheduledFuture) ((Runnable) it.next());
            r4 r4Var = e.get(scheduledFuture);
            if (!scheduledFuture.isDone() && r4Var != null) {
                jMax = Math.max(r4Var.b(), jMax);
            }
        }
        return jMax;
    }

    public static void a(ScheduledFuture<?> scheduledFuture, r4 r4Var) {
        e.put(scheduledFuture, r4Var);
        a();
    }

    public static void a() {
        try {
            Hashtable<ScheduledFuture<?>, r4> hashtable = e;
            if (hashtable.isEmpty()) {
                return;
            }
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (Math.abs(jCurrentTimeMillis - f) < 500) {
                return;
            }
            f = jCurrentTimeMillis;
            Iterator<Map.Entry<ScheduledFuture<?>, r4>> it = hashtable.entrySet().iterator();
            while (it.hasNext()) {
                if (it.next().getKey().isDone()) {
                    it.remove();
                }
            }
        } catch (Throwable th) {
            if (u4.a()) {
                u4.a("ThreadPoolUtil", "clearTaskMapDoneTask() error.", th);
            }
        }
    }
}
