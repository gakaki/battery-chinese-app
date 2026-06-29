package com.unicom.online.account.kernel;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends Exception {
    private final int a;
    private final String b;

    public u(p pVar) {
        super(pVar.A);
        this.a = Integer.parseInt(pVar.z);
        this.b = pVar.A;
    }

    public u(p pVar, Exception exc) {
        super(pVar.A);
        this.a = Integer.parseInt(pVar.z);
        this.b = pVar.A + " case by : " + exc.getMessage();
    }
}
