package com.amap.api.services.route;

/* JADX INFO: loaded from: classes.dex */
public class Cost {

    /* JADX INFO: renamed from: a */
    private float f3577a;

    /* JADX INFO: renamed from: b */
    private float f3578b;

    /* JADX INFO: renamed from: c */
    private String f3579c;

    /* JADX INFO: renamed from: d */
    private float f3580d;

    /* JADX INFO: renamed from: e */
    private int f3581e;

    public float getDuration() {
        return this.f3577a;
    }

    public float getTollDistance() {
        return this.f3578b;
    }

    public String getTollRoad() {
        return this.f3579c;
    }

    public float getTolls() {
        return this.f3580d;
    }

    public int getTrafficLights() {
        return this.f3581e;
    }

    public void setDuration(float f) {
        this.f3577a = f;
    }

    public void setTollDistance(float f) {
        this.f3578b = f;
    }

    public void setTollRoad(String str) {
        this.f3579c = str;
    }

    public void setTolls(float f) {
        this.f3580d = f;
    }

    public void setTrafficLights(int i) {
        this.f3581e = i;
    }
}
