package com.amap.api.services.help;

import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class InputtipsQuery implements Cloneable {

    /* JADX INFO: renamed from: a */
    private String f3398a;

    /* JADX INFO: renamed from: b */
    private String f3399b;

    /* JADX INFO: renamed from: c */
    private boolean f3400c = false;

    /* JADX INFO: renamed from: d */
    private String f3401d = null;

    /* JADX INFO: renamed from: e */
    private LatLonPoint f3402e;

    public String getCity() {
        return this.f3399b;
    }

    public boolean getCityLimit() {
        return this.f3400c;
    }

    public String getKeyword() {
        return this.f3398a;
    }

    public LatLonPoint getLocation() {
        return this.f3402e;
    }

    public String getType() {
        return this.f3401d;
    }

    public void setCityLimit(boolean z) {
        this.f3400c = z;
    }

    public void setLocation(LatLonPoint latLonPoint) {
        this.f3402e = latLonPoint;
    }

    public void setType(String str) {
        this.f3401d = str;
    }

    public InputtipsQuery(String str, String str2) {
        this.f3398a = str;
        this.f3399b = str2;
    }
}
