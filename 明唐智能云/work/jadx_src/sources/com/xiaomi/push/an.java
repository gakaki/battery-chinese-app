package com.xiaomi.push;

import com.xiaomi.push.al;

/* JADX INFO: loaded from: classes2.dex */
class an extends al.b {
    final /* synthetic */ al a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    an(al alVar, al.a aVar) {
        super(aVar);
        this.a = alVar;
    }

    @Override // com.xiaomi.push.al.b
    void b() {
        synchronized (this.a.f557a) {
            this.a.f558a.remove(this.a.mo355a());
        }
    }
}
