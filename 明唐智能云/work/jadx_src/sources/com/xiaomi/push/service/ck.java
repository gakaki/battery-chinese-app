package com.xiaomi.push.service;

import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
class ck extends XMPushService.j {
    final /* synthetic */ XMPushService a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ck(XMPushService xMPushService, int i) {
        super(i);
        this.a = xMPushService;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "disconnect for service destroy.";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        if (this.a.f1305a != null) {
            this.a.f1305a.b(15, (Exception) null);
            this.a.f1305a = null;
        }
    }
}
