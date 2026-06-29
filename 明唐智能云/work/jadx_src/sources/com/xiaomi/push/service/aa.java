package com.xiaomi.push.service;

import android.content.Context;
import com.xiaomi.push.Cif;
import com.xiaomi.push.gh;
import com.xiaomi.push.service.XMPushService;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
final class aa extends XMPushService.j {
    final /* synthetic */ Cif a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ XMPushService f1338a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    aa(int i, XMPushService xMPushService, Cif cif) {
        super(i);
        this.f1338a = xMPushService;
        this.a = cif;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "send ack message for message.";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        Map<String, String> mapA = null;
        try {
            if (com.xiaomi.push.m.m768a((Context) this.f1338a)) {
                try {
                    mapA = ag.a((Context) this.f1338a, this.a);
                } catch (Throwable unused) {
                }
            }
            ah.a(this.f1338a, y.a(this.f1338a, this.a, mapA));
        } catch (gh e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
            this.f1338a.a(10, e);
        }
    }
}
