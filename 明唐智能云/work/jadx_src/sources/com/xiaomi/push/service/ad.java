package com.xiaomi.push.service;

import android.content.Context;
import com.xiaomi.push.Cif;
import com.xiaomi.push.gh;
import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
final class ad extends XMPushService.j {
    final /* synthetic */ Cif a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ XMPushService f1341a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f1342a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ad(int i, XMPushService xMPushService, Cif cif, String str) {
        super(i);
        this.f1341a = xMPushService;
        this.a = cif;
        this.f1342a = str;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "send app absent ack message for message.";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        try {
            Cif cifA = y.a((Context) this.f1341a, this.a);
            cifA.m671a().a("absent_target_package", this.f1342a);
            ah.a(this.f1341a, cifA);
        } catch (gh e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
            this.f1341a.a(10, e);
        }
    }
}
