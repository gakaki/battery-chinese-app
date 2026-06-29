package com.amap.api.col.s;

import com.xiaomi.mipush.sdk.Constants;

/* JADX INFO: compiled from: LogJsonDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class el extends eo {
    private StringBuilder a;
    private boolean b;

    public el() {
        this.a = new StringBuilder();
        this.b = true;
    }

    public el(eo eoVar) {
        super(eoVar);
        this.a = new StringBuilder();
        this.b = true;
    }

    @Override // com.amap.api.col.s.eo
    protected final byte[] a(byte[] bArr) {
        byte[] bArrA = ci.a(this.a.toString());
        this.d = bArrA;
        this.b = true;
        StringBuilder sb = this.a;
        sb.delete(0, sb.length());
        return bArrA;
    }

    @Override // com.amap.api.col.s.eo
    public final void b(byte[] bArr) {
        String strA = ci.a(bArr);
        if (this.b) {
            this.b = false;
        } else {
            this.a.append(Constants.ACCEPT_TIME_SEPARATOR_SP);
        }
        StringBuilder sb = this.a;
        sb.append("{\"log\":\"");
        sb.append(strA);
        sb.append("\"}");
    }
}
