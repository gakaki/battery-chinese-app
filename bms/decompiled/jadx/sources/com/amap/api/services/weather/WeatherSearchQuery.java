package com.amap.api.services.weather;

import com.amap.api.col.p1093sl.C0644fq;

/* JADX INFO: loaded from: classes.dex */
public class WeatherSearchQuery implements Cloneable {
    public static final int WEATHER_TYPE_FORECAST = 2;
    public static final int WEATHER_TYPE_LIVE = 1;

    /* JADX INFO: renamed from: a */
    private String f3953a;

    /* JADX INFO: renamed from: b */
    private int f3954b;

    public String getCity() {
        return this.f3953a;
    }

    public int getType() {
        return this.f3954b;
    }

    public WeatherSearchQuery(String str, int i) {
        this.f3953a = str;
        this.f3954b = i;
    }

    public WeatherSearchQuery() {
        this.f3954b = 1;
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public WeatherSearchQuery m7815clone() {
        try {
            super.clone();
        } catch (CloneNotSupportedException e) {
            C0644fq.m1911a(e, "WeatherSearchQuery", "clone");
        }
        return new WeatherSearchQuery(this.f3953a, this.f3954b);
    }
}
