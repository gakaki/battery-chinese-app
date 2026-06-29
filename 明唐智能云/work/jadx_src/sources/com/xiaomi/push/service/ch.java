package com.xiaomi.push.service;

import com.xiaomi.push.hj;
import com.xiaomi.push.ii;
import com.xiaomi.push.it;

/* JADX INFO: loaded from: classes2.dex */
final class ch implements Runnable {
    final /* synthetic */ ii a;

    ch(ii iiVar) {
        this.a = iiVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        byte[] bArrA = it.a(ah.a(this.a.c(), this.a.b(), this.a, hj.Notification));
        if (cg.a instanceof XMPushService) {
            ((XMPushService) cg.a).a(this.a.c(), bArrA, true);
        } else {
            com.xiaomi.channel.commonutils.logger.b.m235a("UNDatas UploadNotificationDatas failed because not xmsf");
        }
    }
}
