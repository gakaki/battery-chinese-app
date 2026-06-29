package com.xiaomi.push.service;

import android.content.Context;
import com.xiaomi.push.fx;
import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
class cu extends XMPushService.j {
    final /* synthetic */ XMPushService a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f1435a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ byte[] f1436a;
    final /* synthetic */ int b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    cu(XMPushService xMPushService, int i, int i2, String str, byte[] bArr) {
        super(i);
        this.a = xMPushService;
        this.b = i2;
        this.f1435a = str;
        this.f1436a = bArr;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "clear account cache.";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        u.m889a((Context) this.a);
        bg.a().m847a("5");
        com.xiaomi.push.ae.a(this.b);
        this.a.f1306a.c(fx.a());
        com.xiaomi.channel.commonutils.logger.b.m235a("clear account and start registration. " + this.f1435a);
        this.a.a(this.f1436a, this.f1435a);
    }
}
