package com.xiaomi.push;

import android.os.Handler;
import android.os.Looper;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;
import kotlin.jvm.internal.LongCompanionObject;

/* JADX INFO: loaded from: classes2.dex */
public class ao {
    private int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Handler f562a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private a f563a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private volatile b f564a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private volatile boolean f565a;
    private final boolean b;

    private class a extends Thread {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private final LinkedBlockingQueue<b> f566a;

        public a() {
            super("PackageProcessor");
            this.f566a = new LinkedBlockingQueue<>();
        }

        private void a(int i, b bVar) {
            try {
                ao.this.f562a.sendMessage(ao.this.f562a.obtainMessage(i, bVar));
            } catch (Exception e) {
                com.xiaomi.channel.commonutils.logger.b.a(e);
            }
        }

        public void a(b bVar) {
            try {
                this.f566a.add(bVar);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            long j = ao.this.a > 0 ? ao.this.a : LongCompanionObject.MAX_VALUE;
            while (!ao.this.f565a) {
                try {
                    b bVarPoll = this.f566a.poll(j, TimeUnit.SECONDS);
                    ao.this.f564a = bVarPoll;
                    if (bVarPoll != null) {
                        a(0, bVarPoll);
                        bVarPoll.b();
                        a(1, bVarPoll);
                    } else if (ao.this.a > 0) {
                        ao.this.a();
                    }
                } catch (InterruptedException e) {
                    com.xiaomi.channel.commonutils.logger.b.a(e);
                }
            }
        }
    }

    public static abstract class b {
        public void a() {
        }

        public abstract void b();

        /* JADX INFO: renamed from: c */
        public void mo414c() {
        }
    }

    public ao() {
        this(false);
    }

    public ao(boolean z) {
        this(z, 0);
    }

    public ao(boolean z, int i) {
        this.f562a = null;
        this.f565a = false;
        this.a = 0;
        this.f562a = new ap(this, Looper.getMainLooper());
        this.b = z;
        this.a = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void a() {
        this.f563a = null;
        this.f565a = true;
    }

    public synchronized void a(b bVar) {
        if (this.f563a == null) {
            a aVar = new a();
            this.f563a = aVar;
            aVar.setDaemon(this.b);
            this.f565a = false;
            this.f563a.start();
        }
        this.f563a.a(bVar);
    }

    public void a(b bVar, long j) {
        this.f562a.postDelayed(new aq(this, bVar), j);
    }
}
