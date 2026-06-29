package org.android.agoo.control;

import android.content.Intent;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class i implements Runnable {
    final /* synthetic */ Intent a;
    final /* synthetic */ h b;

    i(h hVar, Intent intent) {
        this.b = hVar;
        this.a = intent;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.b.a.onHandleIntent(this.a);
    }
}
