package com.amap.api.services.routepoisearch;

import com.amap.api.col.p1093sl.C0644fq;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.routepoisearch.RoutePOISearch;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class RoutePOISearchQuery implements Cloneable {

    /* JADX INFO: renamed from: a */
    private LatLonPoint f3902a;

    /* JADX INFO: renamed from: b */
    private LatLonPoint f3903b;

    /* JADX INFO: renamed from: c */
    private int f3904c;

    /* JADX INFO: renamed from: d */
    private RoutePOISearch.RoutePOISearchType f3905d;

    /* JADX INFO: renamed from: e */
    private int f3906e;

    /* JADX INFO: renamed from: f */
    private List<LatLonPoint> f3907f;

    /* JADX INFO: renamed from: g */
    private String f3908g;

    public String getChannel() {
        return this.f3908g;
    }

    public LatLonPoint getFrom() {
        return this.f3902a;
    }

    public int getMode() {
        return this.f3904c;
    }

    public List<LatLonPoint> getPolylines() {
        return this.f3907f;
    }

    public int getRange() {
        return this.f3906e;
    }

    public RoutePOISearch.RoutePOISearchType getSearchType() {
        return this.f3905d;
    }

    public LatLonPoint getTo() {
        return this.f3903b;
    }

    public void setChannel(String str) {
        this.f3908g = str;
    }

    public RoutePOISearchQuery(LatLonPoint latLonPoint, LatLonPoint latLonPoint2, int i, RoutePOISearch.RoutePOISearchType routePOISearchType, int i2) {
        this.f3902a = latLonPoint;
        this.f3903b = latLonPoint2;
        this.f3904c = i;
        this.f3905d = routePOISearchType;
        this.f3906e = i2;
    }

    public RoutePOISearchQuery(List<LatLonPoint> list, RoutePOISearch.RoutePOISearchType routePOISearchType, int i) {
        this.f3907f = list;
        this.f3905d = routePOISearchType;
        this.f3906e = i;
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public RoutePOISearchQuery m7814clone() {
        try {
            super.clone();
        } catch (CloneNotSupportedException e) {
            C0644fq.m1911a(e, "RoutePOISearchQuery", "RoutePOISearchQueryclone");
        }
        List<LatLonPoint> list = this.f3907f;
        if (list != null && list.size() > 0) {
            RoutePOISearchQuery routePOISearchQuery = new RoutePOISearchQuery(this.f3907f, this.f3905d, this.f3906e);
            routePOISearchQuery.setChannel(this.f3908g);
            return routePOISearchQuery;
        }
        RoutePOISearchQuery routePOISearchQuery2 = new RoutePOISearchQuery(this.f3902a, this.f3903b, this.f3904c, this.f3905d, this.f3906e);
        routePOISearchQuery2.setChannel(this.f3908g);
        return routePOISearchQuery2;
    }
}
