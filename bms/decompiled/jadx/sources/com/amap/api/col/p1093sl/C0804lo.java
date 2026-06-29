package com.amap.api.col.p1093sl;

import java.io.ByteArrayOutputStream;
import java.io.IOException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lo */
/* JADX INFO: compiled from: ByteJoinDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0804lo extends AbstractC0810lu {

    /* JADX INFO: renamed from: a */
    ByteArrayOutputStream f2240a;

    public C0804lo() {
        this.f2240a = new ByteArrayOutputStream();
    }

    public C0804lo(AbstractC0810lu abstractC0810lu) {
        super(abstractC0810lu);
        this.f2240a = new ByteArrayOutputStream();
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0810lu
    /* JADX INFO: renamed from: a */
    protected final byte[] mo3218a(byte[] bArr) {
        byte[] byteArray = this.f2240a.toByteArray();
        try {
            this.f2240a.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
        this.f2240a = new ByteArrayOutputStream();
        return byteArray;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0810lu
    /* JADX INFO: renamed from: b */
    public final void mo3219b(byte[] bArr) {
        try {
            this.f2240a.write(bArr);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
