package com.amap.api.col.p1093sl;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/* JADX INFO: renamed from: com.amap.api.col.3sl.mh */
/* JADX INFO: compiled from: AbstractBuilder.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0824mh {

    /* JADX INFO: renamed from: a */
    C0826mj f2513a;

    /* JADX INFO: renamed from: b */
    private ByteBuffer f2514b;

    AbstractC0824mh(int i) {
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(i);
        this.f2514b = byteBufferAllocate;
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        this.f2513a = new C0826mj(this.f2514b);
    }

    /* JADX INFO: renamed from: a */
    public final AbstractC0824mh m3345a() {
        this.f2513a.m3624a(this.f2514b);
        return this;
    }
}
