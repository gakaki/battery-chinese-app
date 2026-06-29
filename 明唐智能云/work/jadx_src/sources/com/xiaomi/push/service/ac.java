package com.xiaomi.push.service;

import android.content.Context;
import com.xiaomi.push.Cif;
import com.xiaomi.push.gh;
import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
final class ac extends XMPushService.j {
    final /* synthetic */ Cif a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ XMPushService f1340a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ac(int i, XMPushService xMPushService, Cif cif) {
        super(i);
        this.f1340a = xMPushService;
        this.a = cif;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "send ack message for unrecognized new miui message.";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        try {
            Cif cifA = y.a((Context) this.f1340a, this.a);
            cifA.m671a().a("miui_message_unrecognized", "1");
            ah.a(this.f1340a, cifA);
        } catch (gh e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
            this.f1340a.a(10, e);
        }
    }
}
