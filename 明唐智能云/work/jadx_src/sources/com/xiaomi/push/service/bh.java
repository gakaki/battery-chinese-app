package com.xiaomi.push.service;

import com.xiaomi.push.service.bg;

/* JADX INFO: loaded from: classes2.dex */
class bh implements bg.b.a {
    final /* synthetic */ bg.b a;

    bh(bg.b bVar) {
        this.a = bVar;
    }

    @Override // com.xiaomi.push.service.bg.b.a
    public void a(bg.c cVar, bg.c cVar2, int i) {
        if (cVar2 == bg.c.binding) {
            this.a.f1390a.a(this.a.f1389a, com.heytap.mcssdk.constant.a.d);
        } else {
            this.a.f1390a.b(this.a.f1389a);
        }
    }
}
