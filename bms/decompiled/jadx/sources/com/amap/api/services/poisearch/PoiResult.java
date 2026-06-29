package com.amap.api.services.poisearch;

import com.amap.api.services.core.PoiItem;
import com.amap.api.services.core.SuggestionCity;
import com.amap.api.services.poisearch.PoiSearch;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class PoiResult {

    /* JADX INFO: renamed from: a */
    private int f3455a;

    /* JADX INFO: renamed from: b */
    private ArrayList<PoiItem> f3456b;

    /* JADX INFO: renamed from: c */
    private PoiSearch.Query f3457c;

    /* JADX INFO: renamed from: d */
    private PoiSearch.SearchBound f3458d;

    /* JADX INFO: renamed from: e */
    private List<String> f3459e;

    /* JADX INFO: renamed from: f */
    private List<SuggestionCity> f3460f;

    /* JADX INFO: renamed from: g */
    private int f3461g;

    public final PoiSearch.SearchBound getBound() {
        return this.f3458d;
    }

    public final int getPageCount() {
        return this.f3455a;
    }

    public final ArrayList<PoiItem> getPois() {
        return this.f3456b;
    }

    public final PoiSearch.Query getQuery() {
        return this.f3457c;
    }

    public final List<SuggestionCity> getSearchSuggestionCitys() {
        return this.f3460f;
    }

    public final List<String> getSearchSuggestionKeywords() {
        return this.f3459e;
    }

    public static PoiResult createPagedResult(PoiSearch.Query query, PoiSearch.SearchBound searchBound, List<String> list, List<SuggestionCity> list2, int i, int i2, ArrayList<PoiItem> arrayList) {
        return new PoiResult(query, searchBound, list, list2, i, i2, arrayList);
    }

    private PoiResult(PoiSearch.Query query, PoiSearch.SearchBound searchBound, List<String> list, List<SuggestionCity> list2, int i, int i2, ArrayList<PoiItem> arrayList) {
        this.f3456b = new ArrayList<>();
        this.f3457c = query;
        this.f3458d = searchBound;
        this.f3459e = list;
        this.f3460f = list2;
        this.f3461g = i;
        this.f3455a = m4063a(i2);
        this.f3456b = arrayList;
    }

    /* JADX INFO: renamed from: a */
    private int m4063a(int i) {
        return ((i + r0) - 1) / this.f3461g;
    }
}
