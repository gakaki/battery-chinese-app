package com.xiaomi.push.service.receivers;

import android.content.Context;

/* JADX INFO: loaded from: classes2.dex */
class a implements Runnable {
    final /* synthetic */ Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ NetworkStatusReceiver f1462a;

    a(NetworkStatusReceiver networkStatusReceiver, Context context) {
        this.f1462a = networkStatusReceiver;
        this.a = context;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.f1462a.a(this.a);
    }
}
