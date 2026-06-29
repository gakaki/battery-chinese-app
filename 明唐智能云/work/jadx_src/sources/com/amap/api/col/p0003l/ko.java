package com.amap.api.col.p0003l;

import java.io.Serializable;

/* JADX INFO: compiled from: AmapCellLte.java */
/* JADX INFO: loaded from: classes.dex */
public final class ko extends kl implements Serializable {
    public int j;
    public int k;
    public int l;
    public int m;
    public int n;

    public ko() {
        this.j = 0;
        this.k = 0;
        this.l = Integer.MAX_VALUE;
        this.m = Integer.MAX_VALUE;
        this.n = Integer.MAX_VALUE;
    }

    public ko(boolean z) {
        super(z, true);
        this.j = 0;
        this.k = 0;
        this.l = Integer.MAX_VALUE;
        this.m = Integer.MAX_VALUE;
        this.n = Integer.MAX_VALUE;
    }

    @Override // com.amap.api.col.p0003l.kl
    /* JADX INFO: renamed from: a */
    public final kl clone() {
        ko koVar = new ko(this.h);
        koVar.a(this);
        koVar.j = this.j;
        koVar.k = this.k;
        koVar.l = this.l;
        koVar.m = this.m;
        koVar.n = this.n;
        return koVar;
    }

    @Override // com.amap.api.col.p0003l.kl
    public final String toString() {
        return "AmapCellLte{tac=" + this.j + ", ci=" + this.k + ", pci=" + this.l + ", earfcn=" + this.m + ", timingAdvance=" + this.n + ", mcc='" + this.a + "', mnc='" + this.b + "', signalStrength=" + this.c + ", asuLevel=" + this.d + ", lastUpdateSystemMills=" + this.e + ", lastUpdateUtcMills=" + this.f + ", age=" + this.g + ", main=" + this.h + ", newApi=" + this.i + '}';
    }
}
