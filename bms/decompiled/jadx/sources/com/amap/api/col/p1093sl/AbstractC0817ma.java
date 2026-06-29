package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ma */
/* JADX INFO: compiled from: UpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0817ma {

    /* JADX INFO: renamed from: c */
    AbstractC0817ma f2477c;

    /* JADX INFO: renamed from: c */
    protected abstract boolean mo2787c();

    public AbstractC0817ma() {
    }

    public AbstractC0817ma(AbstractC0817ma abstractC0817ma) {
        this.f2477c = abstractC0817ma;
    }

    /* JADX INFO: renamed from: a_ */
    public void mo3226a_(boolean z) {
        AbstractC0817ma abstractC0817ma = this.f2477c;
        if (abstractC0817ma != null) {
            abstractC0817ma.mo3226a_(z);
        }
    }

    /* JADX INFO: renamed from: a */
    public int mo2783a() {
        AbstractC0817ma abstractC0817ma = this.f2477c;
        return Math.min(Integer.MAX_VALUE, abstractC0817ma != null ? abstractC0817ma.mo2783a() : Integer.MAX_VALUE);
    }

    /* JADX INFO: renamed from: a_ */
    public void mo3225a_(int i) {
        AbstractC0817ma abstractC0817ma = this.f2477c;
        if (abstractC0817ma != null) {
            abstractC0817ma.mo3225a_(i);
        }
    }

    /* JADX INFO: renamed from: d */
    public final boolean m3305d() {
        AbstractC0817ma abstractC0817ma = this.f2477c;
        if (abstractC0817ma == null || abstractC0817ma.m3305d()) {
            return mo2787c();
        }
        return false;
    }
}
