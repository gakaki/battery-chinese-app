package com.vivo.push.d;

/* JADX INFO: compiled from: OnListTagReceiveTask.java */
/* JADX INFO: loaded from: classes2.dex */
final class m implements Runnable {
    final /* synthetic */ com.vivo.push.b.m a;
    final /* synthetic */ l b;

    m(l lVar, com.vivo.push.b.m mVar) {
        this.b = lVar;
        this.a = mVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.b.b.onListTags(this.b.a, this.a.h(), this.a.d(), this.a.g());
    }
}
