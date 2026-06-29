package com.amap.api.col.p1093sl;

import android.content.Context;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hg */
/* JADX INFO: compiled from: WeatherSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
abstract class AbstractC0688hg<T, V> extends AbstractC0636fi<T, V> {
    public AbstractC0688hg(Context context, T t) {
        super(context, t);
    }

    /* JADX INFO: renamed from: f */
    public final T m2240f() {
        return this.f1027b;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public String getURL() {
        return C0643fp.m1896a() + "/weather/weatherInfo?";
    }
}
