package com.xiaomi.push;

import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
class ge extends XMPushService.j {
    final /* synthetic */ long a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ gd f886a;
    final /* synthetic */ long b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ge(gd gdVar, int i, long j, long j2) {
        super(i);
        this.f886a = gdVar;
        this.a = j;
        this.b = j2;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "check the ping-pong." + this.b;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        Thread.yield();
        if (!this.f886a.c() || this.f886a.a(this.a)) {
            return;
        }
        com.xiaomi.push.service.o.a(this.f886a.b).m873b();
        this.f886a.b.a(22, (Exception) null);
    }
}
