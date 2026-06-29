package com.xiaomi.push.service;

import com.xiaomi.push.service.XMPushService;
import com.xiaomi.push.service.bg;

/* JADX INFO: loaded from: classes2.dex */
class bj extends XMPushService.j {
    final /* synthetic */ bg.b.c a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    bj(bg.b.c cVar, int i) {
        super(i);
        this.a = cVar;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "check peer job";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        if (bg.a().a(this.a.f1401a.g, this.a.f1401a.f1397b).f1388a == null) {
            bg.b.this.f1390a.a(this.a.f1401a.g, this.a.f1401a.f1397b, 2, null, null);
        }
    }
}
