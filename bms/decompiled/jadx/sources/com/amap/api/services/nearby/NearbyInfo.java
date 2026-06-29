package com.amap.api.services.nearby;

import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class NearbyInfo {

    /* JADX INFO: renamed from: a */
    private String f3411a;

    /* JADX INFO: renamed from: b */
    private LatLonPoint f3412b;

    /* JADX INFO: renamed from: c */
    private long f3413c;

    /* JADX INFO: renamed from: d */
    private int f3414d;

    /* JADX INFO: renamed from: e */
    private int f3415e;

    public int getDistance() {
        return this.f3414d;
    }

    public int getDrivingDistance() {
        return this.f3415e;
    }

    public LatLonPoint getPoint() {
        return this.f3412b;
    }

    public long getTimeStamp() {
        return this.f3413c;
    }

    public String getUserID() {
        return this.f3411a;
    }

    public void setDistance(int i) {
        this.f3414d = i;
    }

    public void setDrivingDistance(int i) {
        this.f3415e = i;
    }

    public void setPoint(LatLonPoint latLonPoint) {
        this.f3412b = latLonPoint;
    }

    public void setTimeStamp(long j) {
        this.f3413c = j;
    }

    public void setUserID(String str) {
        this.f3411a = str;
    }
}
