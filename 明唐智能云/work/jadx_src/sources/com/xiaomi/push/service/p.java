package com.xiaomi.push.service;

import android.content.Intent;
import android.os.SystemClock;
import com.xiaomi.push.service.XMPushService;
import java.util.concurrent.RejectedExecutionException;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes2.dex */
public class p {
    private static long a;
    private static long b;
    private static long c;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final a f1452a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final c f1453a;

    private static final class a {
        private final c a;

        a(c cVar) {
            this.a = cVar;
        }

        protected void finalize() throws Throwable {
            try {
                synchronized (this.a) {
                    this.a.c = true;
                    this.a.notify();
                }
            } finally {
                super.finalize();
            }
        }
    }

    public static abstract class b implements Runnable {
        protected int a;

        public b(int i) {
            this.a = i;
        }
    }

    private static final class c extends Thread {

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f1456b;
        private boolean c;
        private volatile long a = 0;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private volatile boolean f1455a = false;
        private long b = 50;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private a f1454a = new a();

        private static final class a {
            private int a;

            /* JADX INFO: renamed from: a, reason: collision with other field name */
            private d[] f1457a;
            private int b;
            private int c;

            private a() {
                this.a = 256;
                this.f1457a = new d[256];
                this.b = 0;
                this.c = 0;
            }

            /* JADX INFO: Access modifiers changed from: private */
            public int a(d dVar) {
                int i = 0;
                while (true) {
                    d[] dVarArr = this.f1457a;
                    if (i >= dVarArr.length) {
                        return -1;
                    }
                    if (dVarArr[i] == dVar) {
                        return i;
                    }
                    i++;
                }
            }

            private void b(d dVar) {
                Intent intentA;
                if (dVar.f1459a.a == 8) {
                    XMPushService.d dVar2 = (XMPushService.d) dVar.f1459a;
                    if (dVar2.a().f833a != null) {
                        dVar2.a().f833a.f1363b = System.currentTimeMillis();
                        dVar2.a().f833a.b = a(dVar);
                        return;
                    }
                    return;
                }
                if (dVar.f1459a.a == 15 && (intentA = ((XMPushService.i) dVar.f1459a).a()) != null && AgooConstants.ACK_REMOVE_PACKAGE.equals(intentA.getStringExtra("ext_chid"))) {
                    intentA.putExtra("enqueue", System.currentTimeMillis());
                    intentA.putExtra("num", a(dVar));
                }
            }

            private void c() {
                int i = this.b - 1;
                int i2 = (i - 1) / 2;
                while (this.f1457a[i].f1458a < this.f1457a[i2].f1458a) {
                    d[] dVarArr = this.f1457a;
                    d dVar = dVarArr[i];
                    dVarArr[i] = dVarArr[i2];
                    dVarArr[i2] = dVar;
                    int i3 = i2;
                    i2 = (i2 - 1) / 2;
                    i = i3;
                }
            }

            private void c(int i) {
                int i2 = (i * 2) + 1;
                while (true) {
                    int i3 = this.b;
                    if (i2 >= i3 || i3 <= 0) {
                        return;
                    }
                    int i4 = i2 + 1;
                    if (i4 < i3 && this.f1457a[i4].f1458a < this.f1457a[i2].f1458a) {
                        i2 = i4;
                    }
                    if (this.f1457a[i].f1458a < this.f1457a[i2].f1458a) {
                        return;
                    }
                    d[] dVarArr = this.f1457a;
                    d dVar = dVarArr[i];
                    dVarArr[i] = dVarArr[i2];
                    dVarArr[i2] = dVar;
                    int i5 = i2;
                    i2 = (i2 * 2) + 1;
                    i = i5;
                }
            }

            public d a() {
                return this.f1457a[0];
            }

            /* JADX INFO: renamed from: a, reason: collision with other method in class */
            public void m882a() {
                this.f1457a = new d[this.a];
                this.b = 0;
            }

            public void a(int i) {
                for (int i2 = 0; i2 < this.b; i2++) {
                    if (this.f1457a[i2].a == i) {
                        this.f1457a[i2].a();
                    }
                }
                b();
            }

            public void a(int i, b bVar) {
                for (int i2 = 0; i2 < this.b; i2++) {
                    if (this.f1457a[i2].f1459a == bVar) {
                        this.f1457a[i2].a();
                    }
                }
                b();
            }

