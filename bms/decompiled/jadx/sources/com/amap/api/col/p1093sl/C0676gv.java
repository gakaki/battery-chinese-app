package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.RideRouteResultV2;
import com.amap.api.services.route.RouteSearchV2;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gv */
/* JADX INFO: compiled from: RideRouteSearchHandlerV2.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0676gv extends AbstractC0636fi<RouteSearchV2.RideRouteQuery, RideRouteResultV2> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m2176c(str);
    }

    public C0676gv(Context context, RouteSearchV2.RideRouteQuery rideRouteQuery) {
        super(context, rideRouteQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1030e));
        stringBuffer.append("&origin=").append(C0644fq.m1906a(((RouteSearchV2.RideRouteQuery) this.f1027b).getFromAndTo().getFrom()));
        stringBuffer.append("&destination=").append(C0644fq.m1906a(((RouteSearchV2.RideRouteQuery) this.f1027b).getFromAndTo().getTo()));
        stringBuffer.append("&alternative_route=").append(((RouteSearchV2.RideRouteQuery) this.f1027b).getAlternativeRoute());
        stringBuffer.append("&output=json&show_fields=");
        stringBuffer.append(C0644fq.m1905a(((RouteSearchV2.RideRouteQuery) this.f1027b).getShowFields()));
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    private static RideRouteResultV2 m2176c(String str) throws AMapException {
        return C0652fy.m1998k(str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1898c() + "/direction/bicycling?";
    }
}
