package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: UpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class ja {
    ja c;

    protected abstract boolean c();

    public ja() {
    }

    public ja(ja jaVar) {
        this.c = jaVar;
    }

    public void a_(boolean z) {
        ja jaVar = this.c;
        if (jaVar != null) {
            jaVar.a_(z);
        }
    }

    public int a() {
        ja jaVar = this.c;
        return Math.min(Integer.MAX_VALUE, jaVar != null ? jaVar.a() : Integer.MAX_VALUE);
    }

    public void a_(int i) {
        ja jaVar = this.c;
        if (jaVar != null) {
            jaVar.a_(i);
        }
    }

    public final boolean d() {
        ja jaVar = this.c;
        if (jaVar != null ? jaVar.d() : true) {
            return c();
        }
        return false;
    }
}
