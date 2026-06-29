package com.xiaomi.push.service;

import com.xiaomi.push.Cif;
import com.xiaomi.push.gh;
import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
final class z extends XMPushService.j {
    final /* synthetic */ Cif a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ XMPushService f1472a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    z(int i, XMPushService xMPushService, Cif cif) {
        super(i);
        this.f1472a = xMPushService;
        this.a = cif;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "send app absent message.";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        try {
            ah.a(this.f1472a, ah.a(this.a.b(), this.a.m672a()));
        } catch (gh e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
            this.f1472a.a(10, e);
        }
    }
}
