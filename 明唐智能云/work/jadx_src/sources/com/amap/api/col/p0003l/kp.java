package com.amap.api.col.p0003l;

import java.io.Serializable;

/* JADX INFO: compiled from: AmapCellWcdma.java */
/* JADX INFO: loaded from: classes.dex */
public final class kp extends kl implements Serializable {
    public int j;
    public int k;
    public int l;
    public int m;

    public kp() {
        this.j = 0;
        this.k = 0;
        this.l = Integer.MAX_VALUE;
        this.m = Integer.MAX_VALUE;
    }

    public kp(boolean z, boolean z2) {
        super(z, z2);
        this.j = 0;
        this.k = 0;
        this.l = Integer.MAX_VALUE;
        this.m = Integer.MAX_VALUE;
    }

    @Override // com.amap.api.col.p0003l.kl
    /* JADX INFO: renamed from: a */
    public final kl clone() {
        kp kpVar = new kp(this.h, this.i);
        kpVar.a(this);
        kpVar.j = this.j;
        kpVar.k = this.k;
        kpVar.l = this.l;
        kpVar.m = this.m;
        return kpVar;
    }

    @Override // com.amap.api.col.p0003l.kl
    public final String toString() {
        return "AmapCellWcdma{lac=" + this.j + ", cid=" + this.k + ", psc=" + this.l + ", uarfcn=" + this.m + ", mcc='" + this.a + "', mnc='" + this.b + "', signalStrength=" + this.c + ", asuLevel=" + this.d + ", lastUpdateSystemMills=" + this.e + ", lastUpdateUtcMills=" + this.f + ", age=" + this.g + ", main=" + this.h + ", newApi=" + this.i + '}';
    }
}
