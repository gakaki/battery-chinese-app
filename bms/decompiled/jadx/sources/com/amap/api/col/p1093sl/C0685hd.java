package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.RouteSearchV2;
import com.amap.api.services.route.WalkRouteResultV2;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hd */
/* JADX INFO: compiled from: WalkRouteSearchHandlerV2.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0685hd extends AbstractC0636fi<RouteSearchV2.WalkRouteQuery, WalkRouteResultV2> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m2237c(str);
    }

    public C0685hd(Context context, RouteSearchV2.WalkRouteQuery walkRouteQuery) {
        super(context, walkRouteQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1030e));
        stringBuffer.append("&origin=").append(C0644fq.m1906a(((RouteSearchV2.WalkRouteQuery) this.f1027b).getFromAndTo().getFrom()));
        stringBuffer.append("&destination=").append(C0644fq.m1906a(((RouteSearchV2.WalkRouteQuery) this.f1027b).getFromAndTo().getTo()));
        stringBuffer.append("&output=json&isindoor=");
        stringBuffer.append(((RouteSearchV2.WalkRouteQuery) this.f1027b).isIndoor() ? 1 : 0);
        stringBuffer.append("&alternative_route=").append(((RouteSearchV2.WalkRouteQuery) this.f1027b).getAlternativeRoute());
        stringBuffer.append("&show_fields=").append(C0644fq.m1905a(((RouteSearchV2.WalkRouteQuery) this.f1027b).getShowFields()));
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    private static WalkRouteResultV2 m2237c(String str) throws AMapException {
        return C0652fy.m1986f(str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1898c() + "/direction/walking?";
    }
}
