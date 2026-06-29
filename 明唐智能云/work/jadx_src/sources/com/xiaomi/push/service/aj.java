package com.xiaomi.push.service;

import android.text.TextUtils;
import com.xiaomi.push.hj;
import com.xiaomi.push.ht;
import com.xiaomi.push.ii;
import com.xiaomi.push.it;
import com.xiaomi.push.service.bx;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
final class aj extends bx.a {
    final /* synthetic */ XMPushService a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ t f1349a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    aj(String str, long j, XMPushService xMPushService, t tVar) {
        super(str, j);
        this.a = xMPushService;
        this.f1349a = tVar;
    }

    @Override // com.xiaomi.push.service.bx.a
    void a(bx bxVar) {
        com.xiaomi.push.ba baVarA = com.xiaomi.push.ba.a(this.a);
        String strA = bxVar.a("MSAID", "msaid");
        String str = baVarA.b() + baVarA.mo319a() + baVarA.c() + baVarA.d();
        if (TextUtils.isEmpty(str) || TextUtils.equals(strA, str)) {
            return;
        }
        bxVar.a("MSAID", "msaid", str);
        ii iiVar = new ii();
        iiVar.b(this.f1349a.d);
        iiVar.c(ht.ClientInfoUpdate.f966a);
        iiVar.a(bd.a());
        iiVar.a(new HashMap());
        baVarA.a(iiVar.m687a());
        byte[] bArrA = it.a(ah.a(this.a.getPackageName(), this.f1349a.d, iiVar, hj.Notification));
        XMPushService xMPushService = this.a;
        xMPushService.a(xMPushService.getPackageName(), bArrA, true);
    }
}
