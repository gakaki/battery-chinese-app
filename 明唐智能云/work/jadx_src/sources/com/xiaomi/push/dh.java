package com.xiaomi.push;

import com.xiaomi.push.ao;
import com.xiaomi.push.df;

/* JADX INFO: loaded from: classes2.dex */
class dh extends ao.b {
    ao.b a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ df f680a;

    dh(df dfVar) {
        this.f680a = dfVar;
    }

    @Override // com.xiaomi.push.ao.b
    public void b() {
        df.b bVar = (df.b) this.f680a.f668a.peek();
        if (bVar == null || !bVar.a()) {
            return;
        }
        if (this.f680a.f668a.remove(bVar)) {
            this.a = bVar;
        }
        ao.b bVar2 = this.a;
        if (bVar2 != null) {
            bVar2.b();
        }
    }

    @Override // com.xiaomi.push.ao.b
    /* JADX INFO: renamed from: c */
    public void mo414c() {
        ao.b bVar = this.a;
        if (bVar != null) {
            bVar.mo414c();
        }
    }
}
