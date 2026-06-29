package com.taobao.accs.messenger;

import android.content.Intent;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class c implements Runnable {
    final /* synthetic */ Intent a;
    final /* synthetic */ b b;

    c(b bVar, Intent intent) {
        this.b = bVar;
        this.a = intent;
    }

    @Override // java.lang.Runnable
    public void run() {
        MessengerService.a();
    }
}
