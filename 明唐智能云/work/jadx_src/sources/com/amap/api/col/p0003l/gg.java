package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: AMapRecallLogUpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class gg extends ja {
    private static int g = 10000000;
    protected int a;
    protected long b;
    private boolean d;
    private boolean e;
    private int f;
    private long h;

    @Override // com.amap.api.col.p0003l.ja
    public final int a() {
        return 320000;
    }

    public gg(boolean z, ja jaVar, long j, int i) {
        super(jaVar);
        this.d = false;
        this.e = false;
        this.f = g;
        this.h = 0L;
        this.d = z;
        this.a = 600000;
        this.h = j;
        this.f = i;
    }

    public final void a(boolean z) {
        this.e = z;
    }

    public final void a(int i) {
        if (i <= 0) {
            return;
        }
        this.h += (long) i;
    }

    public final long b() {
        return this.h;
    }

    @Override // com.amap.api.col.p0003l.ja
    protected final boolean c() {
        if (this.e && this.h <= this.f) {
            return true;
        }
        if (!this.d || this.h >= this.f) {
            return false;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - this.b < this.a) {
            return false;
        }
        this.b = jCurrentTimeMillis;
        return true;
    }
}
