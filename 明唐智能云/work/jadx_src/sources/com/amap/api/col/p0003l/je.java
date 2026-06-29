package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: ThreadTask.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class je implements Runnable {
    a f;

    /* JADX INFO: compiled from: ThreadTask.java */
    interface a {
        void a(je jeVar);

        void b(je jeVar);
    }

    public abstract void runTask();

    @Override // java.lang.Runnable
    public final void run() {
        try {
            if (Thread.interrupted()) {
                return;
            }
            runTask();
            if (Thread.interrupted() || this.f == null) {
                return;
            }
            this.f.a(this);
        } catch (Throwable th) {
            gy.b(th, "ThreadTask", "run");
            th.printStackTrace();
        }
    }

    public final void cancelTask() {
        try {
            if (this.f != null) {
                this.f.b(this);
            }
        } catch (Throwable th) {
            gy.b(th, "ThreadTask", "cancelTask");
            th.printStackTrace();
        }
    }
}
