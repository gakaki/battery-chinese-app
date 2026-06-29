package com.amap.api.col.s;

/* JADX INFO: compiled from: ThreadTask.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class ey implements Runnable {
    a e;

    /* JADX INFO: compiled from: ThreadTask.java */
    interface a {
        void a(ey eyVar);
    }

    public abstract void a();

    @Override // java.lang.Runnable
    public final void run() {
        try {
            if (Thread.interrupted()) {
                return;
            }
            a();
            if (Thread.interrupted() || this.e == null) {
                return;
            }
            this.e.a(this);
        } catch (Throwable th) {
            df.c(th, "ThreadTask", "run");
            th.printStackTrace();
        }
    }
}
