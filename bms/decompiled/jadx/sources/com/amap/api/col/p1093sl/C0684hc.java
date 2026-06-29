package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.RouteSearch;
import com.amap.api.services.route.WalkRouteResult;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hc */
/* JADX INFO: compiled from: WalkRouteSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0684hc extends AbstractC0636fi<RouteSearch.WalkRouteQuery, WalkRouteResult> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m2236c(str);
    }

    public C0684hc(Context context, RouteSearch.WalkRouteQuery walkRouteQuery) {
        super(context, walkRouteQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1030e));
        stringBuffer.append("&origin=").append(C0644fq.m1906a(((RouteSearch.WalkRouteQuery) this.f1027b).getFromAndTo().getFrom()));
        stringBuffer.append("&destination=").append(C0644fq.m1906a(((RouteSearch.WalkRouteQuery) this.f1027b).getFromAndTo().getTo()));
        stringBuffer.append("&multipath=0&output=json&geometry=false");
        if (!TextUtils.isEmpty(((RouteSearch.WalkRouteQuery) this.f1027b).getExtensions())) {
            stringBuffer.append("&extensions=").append(((RouteSearch.WalkRouteQuery) this.f1027b).getExtensions());
        } else {
            stringBuffer.append("&extensions=base");
        }
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    private static WalkRouteResult m2236c(String str) throws AMapException {
        return C0652fy.m1982e(str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1896a() + "/direction/walking?";
    }
}
