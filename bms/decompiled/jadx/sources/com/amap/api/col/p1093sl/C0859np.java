package com.amap.api.col.p1093sl;

import com.taobao.weex.p023el.parse.Operators;
import java.io.Serializable;

/* JADX INFO: renamed from: com.amap.api.col.3sl.np */
/* JADX INFO: compiled from: AmapCellWcdma.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0859np extends AbstractC0855nl implements Serializable {

    /* JADX INFO: renamed from: j */
    public int f2597j;

    /* JADX INFO: renamed from: k */
    public int f2598k;

    /* JADX INFO: renamed from: l */
    public int f2599l;

    /* JADX INFO: renamed from: m */
    public int f2600m;

    public C0859np() {
        this.f2597j = 0;
        this.f2598k = 0;
        this.f2599l = Integer.MAX_VALUE;
        this.f2600m = Integer.MAX_VALUE;
    }

    public C0859np(boolean z, boolean z2) {
        super(z, z2);
        this.f2597j = 0;
        this.f2598k = 0;
        this.f2599l = Integer.MAX_VALUE;
        this.f2600m = Integer.MAX_VALUE;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0855nl
    /* JADX INFO: renamed from: a */
    public final AbstractC0855nl clone() {
        C0859np c0859np = new C0859np(this.f2579h, this.f2580i);
        c0859np.m3535a(this);
        c0859np.f2597j = this.f2597j;
        c0859np.f2598k = this.f2598k;
        c0859np.f2599l = this.f2599l;
        c0859np.f2600m = this.f2600m;
        return c0859np;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0855nl
    public final String toString() {
        return "AmapCellWcdma{lac=" + this.f2597j + ", cid=" + this.f2598k + ", psc=" + this.f2599l + ", uarfcn=" + this.f2600m + ", mcc='" + this.f2572a + "', mnc='" + this.f2573b + "', signalStrength=" + this.f2574c + ", asuLevel=" + this.f2575d + ", lastUpdateSystemMills=" + this.f2576e + ", lastUpdateUtcMills=" + this.f2577f + ", age=" + this.f2578g + ", main=" + this.f2579h + ", newApi=" + this.f2580i + Operators.BLOCK_END;
    }
}
