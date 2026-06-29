package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.RouteSearch;
import com.amap.api.services.route.TruckRouteRestult;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hb */
/* JADX INFO: compiled from: TruckRouteSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0683hb extends AbstractC0636fi<RouteSearch.TruckRouteQuery, TruckRouteRestult> {

    /* JADX INFO: renamed from: g */
    private final String f1218g;

    /* JADX INFO: renamed from: h */
    private final String f1219h;

    /* JADX INFO: renamed from: i */
    private final String f1220i;

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m2235c(str);
    }

    public C0683hb(Context context, RouteSearch.TruckRouteQuery truckRouteQuery) {
        super(context, truckRouteQuery);
        this.f1218g = "/direction/truck?";
        this.f1219h = "|";
        this.f1220i = ",";
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1030e));
        if (((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo() != null) {
            stringBuffer.append("&origin=").append(C0644fq.m1906a(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getFrom()));
            if (!C0652fy.m1995i(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getStartPoiID())) {
                stringBuffer.append("&originid=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getStartPoiID());
            }
            stringBuffer.append("&destination=").append(C0644fq.m1906a(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getTo()));
            if (!C0652fy.m1995i(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getDestinationPoiID())) {
                stringBuffer.append("&destinationid=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getDestinationPoiID());
            }
            if (!C0652fy.m1995i(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getOriginType())) {
                stringBuffer.append("&origintype=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getOriginType());
            }
            if (!C0652fy.m1995i(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getDestinationType())) {
                stringBuffer.append("&destinationtype=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getDestinationType());
            }
            if (!C0652fy.m1995i(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getPlateProvince())) {
                stringBuffer.append("&province=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getPlateProvince());
            }
            if (!C0652fy.m1995i(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getPlateNumber())) {
                stringBuffer.append("&number=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getFromAndTo().getPlateNumber());
            }
        }
        stringBuffer.append("&strategy=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getMode());
        if (((RouteSearch.TruckRouteQuery) this.f1027b).hasPassPoint()) {
            stringBuffer.append("&waypoints=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getPassedPointStr());
        }
        stringBuffer.append("&size=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getTruckSize());
        stringBuffer.append("&height=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getTruckHeight());
        stringBuffer.append("&width=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getTruckWidth());
        stringBuffer.append("&load=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getTruckLoad());
        stringBuffer.append("&weight=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getTruckWeight());
        stringBuffer.append("&axis=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getTruckAxis());
        if (!TextUtils.isEmpty(((RouteSearch.TruckRouteQuery) this.f1027b).getExtensions())) {
            stringBuffer.append("&extensions=").append(((RouteSearch.TruckRouteQuery) this.f1027b).getExtensions());
        } else {
            stringBuffer.append("&extensions=base");
        }
        stringBuffer.append("&output=json");
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    private static TruckRouteRestult m2235c(String str) throws AMapException {
        return C0652fy.m2003m(str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1897b() + "/direction/truck?";
    }
}
