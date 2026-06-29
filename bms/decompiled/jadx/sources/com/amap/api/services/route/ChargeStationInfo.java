package com.amap.api.services.route;

import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class ChargeStationInfo {

    /* JADX INFO: renamed from: a */
    private int f3565a;

    /* JADX INFO: renamed from: b */
    private LatLonPoint f3566b;

    /* JADX INFO: renamed from: c */
    private LatLonPoint f3567c;

    /* JADX INFO: renamed from: d */
    private String f3568d;

    /* JADX INFO: renamed from: e */
    private String f3569e;

    /* JADX INFO: renamed from: f */
    private String f3570f;

    /* JADX INFO: renamed from: g */
    private int f3571g;

    /* JADX INFO: renamed from: h */
    private int f3572h;

    /* JADX INFO: renamed from: i */
    private int f3573i;

    /* JADX INFO: renamed from: j */
    private int f3574j;

    /* JADX INFO: renamed from: k */
    private int f3575k;

    /* JADX INFO: renamed from: l */
    private int f3576l;

    public int getAmperage() {
        return this.f3576l;
    }

    public String getBrandName() {
        return this.f3570f;
    }

    public int getChargePercent() {
        return this.f3572h;
    }

    public int getChargeTime() {
        return this.f3573i;
    }

    public int getMaxPower() {
        return this.f3571g;
    }

    public String getName() {
        return this.f3569e;
    }

    public String getPoiId() {
        return this.f3568d;
    }

    public LatLonPoint getProjectivePoint() {
        return this.f3567c;
    }

    public int getRemainingCapacity() {
        return this.f3574j;
    }

    public LatLonPoint getShowPoint() {
        return this.f3566b;
    }

    public int getStepIndex() {
        return this.f3565a;
    }

    public int getVoltage() {
        return this.f3575k;
    }

    public void setAmperage(int i) {
        this.f3576l = i;
    }

    public void setBrandName(String str) {
        this.f3570f = str;
    }

    public void setChargePercent(int i) {
        this.f3572h = i;
    }

    public void setChargeTime(int i) {
        this.f3573i = i;
    }

    public void setMaxPower(int i) {
        this.f3571g = i;
    }

    public void setName(String str) {
        this.f3569e = str;
    }

    public void setPoiId(String str) {
        this.f3568d = str;
    }

    public void setProjectivePoint(LatLonPoint latLonPoint) {
        this.f3567c = latLonPoint;
    }

    public void setRemainingCapacity(int i) {
        this.f3574j = i;
    }

    public void setShowPoint(LatLonPoint latLonPoint) {
        this.f3566b = latLonPoint;
    }

    public void setStepIndex(int i) {
        this.f3565a = i;
    }

    public void setVoltage(int i) {
        this.f3575k = i;
    }
}
