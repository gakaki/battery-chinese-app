package com.amap.api.services.cloud;

import com.amap.api.services.cloud.CloudSearch;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class CloudResult {

    /* JADX INFO: renamed from: a */
    private int f3229a;

    /* JADX INFO: renamed from: b */
    private ArrayList<CloudItem> f3230b;

    /* JADX INFO: renamed from: c */
    private int f3231c;

    /* JADX INFO: renamed from: d */
    private int f3232d;

    /* JADX INFO: renamed from: e */
    private CloudSearch.Query f3233e;

    /* JADX INFO: renamed from: f */
    private CloudSearch.SearchBound f3234f;

    public final CloudSearch.SearchBound getBound() {
        return this.f3234f;
    }

    public final ArrayList<CloudItem> getClouds() {
        return this.f3230b;
    }

    public final int getPageCount() {
        return this.f3229a;
    }

    public final CloudSearch.Query getQuery() {
        return this.f3233e;
    }

    public final int getTotalCount() {
        return this.f3231c;
    }

    public static CloudResult createPagedResult(CloudSearch.Query query, int i, CloudSearch.SearchBound searchBound, int i2, ArrayList<CloudItem> arrayList) {
        return new CloudResult(query, i, searchBound, i2, arrayList);
    }

    private CloudResult(CloudSearch.Query query, int i, CloudSearch.SearchBound searchBound, int i2, ArrayList<CloudItem> arrayList) {
        this.f3233e = query;
        this.f3231c = i;
        this.f3232d = i2;
        this.f3229a = m4018a(i);
        this.f3230b = arrayList;
        this.f3234f = searchBound;
    }

    /* JADX INFO: renamed from: a */
    private int m4018a(int i) {
        return ((i + r0) - 1) / this.f3232d;
    }
}
