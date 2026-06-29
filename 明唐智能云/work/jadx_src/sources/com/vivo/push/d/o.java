package com.vivo.push.d;

/* JADX INFO: compiled from: OnLogReceiveTask.java */
/* JADX INFO: loaded from: classes2.dex */
final class o implements Runnable {
    final /* synthetic */ com.vivo.push.b.n a;
    final /* synthetic */ n b;

    o(n nVar, com.vivo.push.b.n nVar2) {
        this.b = nVar;
        this.a = nVar2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.b.b.onLog(this.b.a, this.a.d(), this.a.e(), this.a.f());
    }
}
