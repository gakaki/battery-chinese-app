package com.amap.api.col.p1093sl;

import com.taobao.weex.p023el.parse.Operators;
import java.io.Serializable;

/* JADX INFO: renamed from: com.amap.api.col.3sl.no */
/* JADX INFO: compiled from: AmapCellLte.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0858no extends AbstractC0855nl implements Serializable {

    /* JADX INFO: renamed from: j */
    public int f2592j;

    /* JADX INFO: renamed from: k */
    public int f2593k;

    /* JADX INFO: renamed from: l */
    public int f2594l;

    /* JADX INFO: renamed from: m */
    public int f2595m;

    /* JADX INFO: renamed from: n */
    public int f2596n;

    public C0858no() {
        this.f2592j = 0;
        this.f2593k = 0;
        this.f2594l = Integer.MAX_VALUE;
        this.f2595m = Integer.MAX_VALUE;
        this.f2596n = Integer.MAX_VALUE;
    }

    public C0858no(boolean z) {
        super(z, true);
        this.f2592j = 0;
        this.f2593k = 0;
        this.f2594l = Integer.MAX_VALUE;
        this.f2595m = Integer.MAX_VALUE;
        this.f2596n = Integer.MAX_VALUE;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0855nl
    /* JADX INFO: renamed from: a */
    public final AbstractC0855nl clone() {
        C0858no c0858no = new C0858no(this.f2579h);
        c0858no.m3535a(this);
        c0858no.f2592j = this.f2592j;
        c0858no.f2593k = this.f2593k;
        c0858no.f2594l = this.f2594l;
        c0858no.f2595m = this.f2595m;
        c0858no.f2596n = this.f2596n;
        return c0858no;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0855nl
    public final String toString() {
        return "AmapCellLte{tac=" + this.f2592j + ", ci=" + this.f2593k + ", pci=" + this.f2594l + ", earfcn=" + this.f2595m + ", timingAdvance=" + this.f2596n + ", mcc='" + this.f2572a + "', mnc='" + this.f2573b + "', signalStrength=" + this.f2574c + ", asuLevel=" + this.f2575d + ", lastUpdateSystemMills=" + this.f2576e + ", lastUpdateUtcMills=" + this.f2577f + ", age=" + this.f2578g + ", main=" + this.f2579h + ", newApi=" + this.f2580i + Operators.BLOCK_END;
    }
}
