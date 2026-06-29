package com.amap.api.col.s;

import android.content.Context;

/* JADX INFO: compiled from: WiFiUplateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class ev extends eu {
    private Context a;
    private boolean b;

    public ev(Context context) {
        this.b = false;
        this.a = context;
        this.b = false;
    }

    @Override // com.amap.api.col.s.eu
    protected final boolean a() {
        return ca.i(this.a) == 1 || this.b;
    }
}
