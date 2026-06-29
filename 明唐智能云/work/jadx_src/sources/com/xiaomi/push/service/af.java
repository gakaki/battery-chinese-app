package com.xiaomi.push.service;

import com.xiaomi.push.Cif;
import com.xiaomi.push.gh;
import com.xiaomi.push.hj;
import com.xiaomi.push.ht;
import com.xiaomi.push.ia;
import com.xiaomi.push.ii;
import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
final class af extends XMPushService.j {
    final /* synthetic */ Cif a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ ii f1345a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ XMPushService f1346a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    af(int i, ii iiVar, Cif cif, XMPushService xMPushService) {
        super(i);
        this.f1345a = iiVar;
        this.a = cif;
        this.f1346a = xMPushService;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "send ack message for clear push message.";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        try {
            ia iaVar = new ia();
            iaVar.c(ht.CancelPushMessageACK.f966a);
            iaVar.a(this.f1345a.m686a());
            iaVar.a(this.f1345a.a());
            iaVar.b(this.f1345a.b());
            iaVar.e(this.f1345a.c());
            iaVar.a(0L);
            iaVar.d("success clear push message.");
            ah.a(this.f1346a, ah.b(this.a.b(), this.a.m672a(), iaVar, hj.Notification));
        } catch (gh e) {
            com.xiaomi.channel.commonutils.logger.b.d("clear push message. " + e);
            this.f1346a.a(10, e);
        }
    }
}
