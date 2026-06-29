package com.vivo.push.d;

import com.vivo.push.model.UnvarnishedMessage;

/* JADX INFO: compiled from: OnMessageReceiveTask.java */
/* JADX INFO: loaded from: classes2.dex */
final class q implements Runnable {
    final /* synthetic */ UnvarnishedMessage a;
    final /* synthetic */ p b;

    q(p pVar, UnvarnishedMessage unvarnishedMessage) {
        this.b = pVar;
        this.a = unvarnishedMessage;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.b.b.onTransmissionMessage(this.b.a, this.a);
    }
}
