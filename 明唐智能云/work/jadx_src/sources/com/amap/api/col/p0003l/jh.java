package com.amap.api.col.p0003l;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/* JADX INFO: compiled from: AbstractBuilder.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class jh {
    jj a;
    private ByteBuffer b;

    jh(int i) {
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(i);
        this.b = byteBufferAllocate;
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        this.a = new jj(this.b);
    }

    public final jh a() {
        this.a.a(this.b);
        return this;
    }
}
