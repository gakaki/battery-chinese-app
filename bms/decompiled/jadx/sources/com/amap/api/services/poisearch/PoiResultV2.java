package com.amap.api.services.poisearch;

import com.amap.api.services.core.PoiItemV2;
import com.amap.api.services.poisearch.PoiSearchV2;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class PoiResultV2 {

    /* JADX INFO: renamed from: a */
    private int f3462a;

    /* JADX INFO: renamed from: b */
    private ArrayList<PoiItemV2> f3463b;

    /* JADX INFO: renamed from: c */
    private PoiSearchV2.Query f3464c;

    /* JADX INFO: renamed from: d */
    private PoiSearchV2.SearchBound f3465d;

    public PoiSearchV2.SearchBound getBound() {
        return this.f3465d;
    }

    public int getCount() {
        return this.f3462a;
    }

    public ArrayList<PoiItemV2> getPois() {
        return this.f3463b;
    }

    public PoiSearchV2.Query getQuery() {
        return this.f3464c;
    }

    public static PoiResultV2 createPagedResult(PoiSearchV2.Query query, PoiSearchV2.SearchBound searchBound, int i, ArrayList<PoiItemV2> arrayList) {
        return new PoiResultV2(query, searchBound, i, arrayList);
    }

    private PoiResultV2(PoiSearchV2.Query query, PoiSearchV2.SearchBound searchBound, int i, ArrayList<PoiItemV2> arrayList) {
        new ArrayList();
        this.f3464c = query;
        this.f3465d = searchBound;
        this.f3462a = i;
        this.f3463b = arrayList;
    }
}
