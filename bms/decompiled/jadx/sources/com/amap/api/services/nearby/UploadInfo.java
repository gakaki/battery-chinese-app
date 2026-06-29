package com.amap.api.services.nearby;

import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class UploadInfo {

    /* JADX INFO: renamed from: a */
    private int f3427a = 1;

    /* JADX INFO: renamed from: b */
    private String f3428b;

    /* JADX INFO: renamed from: c */
    private LatLonPoint f3429c;

    public int getCoordType() {
        return this.f3427a;
    }

    public LatLonPoint getPoint() {
        return this.f3429c;
    }

    public String getUserID() {
        return this.f3428b;
    }

    public void setCoordType(int i) {
        if (i == 0 || i == 1) {
            this.f3427a = i;
        } else {
            this.f3427a = 1;
        }
    }

    public void setPoint(LatLonPoint latLonPoint) {
        this.f3429c = latLonPoint;
    }

    public void setUserID(String str) {
        this.f3428b = str;
    }
}
