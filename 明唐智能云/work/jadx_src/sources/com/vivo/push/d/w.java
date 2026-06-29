package com.vivo.push.d;

import com.vivo.push.model.UPSNotificationMessage;

/* JADX INFO: compiled from: OnNotificationClickTask.java */
/* JADX INFO: loaded from: classes2.dex */
final class w implements Runnable {
    final /* synthetic */ UPSNotificationMessage a;
    final /* synthetic */ u b;

    w(u uVar, UPSNotificationMessage uPSNotificationMessage) {
        this.b = uVar;
        this.a = uPSNotificationMessage;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.b.b.onNotificationMessageClicked(this.b.a, this.a);
    }
}
