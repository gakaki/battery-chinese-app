package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jf */
/* JADX INFO: compiled from: AMapRecallLogUpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0741jf extends AbstractC0817ma {

    /* JADX INFO: renamed from: g */
    private static int f1790g = 10000000;

    /* JADX INFO: renamed from: a */
    protected int f1791a;

    /* JADX INFO: renamed from: b */
    protected long f1792b;

    /* JADX INFO: renamed from: d */
    private boolean f1793d;

    /* JADX INFO: renamed from: e */
    private boolean f1794e;

    /* JADX INFO: renamed from: f */
    private int f1795f;

    /* JADX INFO: renamed from: h */
    private long f1796h;

    @Override // com.amap.api.col.p1093sl.AbstractC0817ma
    /* JADX INFO: renamed from: a */
    public final int mo2783a() {
        return 320000;
    }

    /* JADX INFO: renamed from: a */
    public final void m2784a(int i) {
        if (i <= 0) {
            return;
        }
        this.f1796h += (long) i;
    }

    /* JADX INFO: renamed from: a */
    public final void m2785a(boolean z) {
        this.f1794e = z;
    }

    /* JADX INFO: renamed from: b */
    public final long m2786b() {
        return this.f1796h;
    }

    public C0741jf(boolean z, AbstractC0817ma abstractC0817ma, long j, int i) {
        super(abstractC0817ma);
        this.f1794e = false;
        this.f1793d = z;
        this.f1791a = 600000;
        this.f1796h = j;
        this.f1795f = i;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0817ma
    /* JADX INFO: renamed from: c */
    protected final boolean mo2787c() {
        if (this.f1794e && this.f1796h <= this.f1795f) {
            return true;
        }
        if (!this.f1793d || this.f1796h >= this.f1795f) {
            return false;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - this.f1792b < this.f1791a) {
            return false;
        }
        this.f1792b = jCurrentTimeMillis;
        return true;
    }
}
