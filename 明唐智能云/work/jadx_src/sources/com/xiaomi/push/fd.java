package com.xiaomi.push;

import com.xiaomi.push.service.XMPushService;

/* JADX INFO: loaded from: classes2.dex */
class fd extends XMPushService.j {
    final /* synthetic */ fc a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    fd(fc fcVar, int i) {
        super(i);
        this.a = fcVar;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "Handling bind stats";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void mo527a() {
        this.a.c();
    }
}
