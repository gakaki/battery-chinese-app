package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.me */
/* JADX INFO: compiled from: ThreadTask.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractRunnableC0821me implements Runnable {

    /* JADX INFO: renamed from: f */
    a f2506f;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.me$a */
    /* JADX INFO: compiled from: ThreadTask.java */
    interface a {
        /* JADX INFO: renamed from: a */
        void mo3336a(AbstractRunnableC0821me abstractRunnableC0821me);

        /* JADX INFO: renamed from: b */
        void mo3337b(AbstractRunnableC0821me abstractRunnableC0821me);
    }

    public abstract void runTask();

    @Override // java.lang.Runnable
    public final void run() {
        a aVar;
        try {
            if (Thread.interrupted()) {
                return;
            }
            runTask();
            if (Thread.interrupted() || (aVar = this.f2506f) == null) {
                return;
            }
            aVar.mo3336a(this);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "ThreadTask", "run");
            th.printStackTrace();
        }
    }

    public final void cancelTask() {
        try {
            a aVar = this.f2506f;
            if (aVar != null) {
                aVar.mo3337b(this);
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "ThreadTask", "cancelTask");
            th.printStackTrace();
        }
    }
}
