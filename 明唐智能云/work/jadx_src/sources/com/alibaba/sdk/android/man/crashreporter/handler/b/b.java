package com.alibaba.sdk.android.man.crashreporter.handler.b;

import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import com.alibaba.sdk.android.man.crashreporter.MotuCrashReporter;

/* JADX INFO: loaded from: classes.dex */
public class b extends Thread {
    private static final a a = new a() { // from class: com.alibaba.sdk.android.man.crashreporter.handler.b.b.1
        @Override // com.alibaba.sdk.android.man.crashreporter.handler.b.b.a
        public void a(String str, int i) {
        }

        @Override // com.alibaba.sdk.android.man.crashreporter.handler.b.b.a
        public void c(String str) {
        }
    };

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final InterfaceC0033b f272a = new InterfaceC0033b() { // from class: com.alibaba.sdk.android.man.crashreporter.handler.b.b.2
        @Override // com.alibaba.sdk.android.man.crashreporter.handler.b.b.InterfaceC0033b
        public void a(InterruptedException interruptedException) {
            Log.w("ANRWatchdog", "Interrupted: " + interruptedException.getMessage());
        }
    };
    private static final int y = 5000;
    private volatile int A;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final Handler f273a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final Runnable f274a;
    private a b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private InterfaceC0033b f275b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private boolean f276b;
    private String s;
    private final int z;

    public interface a {
        void a(String str, int i);

        void c(String str);
    }

    /* JADX INFO: renamed from: com.alibaba.sdk.android.man.crashreporter.handler.b.b$b, reason: collision with other inner class name */
    public interface InterfaceC0033b {
        void a(InterruptedException interruptedException);
    }

    public b() {
        this(5000);
    }

    public b(int i) {
        this.b = a;
        this.f275b = f272a;
        this.f273a = new Handler(Looper.getMainLooper());
        this.s = "";
        this.f276b = false;
        this.A = 0;
        this.f274a = new Runnable() { // from class: com.alibaba.sdk.android.man.crashreporter.handler.b.b.3
            @Override // java.lang.Runnable
            public void run() {
                b bVar = b.this;
                bVar.A = (bVar.A + 1) % 10;
            }
        };
        this.z = i;
    }

    public b a(a aVar) {
        if (aVar == null) {
            this.b = a;
        } else {
            this.b = aVar;
        }
        return this;
    }

    public b a(InterfaceC0033b interfaceC0033b) {
        if (interfaceC0033b == null) {
            this.f275b = f272a;
        } else {
            this.f275b = interfaceC0033b;
        }
        return this;
    }

    public b a(String str) {
        if (str == null) {
            str = "";
        }
        this.s = str;
        return this;
    }

    public b a() {
        this.s = null;
        return this;
    }

    public void a(boolean z) {
        this.f276b = z;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        setName("ANR-WatchDog");
        int i = 1;
        while (!isInterrupted()) {
            int i2 = this.A;
            this.f273a.post(this.f274a);
            try {
                int i3 = this.z / 1000;
                int i4 = 1;
                while (true) {
                    if (i4 > i3) {
                        break;
                    }
                    Thread.sleep(1000L);
                    if (this.A != i2) {
                        this.b.a(String.valueOf(i4), 1);
                        i++;
                        if (i > 3) {
                            Thread.sleep(com.heytap.mcssdk.constant.a.d);
                            i = 1;
                        } else {
                            Thread.sleep((i3 - i4) * 1000);
                        }
                    } else {
                        i4++;
                    }
                }
                if (this.A == i2 && MotuCrashReporter.getInstance().getCrashReporterState() == -1) {
                    this.b.c(this.s);
                    return;
                }
            } catch (InterruptedException e) {
                this.f275b.a(e);
                return;
            }
        }
    }
}
