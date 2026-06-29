package com.amap.api.col.p1093sl;

import com.taobao.weex.p023el.parse.Operators;
import java.io.Serializable;

/* JADX INFO: renamed from: com.amap.api.col.3sl.nm */
/* JADX INFO: compiled from: AmapCellCdma.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0856nm extends AbstractC0855nl implements Serializable {

    /* JADX INFO: renamed from: j */
    public int f2581j;

    /* JADX INFO: renamed from: k */
    public int f2582k;

    /* JADX INFO: renamed from: l */
    public int f2583l;

    /* JADX INFO: renamed from: m */
    public int f2584m;

    /* JADX INFO: renamed from: n */
    public int f2585n;

    public C0856nm() {
        this.f2581j = 0;
        this.f2582k = 0;
        this.f2583l = 0;
    }

    public C0856nm(boolean z, boolean z2) {
        super(z, z2);
        this.f2581j = 0;
        this.f2582k = 0;
        this.f2583l = 0;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0855nl
    /* JADX INFO: renamed from: a */
    public final AbstractC0855nl clone() {
        C0856nm c0856nm = new C0856nm(this.f2579h, this.f2580i);
        c0856nm.m3535a(this);
        c0856nm.f2581j = this.f2581j;
        c0856nm.f2582k = this.f2582k;
        c0856nm.f2583l = this.f2583l;
        c0856nm.f2584m = this.f2584m;
        c0856nm.f2585n = this.f2585n;
        return c0856nm;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0855nl
    public final String toString() {
        return "AmapCellCdma{sid=" + this.f2581j + ", nid=" + this.f2582k + ", bid=" + this.f2583l + ", latitude=" + this.f2584m + ", longitude=" + this.f2585n + ", mcc='" + this.f2572a + "', mnc='" + this.f2573b + "', signalStrength=" + this.f2574c + ", asuLevel=" + this.f2575d + ", lastUpdateSystemMills=" + this.f2576e + ", lastUpdateUtcMills=" + this.f2577f + ", age=" + this.f2578g + ", main=" + this.f2579h + ", newApi=" + this.f2580i + Operators.BLOCK_END;
    }
}
