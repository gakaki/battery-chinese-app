package com.amap.api.col.p1093sl;

import com.taobao.weex.p023el.parse.Operators;
import java.io.Serializable;

/* JADX INFO: renamed from: com.amap.api.col.3sl.nn */
/* JADX INFO: compiled from: AmapCellGsm.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0857nn extends AbstractC0855nl implements Serializable {

    /* JADX INFO: renamed from: j */
    public int f2586j;

    /* JADX INFO: renamed from: k */
    public int f2587k;

    /* JADX INFO: renamed from: l */
    public int f2588l;

    /* JADX INFO: renamed from: m */
    public int f2589m;

    /* JADX INFO: renamed from: n */
    public int f2590n;

    /* JADX INFO: renamed from: o */
    public int f2591o;

    public C0857nn() {
        this.f2586j = 0;
        this.f2587k = 0;
        this.f2588l = Integer.MAX_VALUE;
        this.f2589m = Integer.MAX_VALUE;
        this.f2590n = Integer.MAX_VALUE;
        this.f2591o = Integer.MAX_VALUE;
    }

    public C0857nn(boolean z, boolean z2) {
        super(z, z2);
        this.f2586j = 0;
        this.f2587k = 0;
        this.f2588l = Integer.MAX_VALUE;
        this.f2589m = Integer.MAX_VALUE;
        this.f2590n = Integer.MAX_VALUE;
        this.f2591o = Integer.MAX_VALUE;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0855nl
    /* JADX INFO: renamed from: a */
    public final AbstractC0855nl clone() {
        C0857nn c0857nn = new C0857nn(this.f2579h, this.f2580i);
        c0857nn.m3535a(this);
        c0857nn.f2586j = this.f2586j;
        c0857nn.f2587k = this.f2587k;
        c0857nn.f2588l = this.f2588l;
        c0857nn.f2589m = this.f2589m;
        c0857nn.f2590n = this.f2590n;
        c0857nn.f2591o = this.f2591o;
        return c0857nn;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0855nl
    public final String toString() {
        return "AmapCellGsm{lac=" + this.f2586j + ", cid=" + this.f2587k + ", psc=" + this.f2588l + ", arfcn=" + this.f2589m + ", bsic=" + this.f2590n + ", timingAdvance=" + this.f2591o + ", mcc='" + this.f2572a + "', mnc='" + this.f2573b + "', signalStrength=" + this.f2574c + ", asuLevel=" + this.f2575d + ", lastUpdateSystemMills=" + this.f2576e + ", lastUpdateUtcMills=" + this.f2577f + ", age=" + this.f2578g + ", main=" + this.f2579h + ", newApi=" + this.f2580i + Operators.BLOCK_END;
    }
}