            /* JADX INFO: renamed from: a, reason: collision with other method in class */
            public void m883a(d dVar) {
                d[] dVarArr = this.f1457a;
                int length = dVarArr.length;
                int i = this.b;
                if (length == i) {
                    d[] dVarArr2 = new d[i * 2];
                    System.arraycopy(dVarArr, 0, dVarArr2, 0, i);
                    this.f1457a = dVarArr2;
                }
                d[] dVarArr3 = this.f1457a;
                int i2 = this.b;
                this.b = i2 + 1;
                dVarArr3[i2] = dVar;
                c();
                b(dVar);
            }

            /* JADX INFO: renamed from: a, reason: collision with other method in class */
            public boolean m884a() {
                return this.b == 0;
            }

            /* JADX INFO: renamed from: a, reason: collision with other method in class */
            public boolean m885a(int i) {
                for (int i2 = 0; i2 < this.b; i2++) {
                    if (this.f1457a[i2].a == i) {
                        return true;
                    }
                }
                return false;
            }

            public void b() {
                int i = 0;
                while (i < this.b) {
                    if (this.f1457a[i].f1461a) {
                        this.c++;
                        b(i);
                        i--;
                    }
                    i++;
                }
            }

            public void b(int i) {
                int i2;
                if (i < 0 || i >= (i2 = this.b)) {
                    return;
                }
                d[] dVarArr = this.f1457a;
                int i3 = i2 - 1;
                this.b = i3;
                dVarArr[i] = dVarArr[i3];
                dVarArr[i3] = null;
                c(i);
            }
        }

