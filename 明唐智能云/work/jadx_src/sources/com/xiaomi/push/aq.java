package com.xiaomi.push;

import com.xiaomi.push.ao;

/* JADX INFO: loaded from: classes2.dex */
class aq implements Runnable {
    final /* synthetic */ ao.b a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ ao f567a;

    aq(ao aoVar, ao.b bVar) {
        this.f567a = aoVar;
        this.a = bVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.f567a.a(this.a);
    }
}
