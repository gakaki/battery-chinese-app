package com.xiaomi.push.service;

import com.xiaomi.push.service.XMPushService.g;
import com.xiaomi.push.service.bg;

/* JADX INFO: loaded from: classes2.dex */
class cq implements bg.a {
    final /* synthetic */ XMPushService a;

    cq(XMPushService xMPushService) {
        this.a = xMPushService;
    }

    @Override // com.xiaomi.push.service.bg.a
    public void a() {
        this.a.e();
        if (bg.a().m842a() <= 0) {
            XMPushService xMPushService = this.a;
            xMPushService.a(xMPushService.new g(12, null));
        }
    }
}
