package io.dcloud.sdk.poly.base.utils;

import android.os.Handler;
import android.os.HandlerThread;

/* JADX INFO: renamed from: io.dcloud.sdk.poly.base.utils.d */
/* JADX INFO: loaded from: classes.dex */
public class C2667d {

    /* JADX INFO: renamed from: a */
    private static volatile HandlerThread f7215a = new HandlerThread("dcloud_thread", -19);

    /* JADX INFO: renamed from: b */
    private static volatile Handler f7216b;

    static {
        f7215a.start();
        f7216b = new Handler(f7215a.getLooper());
    }

    private C2667d() {
    }

    /* JADX INFO: renamed from: a */
    public static Handler m7491a() {
        if (f7215a == null || !f7215a.isAlive()) {
            synchronized (C2667d.class) {
                if (f7215a == null || !f7215a.isAlive()) {
                    f7215a = new HandlerThread("dcloud_thread", -19);
                    f7215a.start();
                    f7216b = new Handler(f7215a.getLooper());
                }
            }
        }
        return f7216b;
    }
}
