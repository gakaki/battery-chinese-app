package com.amap.api.col.p0003l;

import android.content.Context;

/* JADX INFO: compiled from: WiFiUplateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class jb extends ja {
    private Context a;
    private boolean b;

    public jb(Context context, boolean z) {
        this.b = false;
        this.a = context;
        this.b = z;
    }

    @Override // com.amap.api.col.p0003l.ja
    protected final boolean c() {
        return fm.j(this.a) == 1 || this.b;
    }
}
