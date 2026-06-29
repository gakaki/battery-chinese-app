package com.amap.api.services.busline;

import com.amap.api.services.core.SuggestionCity;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class BusStationResult {

    /* JADX INFO: renamed from: a */
    private int f3214a;

    /* JADX INFO: renamed from: b */
    private ArrayList<BusStationItem> f3215b;

    /* JADX INFO: renamed from: c */
    private BusStationQuery f3216c;

    /* JADX INFO: renamed from: d */
    private List<String> f3217d;

    /* JADX INFO: renamed from: e */
    private List<SuggestionCity> f3218e;

    public final List<BusStationItem> getBusStations() {
        return this.f3215b;
    }

    public final int getPageCount() {
        return this.f3214a;
    }

    public final BusStationQuery getQuery() {
        return this.f3216c;
    }

    public final List<SuggestionCity> getSearchSuggestionCities() {
        return this.f3218e;
    }

    public final List<String> getSearchSuggestionKeywords() {
        return this.f3217d;
    }

    public static BusStationResult createPagedResult(BusStationQuery busStationQuery, int i, List<SuggestionCity> list, List<String> list2, ArrayList<BusStationItem> arrayList) {
        return new BusStationResult(busStationQuery, i, list, list2, arrayList);
    }

    private BusStationResult(BusStationQuery busStationQuery, int i, List<SuggestionCity> list, List<String> list2, ArrayList<BusStationItem> arrayList) {
        this.f3215b = new ArrayList<>();
        this.f3217d = new ArrayList();
        this.f3218e = new ArrayList();
        this.f3216c = busStationQuery;
        this.f3214a = m4011a(i);
        this.f3218e = list;
        this.f3217d = list2;
        this.f3215b = arrayList;
    }

    /* JADX INFO: renamed from: a */
    private int m4011a(int i) {
        int pageSize = ((i + r0) - 1) / this.f3216c.getPageSize();
        if (pageSize > 30) {
            return 30;
        }
        return pageSize;
    }
}
