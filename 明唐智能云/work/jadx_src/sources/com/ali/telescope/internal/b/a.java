package com.ali.telescope.internal.b;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;

/* JADX INFO: compiled from: Loopers.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: compiled from: Loopers.java */
    private static class c {
        public static Handler b = new Handler(Looper.getMainLooper());
    }

    /* JADX INFO: compiled from: Loopers.java */
    private static class b {
        public static Handler a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public static Looper f1a;

        static {
            HandlerThread handlerThread = new HandlerThread("Telescope_Main_Thread");
            handlerThread.start();
            f1a = handlerThread.getLooper();
            a = new Handler(f1a);
        }
    }

    /* JADX INFO: renamed from: com.ali.telescope.internal.b.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Loopers.java */
    private static class C0010a {
        public static Handler a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public static Looper f0a;

        static {
            HandlerThread handlerThread = new HandlerThread("Telescope_Report_Thread");
            handlerThread.start();
            f0a = handlerThread.getLooper();
            a = new Handler(f0a);
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static Looper m6a() {
        return b.f1a;
    }

    public static Handler a() {
        return b.a;
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public static Looper m7b() {
        return C0010a.f0a;
    }

    public static Handler b() {
        return C0010a.a;
    }

    public static Handler c() {
        return c.b;
    }
}
