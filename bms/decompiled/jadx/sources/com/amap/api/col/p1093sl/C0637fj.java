package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.BusRouteResult;
import com.amap.api.services.route.RouteSearch;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fj */
/* JADX INFO: compiled from: BusRouteSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0637fj extends AbstractC0636fi<RouteSearch.BusRouteQuery, BusRouteResult> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m1877c(str);
    }

    public C0637fj(Context context, RouteSearch.BusRouteQuery busRouteQuery) {
        super(context, busRouteQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1030e));
        stringBuffer.append("&origin=").append(C0644fq.m1906a(((RouteSearch.BusRouteQuery) this.f1027b).getFromAndTo().getFrom()));
        stringBuffer.append("&destination=").append(C0644fq.m1906a(((RouteSearch.BusRouteQuery) this.f1027b).getFromAndTo().getTo()));
        String city = ((RouteSearch.BusRouteQuery) this.f1027b).getCity();
        if (!C0652fy.m1995i(city)) {
            city = m1874b(city);
            stringBuffer.append("&city=").append(city);
        }
        if (!C0652fy.m1995i(((RouteSearch.BusRouteQuery) this.f1027b).getCity())) {
            stringBuffer.append("&cityd=").append(m1874b(city));
        }
        StringBuffer stringBufferAppend = stringBuffer.append("&strategy=");
        StringBuilder sb = new StringBuilder();
        sb.append(((RouteSearch.BusRouteQuery) this.f1027b).getMode());
        stringBufferAppend.append(sb.toString());
        stringBuffer.append("&nightflag=").append(((RouteSearch.BusRouteQuery) this.f1027b).getNightFlag());
        if (!TextUtils.isEmpty(((RouteSearch.BusRouteQuery) this.f1027b).getExtensions())) {
            stringBuffer.append("&extensions=").append(((RouteSearch.BusRouteQuery) this.f1027b).getExtensions());
        } else {
            stringBuffer.append("&extensions=base");
        }
        stringBuffer.append("&output=json");
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    private static BusRouteResult m1877c(String str) throws AMapException {
        return C0652fy.m1945a(str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1896a() + "/direction/transit/integrated?";
    }
}
