package com.vivo.push;

import com.vivo.push.e;

/* JADX INFO: compiled from: PushClientManager.java */
/* JADX INFO: loaded from: classes2.dex */
final class k implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ e b;

    k(e eVar, String str) {
        this.b = eVar;
        this.a = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        e.a aVarD = this.b.d(this.a);
        if (aVarD != null) {
            aVarD.a(1003, new Object[0]);
        }
    }
}
