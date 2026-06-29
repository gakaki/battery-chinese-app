package com.amap.api.services.geocoder;

/* JADX INFO: loaded from: classes.dex */
public class RegeocodeResult {

    /* JADX INFO: renamed from: a */
    private RegeocodeQuery f3385a;

    /* JADX INFO: renamed from: b */
    private RegeocodeAddress f3386b;

    public RegeocodeAddress getRegeocodeAddress() {
        return this.f3386b;
    }

    public RegeocodeQuery getRegeocodeQuery() {
        return this.f3385a;
    }

    public void setRegeocodeAddress(RegeocodeAddress regeocodeAddress) {
        this.f3386b = regeocodeAddress;
    }

    public void setRegeocodeQuery(RegeocodeQuery regeocodeQuery) {
        this.f3385a = regeocodeQuery;
    }

    public RegeocodeResult(RegeocodeQuery regeocodeQuery, RegeocodeAddress regeocodeAddress) {
        this.f3385a = regeocodeQuery;
        this.f3386b = regeocodeAddress;
    }
}
