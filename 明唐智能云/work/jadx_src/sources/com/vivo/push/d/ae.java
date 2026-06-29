package com.vivo.push.d;

/* JADX INFO: compiled from: OnUnBindAppReceiveTask.java */
/* JADX INFO: loaded from: classes2.dex */
final class ae implements Runnable {
    final /* synthetic */ com.vivo.push.b.i a;
    final /* synthetic */ ad b;

    ae(ad adVar, com.vivo.push.b.i iVar) {
        this.b = adVar;
        this.a = iVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.b.b.onUnBind(this.b.a, this.a.h(), this.a.d());
    }
}
