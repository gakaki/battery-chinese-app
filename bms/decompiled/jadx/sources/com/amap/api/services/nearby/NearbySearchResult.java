package com.amap.api.services.nearby;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class NearbySearchResult {

    /* JADX INFO: renamed from: a */
    private List<NearbyInfo> f3425a = new ArrayList();

    /* JADX INFO: renamed from: b */
    private int f3426b = 0;

    public List<NearbyInfo> getNearbyInfoList() {
        return this.f3425a;
    }

    public int getTotalNum() {
        return this.f3426b;
    }

    public void setNearbyInfoList(List<NearbyInfo> list) {
        this.f3425a = list;
        this.f3426b = list.size();
    }
}
