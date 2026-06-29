package com.xiaomi.push.service;

import android.content.Context;
import com.xiaomi.push.Cif;
import com.xiaomi.push.gh;
import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
final class ab extends XMPushService.j {
    final /* synthetic */ Cif a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ XMPushService f1339a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ab(int i, XMPushService xMPushService, Cif cif) {
        super(i);
        this.f1339a = xMPushService;
        this.a = cif;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "send ack message for obsleted message.";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        try {
            Cif cifA = y.a((Context) this.f1339a, this.a);
            cifA.m671a().a("message_obsleted", "1");
            ah.a(this.f1339a, cifA);
        } catch (gh e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
            this.f1339a.a(10, e);
        }
    }
}
