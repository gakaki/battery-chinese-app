package com.amap.api.services.routepoisearch;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class RoutePOISearchResult {

    /* JADX INFO: renamed from: a */
    private List<RoutePOIItem> f3909a;

    /* JADX INFO: renamed from: b */
    private RoutePOISearchQuery f3910b;

    public RoutePOISearchQuery getQuery() {
        return this.f3910b;
    }

    public List<RoutePOIItem> getRoutePois() {
        return this.f3909a;
    }

    public RoutePOISearchResult(ArrayList<RoutePOIItem> arrayList, RoutePOISearchQuery routePOISearchQuery) {
        new ArrayList();
        this.f3909a = arrayList;
        this.f3910b = routePOISearchQuery;
    }
}
