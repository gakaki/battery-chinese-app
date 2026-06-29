package com.xiaomi.push.service;

import com.xiaomi.push.service.XMPushService;
import com.xiaomi.push.service.u;

/* JADX INFO: loaded from: classes2.dex */
class ct implements u.a {
    final /* synthetic */ XMPushService.j a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ XMPushService f1434a;

    ct(XMPushService xMPushService, XMPushService.j jVar) {
        this.f1434a = xMPushService;
        this.a = jVar;
    }

    @Override // com.xiaomi.push.service.u.a
    public void a() {
        this.f1434a.a(this.a);
    }
}
