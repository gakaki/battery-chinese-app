package com.amap.api.services.geocoder;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class GeocodeResult {

    /* JADX INFO: renamed from: a */
    private GeocodeQuery f3358a;

    /* JADX INFO: renamed from: b */
    private List<GeocodeAddress> f3359b;

    public List<GeocodeAddress> getGeocodeAddressList() {
        return this.f3359b;
    }

    public GeocodeQuery getGeocodeQuery() {
        return this.f3358a;
    }

    public void setGeocodeAddressList(List<GeocodeAddress> list) {
        this.f3359b = list;
    }

    public void setGeocodeQuery(GeocodeQuery geocodeQuery) {
        this.f3358a = geocodeQuery;
    }

    public GeocodeResult(GeocodeQuery geocodeQuery, List<GeocodeAddress> list) {
        new ArrayList();
        this.f3358a = geocodeQuery;
        this.f3359b = list;
    }
}
