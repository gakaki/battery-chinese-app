package com.amap.api.col.s;

import java.io.ByteArrayOutputStream;
import java.io.IOException;

/* JADX INFO: compiled from: ByteJoinDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class ei extends eo {
    ByteArrayOutputStream a;

    public ei() {
        this.a = new ByteArrayOutputStream();
    }

    public ei(eo eoVar) {
        super(eoVar);
        this.a = new ByteArrayOutputStream();
    }

    @Override // com.amap.api.col.s.eo
    protected final byte[] a(byte[] bArr) {
        byte[] byteArray = this.a.toByteArray();
        try {
            this.a.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
        this.a = new ByteArrayOutputStream();
        return byteArray;
    }

    @Override // com.amap.api.col.s.eo
    public final void b(byte[] bArr) {
        try {
            this.a.write(bArr);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
