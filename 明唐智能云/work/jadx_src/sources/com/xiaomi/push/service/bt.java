package com.xiaomi.push.service;

import com.xiaomi.push.fl;
import com.xiaomi.push.gh;
import com.xiaomi.push.hi;
import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
class bt extends XMPushService.j {
    private fl a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private XMPushService f1410a;

    public bt(XMPushService xMPushService, fl flVar) {
        super(4);
        this.f1410a = null;
        this.f1410a = xMPushService;
        this.a = flVar;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "send a message.";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        try {
            if (this.a != null) {
                this.f1410a.a(this.a);
                if (this.a.f833a == null || !hi.a(this.f1410a, 1)) {
                    return;
                }
                this.a.f833a.d = System.currentTimeMillis();
                bz.a("category_coord_up", "coord_up", "com.xiaomi.xmsf", this.a.f833a);
            }
        } catch (gh e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
            this.f1410a.a(10, e);
        }
    }
}
