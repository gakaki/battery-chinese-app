package com.aliyun.ams.emas.push;

import android.app.Notification;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class d implements Runnable {
    final /* synthetic */ Notification a;
    final /* synthetic */ c b;

    d(c cVar, Notification notification) {
        this.b = cVar;
        this.a = notification;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.b.e.a(this.a);
    }
}
