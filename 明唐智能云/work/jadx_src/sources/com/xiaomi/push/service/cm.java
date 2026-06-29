package com.xiaomi.push.service;

/* JADX INFO: loaded from: classes2.dex */
class cm implements Runnable {
    final /* synthetic */ XMPushService a;

    cm(XMPushService xMPushService) {
        this.a = xMPushService;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.a.f1321a = true;
        try {
            com.xiaomi.channel.commonutils.logger.b.m235a("try to trigger the wifi digest broadcast.");
            Object systemService = this.a.getApplicationContext().getSystemService("MiuiWifiService");
            if (systemService != null) {
                com.xiaomi.push.bk.b(systemService, "sendCurrentWifiDigestInfo", new Object[0]);
            }
        } catch (Throwable unused) {
        }
    }
}
