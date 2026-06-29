package anetwork.channel.entity;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class a {
    private static final ExecutorService[] a = new ExecutorService[2];
    private static AtomicInteger b = new AtomicInteger(0);

    static {
        for (int i = 0; i < 2; i++) {
            a[i] = Executors.newSingleThreadExecutor(new b());
        }
    }

    public static void a(int i, Runnable runnable) {
        a[Math.abs(i % 2)].submit(runnable);
    }
}
