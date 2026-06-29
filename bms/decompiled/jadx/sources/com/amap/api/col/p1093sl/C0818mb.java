package com.amap.api.col.p1093sl;

import android.content.Context;

/* JADX INFO: renamed from: com.amap.api.col.3sl.mb */
/* JADX INFO: compiled from: WiFiUplateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0818mb extends AbstractC0817ma {

    /* JADX INFO: renamed from: a */
    private Context f2478a;

    /* JADX INFO: renamed from: b */
    private boolean f2479b;

    public C0818mb(Context context, boolean z) {
        this.f2478a = context;
        this.f2479b = z;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0817ma
    /* JADX INFO: renamed from: c */
    protected final boolean mo2787c() {
        return C0720il.m2531j(this.f2478a) == 1 || this.f2479b;
    }
}
