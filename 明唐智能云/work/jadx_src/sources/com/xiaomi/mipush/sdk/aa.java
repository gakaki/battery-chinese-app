package com.xiaomi.mipush.sdk;

import com.xiaomi.mipush.sdk.MiTinyDataClient;
import com.xiaomi.push.hn;

/* JADX INFO: loaded from: classes2.dex */
class aa implements Runnable {
    final /* synthetic */ MiTinyDataClient.a.C0108a a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ hn f507a;

    aa(MiTinyDataClient.a.C0108a c0108a, hn hnVar) {
        this.a = c0108a;
        this.f507a = hnVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.a.f502a.add(this.f507a);
        this.a.a();
    }
}
