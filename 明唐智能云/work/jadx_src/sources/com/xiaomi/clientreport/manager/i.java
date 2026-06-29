package com.xiaomi.clientreport.manager;

import com.xiaomi.push.br;

/* JADX INFO: loaded from: classes2.dex */
class i implements Runnable {
    final /* synthetic */ a a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ br f489a;

    i(a aVar, br brVar) {
        this.a = aVar;
        this.f489a = brVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.f489a.run();
    }
}
