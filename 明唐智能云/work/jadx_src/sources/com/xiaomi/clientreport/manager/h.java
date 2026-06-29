package com.xiaomi.clientreport.manager;

import com.xiaomi.push.bq;

/* JADX INFO: loaded from: classes2.dex */
class h implements Runnable {
    final /* synthetic */ a a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ bq f488a;

    h(a aVar, bq bqVar) {
        this.a = aVar;
        this.f488a = bqVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.f488a.run();
    }
}
