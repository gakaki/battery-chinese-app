package com.vivo.push.d;

/* JADX INFO: compiled from: OnPublishReceiveTask.java */
/* JADX INFO: loaded from: classes2.dex */
final class y implements Runnable {
    final /* synthetic */ com.vivo.push.b.r a;
    final /* synthetic */ x b;

    y(x xVar, com.vivo.push.b.r rVar) {
        this.b = xVar;
        this.a = rVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.b.b.onPublish(this.b.a, this.a.h(), this.a.g());
    }
}
