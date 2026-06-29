package com.amap.api.col.s;

/* JADX INFO: compiled from: UpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class eu {
    eu c;

    protected abstract boolean a();

    public eu() {
    }

    public eu(eu euVar) {
        this.c = euVar;
    }

    public void a(boolean z) {
        eu euVar = this.c;
        if (euVar != null) {
            euVar.a(z);
        }
    }

    public int b() {
        eu euVar = this.c;
        return Math.min(Integer.MAX_VALUE, euVar != null ? euVar.b() : Integer.MAX_VALUE);
    }

    public void a(int i) {
        eu euVar = this.c;
        if (euVar != null) {
            euVar.a(i);
        }
    }

    public final boolean c() {
        eu euVar = this.c;
        if (euVar != null ? euVar.c() : true) {
            return a();
        }
        return false;
    }
}
