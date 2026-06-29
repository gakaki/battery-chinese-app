package com.amap.api.col.p1093sl;

import com.taobao.weex.p023el.parse.Operators;
import java.io.Serializable;

/* JADX INFO: renamed from: com.amap.api.col.3sl.nl */
/* JADX INFO: compiled from: AmapCell.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0855nl implements Serializable {

    /* JADX INFO: renamed from: a */
    public String f2572a;

    /* JADX INFO: renamed from: b */
    public String f2573b;

    /* JADX INFO: renamed from: c */
    public int f2574c;

    /* JADX INFO: renamed from: d */
    public int f2575d;

    /* JADX INFO: renamed from: e */
    public long f2576e;

    /* JADX INFO: renamed from: f */
    public long f2577f;

    /* JADX INFO: renamed from: g */
    public int f2578g;

    /* JADX INFO: renamed from: h */
    public boolean f2579h;

    /* JADX INFO: renamed from: i */
    public boolean f2580i;

    @Override // 
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public abstract AbstractC0855nl clone();

    public AbstractC0855nl() {
        this.f2572a = "";
        this.f2573b = "";
        this.f2574c = 99;
        this.f2575d = Integer.MAX_VALUE;
        this.f2576e = 0L;
        this.f2577f = 0L;
        this.f2578g = 0;
        this.f2580i = true;
    }

    public AbstractC0855nl(boolean z, boolean z2) {
        this.f2572a = "";
        this.f2573b = "";
        this.f2574c = 99;
        this.f2575d = Integer.MAX_VALUE;
        this.f2576e = 0L;
        this.f2577f = 0L;
        this.f2578g = 0;
        this.f2579h = z;
        this.f2580i = z2;
    }

    /* JADX INFO: renamed from: b */
    public final int m3536b() {
        return m3533a(this.f2572a);
    }

    /* JADX INFO: renamed from: c */
    public final int m3537c() {
        return m3533a(this.f2573b);
    }

    /* JADX INFO: renamed from: a */
    private static int m3533a(String str) {
        try {
            return Integer.parseInt(str);
        } catch (Exception e) {
            C0865nv.m3591a(e);
            return 0;
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3535a(AbstractC0855nl abstractC0855nl) {
        this.f2572a = abstractC0855nl.f2572a;
        this.f2573b = abstractC0855nl.f2573b;
        this.f2574c = abstractC0855nl.f2574c;
        this.f2575d = abstractC0855nl.f2575d;
        this.f2576e = abstractC0855nl.f2576e;
        this.f2577f = abstractC0855nl.f2577f;
        this.f2578g = abstractC0855nl.f2578g;
        this.f2579h = abstractC0855nl.f2579h;
        this.f2580i = abstractC0855nl.f2580i;
    }

    public String toString() {
        return "AmapCell{mcc=" + this.f2572a + ", mnc=" + this.f2573b + ", signalStrength=" + this.f2574c + ", asulevel=" + this.f2575d + ", lastUpdateSystemMills=" + this.f2576e + ", lastUpdateUtcMills=" + this.f2577f + ", age=" + this.f2578g + ", main=" + this.f2579h + ", newapi=" + this.f2580i + Operators.BLOCK_END;
    }
}
