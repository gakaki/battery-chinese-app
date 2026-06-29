package com.cmic.gen.sdk.c.c;

import com.cmic.gen.sdk.c.b.e;
import com.cmic.gen.sdk.e.p;

/* JADX INFO: loaded from: classes.dex */
public class b extends c {
    private final e b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f391c;

    b(String str, e eVar, String str2, String str3) {
        super(str, eVar, str2, str3);
        this.f391c = false;
        this.b = eVar;
    }

    public void a(com.cmic.gen.sdk.a aVar) {
        String[] strArrA;
        com.cmic.gen.sdk.c.b.a aVarC = this.b.c();
        aVarC.u(aVar.b("socketip"));
        com.cmic.gen.sdk.e.c.b("GetPrePhonescripParam", "socket socketip = " + aVar.b("socketip"));
        if (!this.f391c) {
            if (aVar.b("isCloseIpv4", false)) {
                strArrA = null;
            } else {
                strArrA = p.a(true);
                aVarC.q(strArrA[0]);
            }
            if (!aVar.b("isCloseIpv6", false)) {
                if (strArrA == null) {
                    strArrA = p.a(true);
                }
                aVarC.r(strArrA[1]);
            }
            this.f391c = true;
        }
        aVarC.n(aVarC.v(aVar.b(com.alipay.sdk.m.w.a.t)));
        this.b.a(aVarC);
        this.b.a(true);
        this.a = this.b.b().toString();
    }
}
