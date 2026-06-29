package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.RideRouteResult;
import com.amap.api.services.route.RouteSearch;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gu */
/* JADX INFO: compiled from: RideRouteSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0675gu extends AbstractC0636fi<RouteSearch.RideRouteQuery, RideRouteResult> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m2175c(str);
    }

    public C0675gu(Context context, RouteSearch.RideRouteQuery rideRouteQuery) {
        super(context, rideRouteQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1030e));
        stringBuffer.append("&origin=").append(C0644fq.m1906a(((RouteSearch.RideRouteQuery) this.f1027b).getFromAndTo().getFrom()));
        stringBuffer.append("&destination=").append(C0644fq.m1906a(((RouteSearch.RideRouteQuery) this.f1027b).getFromAndTo().getTo()));
        stringBuffer.append("&output=json&geometry=false");
        if (!TextUtils.isEmpty(((RouteSearch.RideRouteQuery) this.f1027b).getExtensions())) {
            stringBuffer.append("&extensions=").append(((RouteSearch.RideRouteQuery) this.f1027b).getExtensions());
        } else {
            stringBuffer.append("&extensions=base");
        }
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    private static RideRouteResult m2175c(String str) throws AMapException {
        return C0652fy.m1996j(str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1897b() + "/direction/bicycling?";
    }
}
