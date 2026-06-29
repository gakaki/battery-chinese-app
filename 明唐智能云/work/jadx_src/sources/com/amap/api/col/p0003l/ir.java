package com.amap.api.col.p0003l;

import com.xiaomi.mipush.sdk.Constants;

/* JADX INFO: compiled from: LogJsonDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class ir extends iu {
    private StringBuilder a;
    private boolean b;

    public ir() {
        this.a = new StringBuilder();
        this.b = true;
    }

    public ir(iu iuVar) {
        super(iuVar);
        this.a = new StringBuilder();
        this.b = true;
    }

    @Override // com.amap.api.col.p0003l.iu
    protected final byte[] a(byte[] bArr) {
        byte[] bArrA = fv.a(this.a.toString());
        this.d = bArrA;
        this.b = true;
        StringBuilder sb = this.a;
        sb.delete(0, sb.length());
        return bArrA;
    }

    @Override // com.amap.api.col.p0003l.iu
    public final void b(byte[] bArr) {
        String strA = fv.a(bArr);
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
