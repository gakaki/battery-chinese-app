package com.vivo.push.d;

import com.amap.api.services.core.AMapException;

/* JADX INFO: compiled from: UnbindAppSendCommandTask.java */
/* JADX INFO: loaded from: classes2.dex */
final class ai extends com.vivo.push.l {
    ai(com.vivo.push.o oVar) {
        super(oVar);
    }

    @Override // com.vivo.push.l
    protected final void a(com.vivo.push.o oVar) {
        com.vivo.push.b.c cVar = (com.vivo.push.b.c) oVar;
        com.vivo.push.model.b bVarA = com.vivo.push.util.t.a(this.a);
        if (bVarA == null) {
            com.vivo.push.e.a().a(cVar.h(), AMapException.CODE_AMAP_ACCESS_TOO_FREQUENT, new Object[0]);
            return;
        }
        String strA = bVarA.a();
        if (bVarA.c()) {
            com.vivo.push.e.a().a(cVar.h(), 1004, new Object[0]);
            oVar = new com.vivo.push.b.e();
        } else {
            int iA = com.vivo.push.util.s.a(cVar);
            if (iA != 0) {
                com.vivo.push.e.a().a(cVar.h(), iA, new Object[0]);
                return;
            }
        }
        com.vivo.push.a.a.a(this.a, strA, oVar);
    }
}
