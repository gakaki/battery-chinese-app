package com.xiaomi.push.service;

import com.xiaomi.push.fl;
import com.xiaomi.push.gb;
import com.xiaomi.push.gn;
import com.xiaomi.push.service.XMPushService.d;
import com.xiaomi.push.service.XMPushService.m;

/* JADX INFO: loaded from: classes2.dex */
class ci implements gb {
    final /* synthetic */ XMPushService a;

    ci(XMPushService xMPushService) {
        this.a = xMPushService;
    }

    @Override // com.xiaomi.push.gb
    public void a(fl flVar) {
        XMPushService xMPushService = this.a;
        xMPushService.a(xMPushService.new d(flVar));
    }

    @Override // com.xiaomi.push.gb
    public void a(gn gnVar) {
        XMPushService xMPushService = this.a;
        xMPushService.a(xMPushService.new m(gnVar));
    }
}
