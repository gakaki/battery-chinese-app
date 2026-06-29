package c.t.m.g;

import android.os.HandlerThread;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class l4 {
    public static ConcurrentHashMap<String, HandlerThread> a = new ConcurrentHashMap<>();
    public static ConcurrentHashMap<String, Integer> b = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static ConcurrentHashMap<String, Long> f139c = new ConcurrentHashMap<>();

    /* JADX INFO: compiled from: TML */
    public class a extends r4 {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Runnable f140c;

        public a(Runnable runnable) {
            this.f140c = runnable;
        }

        @Override // c.t.m.g.r4
        public void c() {
            this.f140c.run();
        }
    }

    public static synchronized HandlerThread a(String str) {
        return a.get(str);
    }

    public static void b(String str) {
        a(str, 0L);
    }

    public static synchronized HandlerThread c(String str) {
        return a(str, 0);
    }

    public static synchronized HandlerThread a(String str, int i) {
        HandlerThread handlerThread;
        handlerThread = a.get(str);
        if (handlerThread == null) {
            handlerThread = new HandlerThread(str, i);
            handlerThread.start();
            a.put(str, handlerThread);
            b.put(str, 1);
        } else {
            ConcurrentHashMap<String, Integer> concurrentHashMap = b;
            concurrentHashMap.put(str, Integer.valueOf(concurrentHashMap.get(str).intValue() + 1));
        }
        return handlerThread;
    }

    public static synchronized void a(String str, long j) {
        if (b.containsKey(str)) {
            int iIntValue = b.get(str).intValue() - 1;
            if (iIntValue == 0) {
                b.remove(str);
                i5.b(a.get(str));
                HandlerThread handlerThreadRemove = a.remove(str);
                if (f139c.containsKey(str)) {
                    j = Math.max(j, f139c.remove(str).longValue() - System.currentTimeMillis());
                }
                m4.a(handlerThreadRemove, null, j, false);
            } else {
                b.put(str, Integer.valueOf(iIntValue));
                if (j != 0) {
                    f139c.put(str, Long.valueOf(Math.max(System.currentTimeMillis() + j, f139c.containsKey(str) ? f139c.get(str).longValue() : 0L)));
                }
            }
        }
    }

    @Deprecated
    public static synchronized void a(String str, Runnable runnable) {
        h5.a(1, new a(runnable));
    }
}
