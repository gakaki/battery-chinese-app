package com.xiaomi.push.service;

import android.content.Context;
import com.xiaomi.push.Cif;
import com.xiaomi.push.gh;
import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
final class ae extends XMPushService.j {
    final /* synthetic */ Cif a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ XMPushService f1343a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f1344a;
    final /* synthetic */ String b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ae(int i, XMPushService xMPushService, Cif cif, String str, String str2) {
        super(i);
        this.f1343a = xMPushService;
        this.a = cif;
        this.f1344a = str;
        this.b = str2;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "send wrong message ack for message.";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        try {
            Cif cifA = y.a((Context) this.f1343a, this.a);
            cifA.f1087a.a("error", this.f1344a);
            cifA.f1087a.a("reason", this.b);
            ah.a(this.f1343a, cifA);
        } catch (gh e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
            this.f1343a.a(10, e);
        }
    }
}
