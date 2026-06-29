package com.xiaomi.push.service;

import com.xiaomi.push.service.bx;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
class by implements Runnable {
    final /* synthetic */ bx a;

    by(bx bxVar) {
        this.a = bxVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            Iterator it = this.a.f1419a.values().iterator();
            while (it.hasNext()) {
                ((bx.a) it.next()).run();
            }
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("Sync job exception :" + e.getMessage());
        }
        this.a.f1420a = false;
    }
}
