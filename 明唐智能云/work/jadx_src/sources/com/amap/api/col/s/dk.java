package com.amap.api.col.s;

/* JADX INFO: compiled from: ADDNumEncryptProcessor.java */
/* JADX INFO: loaded from: classes.dex */
public final class dk extends dm {
    dk() {
    }

    public dk(dm dmVar) {
        super(dmVar);
    }

    @Override // com.amap.api.col.s.dm
    protected final byte[] a(byte[] bArr) {
        return ci.a(ci.a(bArr) + "||1");
    }
}
