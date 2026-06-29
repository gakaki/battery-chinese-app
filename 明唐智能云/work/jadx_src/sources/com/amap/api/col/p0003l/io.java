package com.amap.api.col.p0003l;

import java.io.ByteArrayOutputStream;
import java.io.IOException;

/* JADX INFO: compiled from: ByteJoinDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class io extends iu {
    ByteArrayOutputStream a;

    public io() {
        this.a = new ByteArrayOutputStream();
    }

    public io(iu iuVar) {
        super(iuVar);
        this.a = new ByteArrayOutputStream();
    }

    @Override // com.amap.api.col.p0003l.iu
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

    @Override // com.amap.api.col.p0003l.iu
    public final void b(byte[] bArr) {
        try {
            this.a.write(bArr);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
