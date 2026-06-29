package c.t.m.g;

import java.lang.Thread;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class i5 {
    public static final byte[] a = new byte[0];
    public static final List<Thread> b = new CopyOnWriteArrayList();

    public static void a(Thread... threadArr) {
        synchronized (a) {
            for (Thread thread : threadArr) {
                if (thread != null) {
                    List<Thread> list = b;
                    if (!list.contains(thread)) {
                        list.add(thread);
                        u4.a("TxThreadMonitorUtil", "add monitor thread: " + thread.getName() + "," + thread.getId());
                    }
                }
            }
        }
    }

    public static void b(Thread... threadArr) {
        synchronized (a) {
            for (Thread thread : threadArr) {
                if (thread != null) {
                    List<Thread> list = b;
                    if (list.contains(thread)) {
                        list.remove(thread);
                        u4.a("TxThreadMonitorUtil", "remove monitor thread: " + thread.getName() + "," + thread.getId());
                    }
                }
            }
        }
    }

    public static void a() {
        synchronized (a) {
            b.clear();
        }
    }

    public static List<Thread> b() {
        return b;
    }

    public static boolean a(Thread thread) {
        try {
            Thread.State state = thread.getState();
            if (state == Thread.State.BLOCKED || state == Thread.State.TIMED_WAITING) {
                return false;
            }
            return state != Thread.State.TERMINATED;
        } catch (Throwable th) {
            u4.a("TxThreadMonitorUtil", "", th);
            return true;
        }
    }
}
