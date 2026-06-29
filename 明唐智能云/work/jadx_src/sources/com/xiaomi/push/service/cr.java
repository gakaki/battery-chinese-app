package com.xiaomi.push.service;

import android.database.ContentObserver;
import android.os.Handler;
import com.xiaomi.push.service.XMPushService.g;

/* JADX INFO: loaded from: classes2.dex */
class cr extends ContentObserver {
    final /* synthetic */ XMPushService a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    cr(XMPushService xMPushService, Handler handler) {
        super(handler);
        this.a = xMPushService;
    }

    @Override // android.database.ContentObserver
    public void onChange(boolean z) {
        super.onChange(z);
        boolean zM793g = this.a.m793g();
        com.xiaomi.channel.commonutils.logger.b.m235a("SuperPowerMode:" + zM793g);
        this.a.e();
        if (!zM793g) {
            this.a.a(true);
        } else {
            XMPushService xMPushService = this.a;
            xMPushService.a(xMPushService.new g(24, null));
        }
    }
}
