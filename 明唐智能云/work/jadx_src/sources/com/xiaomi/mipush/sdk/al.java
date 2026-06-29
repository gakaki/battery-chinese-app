package com.xiaomi.mipush.sdk;

import android.content.Context;
import android.content.Intent;

/* JADX INFO: loaded from: classes2.dex */
final class al implements Runnable {
    final /* synthetic */ Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ Intent f511a;

    al(Context context, Intent intent) {
        this.a = context;
        this.f511a = intent;
    }

    @Override // java.lang.Runnable
    public void run() {
        PushMessageHandler.b(this.a, this.f511a);
    }
}
