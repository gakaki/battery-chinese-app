package com.amap.api.col.p0003l;

import java.io.Serializable;

/* JADX INFO: compiled from: AmapCellCdma.java */
/* JADX INFO: loaded from: classes.dex */
public final class km extends kl implements Serializable {
    public int j;
    public int k;
    public int l;
    public int m;
    public int n;

    public km() {
        this.j = 0;
        this.k = 0;
        this.l = 0;
    }

    public km(boolean z, boolean z2) {
        super(z, z2);
        this.j = 0;
        this.k = 0;
        this.l = 0;
    }

    @Override // com.amap.api.col.p0003l.kl
    /* JADX INFO: renamed from: a */
    public final kl clone() {
        km kmVar = new km(this.h, this.i);
        kmVar.a(this);
        kmVar.j = this.j;
        kmVar.k = this.k;
        kmVar.l = this.l;
        kmVar.m = this.m;
        kmVar.n = this.n;
        return kmVar;
    }

    @Override // com.amap.api.col.p0003l.kl
    public final String toString() {
        return "AmapCellCdma{sid=" + this.j + ", nid=" + this.k + ", bid=" + this.l + ", latitude=" + this.m + ", longitude=" + this.n + ", mcc='" + this.a + "', mnc='" + this.b + "', signalStrength=" + this.c + ", asuLevel=" + this.d + ", lastUpdateSystemMills=" + this.e + ", lastUpdateUtcMills=" + this.f + ", age=" + this.g + ", main=" + this.h + ", newApi=" + this.i + '}';
    }
}
