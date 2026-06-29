package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: ADDNumEncryptProcessor.java */
/* JADX INFO: loaded from: classes.dex */
public final class hn extends hp {
    hn() {
    }

    public hn(hp hpVar) {
        super(hpVar);
    }

    @Override // com.amap.api.col.p0003l.hp
    protected final byte[] a(byte[] bArr) {
        return fv.a(fv.a(bArr) + "||1");
    }
}