        c(String str, boolean z) {
            setName(str);
            setDaemon(z);
            start();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void a(d dVar) {
            this.f1454a.m883a(dVar);
            notify();
        }

        public synchronized void a() {
            this.f1456b = true;
            this.f1454a.m882a();
            notify();
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m881a() {
            return this.f1455a && SystemClock.uptimeMillis() - this.a > 600000;
        }

        /* JADX WARN: Code restructure failed: missing block: B:50:0x0093, code lost:
        
            r10.a = android.os.SystemClock.uptimeMillis();
            r10.f1455a = true;
            r2.f1459a.run();
            r10.f1455a = false;
         */
        /* JADX WARN: Code restructure failed: missing block: B:52:0x00a4, code lost:
        
            r1 = move-exception;
         */
        /* JADX WARN: Code restructure failed: missing block: B:53:0x00a5, code lost:
        
            monitor-enter(r10);
         */
        /* JADX WARN: Code restructure failed: missing block: B:54:0x00a6, code lost:
        
            r10.f1456b = true;
         */
        /* JADX WARN: Code restructure failed: missing block: B:56:0x00a9, code lost:
        
            throw r1;
         */
        @Override // java.lang.Thread, java.lang.Runnable
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void run() {
            /*
                r10 = this;
            L0:
                monitor-enter(r10)
                boolean r0 = r10.f1456b     // Catch: java.lang.Throwable -> Lb3
                if (r0 == 0) goto L7
                monitor-exit(r10)     // Catch: java.lang.Throwable -> Lb3
                return
            L7:
                com.xiaomi.push.service.p$c$a r0 = r10.f1454a     // Catch: java.lang.Throwable -> Lb3
                boolean r0 = r0.m884a()     // Catch: java.lang.Throwable -> Lb3
                if (r0 == 0) goto L1a
                boolean r0 = r10.c     // Catch: java.lang.Throwable -> Lb3
                if (r0 == 0) goto L15
                monitor-exit(r10)     // Catch: java.lang.Throwable -> Lb3
                return
            L15:
                r10.wait()     // Catch: java.lang.InterruptedException -> L18 java.lang.Throwable -> Lb3
            L18:
                monitor-exit(r10)     // Catch: java.lang.Throwable -> Lb3
                goto L0
            L1a:
                long r0 = com.xiaomi.push.service.p.a()     // Catch: java.lang.Throwable -> Lb3
                com.xiaomi.push.service.p$c$a r2 = r10.f1454a     // Catch: java.lang.Throwable -> Lb3
                com.xiaomi.push.service.p$d r2 = r2.a()     // Catch: java.lang.Throwable -> Lb3
                java.lang.Object r3 = r2.f1460a     // Catch: java.lang.Throwable -> Lb3
                monitor-enter(r3)     // Catch: java.lang.Throwable -> Lb3
                boolean r4 = r2.f1461a     // Catch: java.lang.Throwable -> Lb0
                r5 = 0
                if (r4 == 0) goto L33
                com.xiaomi.push.service.p$c$a r0 = r10.f1454a     // Catch: java.lang.Throwable -> Lb0
                r0.b(r5)     // Catch: java.lang.Throwable -> Lb0
                monitor-exit(r3)     // Catch: java.lang.Throwable -> Lb0
                goto L18
            L33:
                long r6 = r2.f1458a     // Catch: java.lang.Throwable -> Lb0
                long r6 = r6 - r0
                monitor-exit(r3)     // Catch: java.lang.Throwable -> Lb0
                r0 = 50
                r3 = 0
                int r8 = (r6 > r3 ? 1 : (r6 == r3 ? 0 : -1))
                if (r8 <= 0) goto L58
                long r2 = r10.b     // Catch: java.lang.Throwable -> Lb3
                int r4 = (r6 > r2 ? 1 : (r6 == r2 ? 0 : -1))
                if (r4 <= 0) goto L47
                long r6 = r10.b     // Catch: java.lang.Throwable -> Lb3
            L47:
                long r2 = r10.b     // Catch: java.lang.Throwable -> Lb3
                long r2 = r2 + r0
                r10.b = r2     // Catch: java.lang.Throwable -> Lb3
                r0 = 500(0x1f4, double:2.47E-321)
                int r4 = (r2 > r0 ? 1 : (r2 == r0 ? 0 : -1))
                if (r4 <= 0) goto L54
                r10.b = r0     // Catch: java.lang.Throwable -> Lb3
            L54:
                r10.wait(r6)     // Catch: java.lang.InterruptedException -> L18 java.lang.Throwable -> Lb3
                goto L18
            L58:
                r10.b = r0     // Catch: java.lang.Throwable -> Lb3
                java.lang.Object r0 = r2.f1460a     // Catch: java.lang.Throwable -> Lb3
                monitor-enter(r0)     // Catch: java.lang.Throwable -> Lb3
                com.xiaomi.push.service.p$c$a r1 = r10.f1454a     // Catch: java.lang.Throwable -> Lad
                com.xiaomi.push.service.p$d r1 = r1.a()     // Catch: java.lang.Throwable -> Lad
                long r6 = r1.f1458a     // Catch: java.lang.Throwable -> Lad
                long r8 = r2.f1458a     // Catch: java.lang.Throwable -> Lad
                int r1 = (r6 > r8 ? 1 : (r6 == r8 ? 0 : -1))
                if (r1 == 0) goto L72
                com.xiaomi.push.service.p$c$a r1 = r10.f1454a     // Catch: java.lang.Throwable -> Lad
                int r1 = com.xiaomi.push.service.p.c.a.a(r1, r2)     // Catch: java.lang.Throwable -> Lad
                goto L73
            L72:
                r1 = 0
            L73:
                boolean r6 = r2.f1461a     // Catch: java.lang.Throwable -> Lad
                if (r6 == 0) goto L84
                com.xiaomi.push.service.p$c$a r1 = r10.f1454a     // Catch: java.lang.Throwable -> Lad
                com.xiaomi.push.service.p$c$a r3 = r10.f1454a     // Catch: java.lang.Throwable -> Lad
                int r2 = com.xiaomi.push.service.p.c.a.a(r3, r2)     // Catch: java.lang.Throwable -> Lad
                r1.b(r2)     // Catch: java.lang.Throwable -> Lad
                monitor-exit(r0)     // Catch: java.lang.Throwable -> Lad
                goto L18
            L84:
                long r6 = r2.f1458a     // Catch: java.lang.Throwable -> Lad
                r2.a(r6)     // Catch: java.lang.Throwable -> Lad
                com.xiaomi.push.service.p$c$a r6 = r10.f1454a     // Catch: java.lang.Throwable -> Lad
                r6.b(r1)     // Catch: java.lang.Throwable -> Lad
                r2.f1458a = r3     // Catch: java.lang.Throwable -> Lad
                monitor-exit(r0)     // Catch: java.lang.Throwable -> Lad
                monitor-exit(r10)     // Catch: java.lang.Throwable -> Lb3
                r0 = 1
                long r3 = android.os.SystemClock.uptimeMillis()     // Catch: java.lang.Throwable -> La4
                r10.a = r3     // Catch: java.lang.Throwable -> La4
                r10.f1455a = r0     // Catch: java.lang.Throwable -> La4
                com.xiaomi.push.service.p$b r1 = r2.f1459a     // Catch: java.lang.Throwable -> La4
                r1.run()     // Catch: java.lang.Throwable -> La4
                r10.f1455a = r5     // Catch: java.lang.Throwable -> La4
                goto L0
            La4:
                r1 = move-exception
                monitor-enter(r10)
                r10.f1456b = r0     // Catch: java.lang.Throwable -> Laa
                monitor-exit(r10)     // Catch: java.lang.Throwable -> Laa
                throw r1
            Laa:
                r0 = move-exception
                monitor-exit(r10)     // Catch: java.lang.Throwable -> Laa
                throw r0
            Lad:
                r1 = move-exception
                monitor-exit(r0)     // Catch: java.lang.Throwable -> Lad
                throw r1     // Catch: java.lang.Throwable -> Lb3
            Lb0:
                r0 = move-exception
                monitor-exit(r3)     // Catch: java.lang.Throwable -> Lb0
                throw r0     // Catch: java.lang.Throwable -> Lb3
            Lb3:
                r0 = move-exception
                monitor-exit(r10)     // Catch: java.lang.Throwable -> Lb3
                throw r0
            */
            throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.service.p.c.run():void");
        }
    }

    static class d {
        int a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        long f1458a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        b f1459a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        final Object f1460a = new Object();

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        boolean f1461a;
        private long b;

        d() {
        }

        void a(long j) {
            synchronized (this.f1460a) {
                this.b = j;
            }
        }

        public boolean a() {
            boolean z;
            synchronized (this.f1460a) {
                z = !this.f1461a && this.f1458a > 0;
                this.f1461a = true;
            }
            return z;
        }
    }

    static {
        long jElapsedRealtime = SystemClock.elapsedRealtime() > 0 ? SystemClock.elapsedRealtime() : 0L;
        a = jElapsedRealtime;
        b = jElapsedRealtime;
    }

    public p() {
        this(false);
    }

    public p(String str) {
        this(str, false);
    }

    public p(String str, boolean z) {
        if (str == null) {
            throw new NullPointerException("name == null");
        }
        c cVar = new c(str, z);
        this.f1453a = cVar;
        this.f1452a = new a(cVar);
    }

    public p(boolean z) {
        this("Timer-" + b(), z);
    }

    static synchronized long a() {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (jElapsedRealtime > b) {
            a += jElapsedRealtime - b;
        }
        b = jElapsedRealtime;
        return a;
    }

    private static synchronized long b() {
        long j;
        j = c;
        c = 1 + j;
        return j;
    }

    private void b(b bVar, long j) {
        synchronized (this.f1453a) {
            if (this.f1453a.f1456b) {
                throw new IllegalStateException("Timer was canceled");
            }
            long jA = j + a();
            if (jA < 0) {
                throw new IllegalArgumentException("Illegal delay to start the TimerTask: " + jA);
            }
            d dVar = new d();
            dVar.a = bVar.a;
            dVar.f1459a = bVar;
            dVar.f1458a = jA;
            this.f1453a.a(dVar);
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m876a() {
        com.xiaomi.channel.commonutils.logger.b.m235a("quit. finalizer:" + this.f1452a);
        this.f1453a.a();
    }

    public void a(int i) {
        synchronized (this.f1453a) {
            this.f1453a.f1454a.a(i);
        }
    }

    public void a(int i, b bVar) {
        synchronized (this.f1453a) {
            this.f1453a.f1454a.a(i, bVar);
        }
    }

    public void a(b bVar) {
        if (com.xiaomi.channel.commonutils.logger.b.a() >= 1 || Thread.currentThread() == this.f1453a) {
            bVar.run();
        } else {
            com.xiaomi.channel.commonutils.logger.b.d("run job outside job job thread");
            throw new RejectedExecutionException("Run job outside job thread");
        }
    }

    public void a(b bVar, long j) {
        if (j >= 0) {
            b(bVar, j);
            return;
        }
        throw new IllegalArgumentException("delay < 0: " + j);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m877a() {
        return this.f1453a.m881a();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m878a(int i) {
        boolean zM885a;
        synchronized (this.f1453a) {
            zM885a = this.f1453a.f1454a.m885a(i);
        }
        return zM885a;
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public void m879b() {
        synchronized (this.f1453a) {
            this.f1453a.f1454a.m882a();
        }
    }
}
