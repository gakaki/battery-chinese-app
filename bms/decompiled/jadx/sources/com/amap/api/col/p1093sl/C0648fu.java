package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.DriveRouteResult;
import com.amap.api.services.route.RouteSearch;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fu */
/* JADX INFO: compiled from: DriveRouteSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0648fu extends AbstractC0636fi<RouteSearch.DriveRouteQuery, DriveRouteResult> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m1921c(str);
    }

    public C0648fu(Context context, RouteSearch.DriveRouteQuery driveRouteQuery) {
        super(context, driveRouteQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1030e));
        if (((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo() != null) {
            stringBuffer.append("&origin=").append(C0644fq.m1906a(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getFrom()));
            if (!C0652fy.m1995i(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getStartPoiID())) {
                stringBuffer.append("&originid=").append(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getStartPoiID());
            }
            stringBuffer.append("&destination=").append(C0644fq.m1906a(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getTo()));
            if (!C0652fy.m1995i(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getDestinationPoiID())) {
                stringBuffer.append("&destinationid=").append(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getDestinationPoiID());
            }
            if (!C0652fy.m1995i(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getOriginType())) {
                stringBuffer.append("&origintype=").append(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getOriginType());
            }
            if (!C0652fy.m1995i(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getDestinationType())) {
                stringBuffer.append("&destinationtype=").append(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getDestinationType());
            }
            if (!C0652fy.m1995i(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getPlateProvince())) {
                stringBuffer.append("&province=").append(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getPlateProvince());
            }
            if (!C0652fy.m1995i(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getPlateNumber())) {
                stringBuffer.append("&number=").append(((RouteSearch.DriveRouteQuery) this.f1027b).getFromAndTo().getPlateNumber());
            }
        }
        StringBuffer stringBufferAppend = stringBuffer.append("&strategy=");
        StringBuilder sb = new StringBuilder();
        sb.append(((RouteSearch.DriveRouteQuery) this.f1027b).getMode());
        stringBufferAppend.append(sb.toString());
        if (!TextUtils.isEmpty(((RouteSearch.DriveRouteQuery) this.f1027b).getExtensions())) {
            stringBuffer.append("&extensions=").append(((RouteSearch.DriveRouteQuery) this.f1027b).getExtensions());
        } else {
            stringBuffer.append("&extensions=base");
        }
        stringBuffer.append("&ferry=").append(!((RouteSearch.DriveRouteQuery) this.f1027b).isUseFerry() ? 1 : 0);
        StringBuffer stringBufferAppend2 = stringBuffer.append("&cartype=");
        StringBuilder sb2 = new StringBuilder();
        sb2.append(((RouteSearch.DriveRouteQuery) this.f1027b).getCarType());
        stringBufferAppend2.append(sb2.toString());
        if (((RouteSearch.DriveRouteQuery) this.f1027b).hasPassPoint()) {
            stringBuffer.append("&waypoints=").append(((RouteSearch.DriveRouteQuery) this.f1027b).getPassedPointStr());
        }
        if (((RouteSearch.DriveRouteQuery) this.f1027b).hasAvoidpolygons()) {
            stringBuffer.append("&avoidpolygons=").append(((RouteSearch.DriveRouteQuery) this.f1027b).getAvoidpolygonsStr());
        }
        if (((RouteSearch.DriveRouteQuery) this.f1027b).hasAvoidRoad()) {
            stringBuffer.append("&avoidroad=").append(m1874b(((RouteSearch.DriveRouteQuery) this.f1027b).getAvoidRoad()));
        }
        stringBuffer.append("&output=json&geometry=false");
        if (((RouteSearch.DriveRouteQuery) this.f1027b).getExclude() != null) {
            stringBuffer.append("&exclude=").append(((RouteSearch.DriveRouteQuery) this.f1027b).getExclude());
        }
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    private static DriveRouteResult m1921c(String str) throws AMapException {
        return C0652fy.m1970c(str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1896a() + "/direction/driving?";
    }
}
