package com.amap.api.services.busline;

import com.amap.api.services.core.SuggestionCity;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class BusLineResult {

    /* JADX INFO: renamed from: a */
    private int f3198a;

    /* JADX INFO: renamed from: b */
    private ArrayList<BusLineItem> f3199b;

    /* JADX INFO: renamed from: c */
    private BusLineQuery f3200c;

    /* JADX INFO: renamed from: d */
    private List<String> f3201d;

    /* JADX INFO: renamed from: e */
    private List<SuggestionCity> f3202e;

    public final List<BusLineItem> getBusLines() {
        return this.f3199b;
    }

    public final int getPageCount() {
        return this.f3198a;
    }

    public final BusLineQuery getQuery() {
        return this.f3200c;
    }

    public final List<SuggestionCity> getSearchSuggestionCities() {
        return this.f3202e;
    }

    public final List<String> getSearchSuggestionKeywords() {
        return this.f3201d;
    }

    public static BusLineResult createPagedResult(BusLineQuery busLineQuery, int i, List<SuggestionCity> list, List<String> list2, ArrayList<BusLineItem> arrayList) {
        return new BusLineResult(busLineQuery, i, list, list2, arrayList);
    }

    private BusLineResult(BusLineQuery busLineQuery, int i, List<SuggestionCity> list, List<String> list2, ArrayList<BusLineItem> arrayList) {
        this.f3199b = new ArrayList<>();
        this.f3201d = new ArrayList();
        this.f3202e = new ArrayList();
        this.f3200c = busLineQuery;
        this.f3198a = m4007a(i);
        this.f3202e = list;
        this.f3201d = list2;
        this.f3199b = arrayList;
    }

    /* JADX INFO: renamed from: a */
    private int m4007a(int i) {
        int pageSize = ((i + r0) - 1) / this.f3200c.getPageSize();
        if (pageSize > 30) {
            return 30;
        }
        return pageSize;
    }
}
