package com.amap.api.col.s;

import android.content.Context;

/* JADX INFO: compiled from: WeatherSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
abstract class bd<T, V> extends f<T, V> {
    public bd(Context context, T t) {
        super(context, t);
    }

    public T c_() {
        return this.b;
    }

    @Override // com.amap.api.col.s.dz
    public String b() {
        return m.a() + "/weather/weatherInfo?";
    }
}
