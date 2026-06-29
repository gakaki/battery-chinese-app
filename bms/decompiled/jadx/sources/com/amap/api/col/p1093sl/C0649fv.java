package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.DriveRouteResultV2;
import com.amap.api.services.route.RouteSearchV2;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fv */
/* JADX INFO: compiled from: DriveRouteSearchHandlerV2.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0649fv extends AbstractC0636fi<RouteSearchV2.DriveRouteQuery, DriveRouteResultV2> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m1922c(str);
    }

    public C0649fv(Context context, RouteSearchV2.DriveRouteQuery driveRouteQuery) {
        super(context, driveRouteQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1030e));
        if (((RouteSearchV2.DriveRouteQuery) this.f1027b).getFromAndTo() != null) {
            stringBuffer.append("&origin=").append(C0644fq.m1906a(((RouteSearchV2.DriveRouteQuery) this.f1027b).getFromAndTo().getFrom()));
            if (!C0652fy.m1995i(((RouteSearchV2.DriveRouteQuery) this.f1027b).getFromAndTo().getStartPoiID())) {
                stringBuffer.append("&origin_id=").append(((RouteSearchV2.DriveRouteQuery) this.f1027b).getFromAndTo().getStartPoiID());
            }
            stringBuffer.append("&destination=").append(C0644fq.m1906a(((RouteSearchV2.DriveRouteQuery) this.f1027b).getFromAndTo().getTo()));
            if (!C0652fy.m1995i(((RouteSearchV2.DriveRouteQuery) this.f1027b).getFromAndTo().getDestinationPoiID())) {
                stringBuffer.append("&destination_id=").append(((RouteSearchV2.DriveRouteQuery) this.f1027b).getFromAndTo().getDestinationPoiID());
            }
            if (!C0652fy.m1995i(((RouteSearchV2.DriveRouteQuery) this.f1027b).getFromAndTo().getOriginType())) {
                stringBuffer.append("&origin_type=").append(((RouteSearchV2.DriveRouteQuery) this.f1027b).getFromAndTo().getOriginType());
            }
            if (!C0652fy.m1995i(((RouteSearchV2.DriveRouteQuery) this.f1027b).getFromAndTo().getPlateNumber())) {
                stringBuffer.append("&plate=").append(((RouteSearchV2.DriveRouteQuery) this.f1027b).getFromAndTo().getPlateNumber());
            }
        }
        StringBuffer stringBufferAppend = stringBuffer.append("&strategy=");
        StringBuilder sb = new StringBuilder();
        sb.append(((RouteSearchV2.DriveRouteQuery) this.f1027b).getMode().getValue());
        stringBufferAppend.append(sb.toString());
        stringBuffer.append("&show_fields=").append(C0644fq.m1905a(((RouteSearchV2.DriveRouteQuery) this.f1027b).getShowFields()));
        RouteSearchV2.NewEnergy newEnergy = ((RouteSearchV2.DriveRouteQuery) this.f1027b).getNewEnergy();
        if (newEnergy != null) {
            stringBuffer.append(newEnergy.buildParam());
            stringBuffer.append("&force_new_version=true");
        }
        stringBuffer.append("&ferry=").append(!((RouteSearchV2.DriveRouteQuery) this.f1027b).isUseFerry() ? 1 : 0);
        StringBuffer stringBufferAppend2 = stringBuffer.append("&cartype=");
        StringBuilder sb2 = new StringBuilder();
        sb2.append(((RouteSearchV2.DriveRouteQuery) this.f1027b).getCarType());
        stringBufferAppend2.append(sb2.toString());
        if (((RouteSearchV2.DriveRouteQuery) this.f1027b).hasPassPoint()) {
            stringBuffer.append("&waypoints=").append(((RouteSearchV2.DriveRouteQuery) this.f1027b).getPassedPointStr());
        }
        if (((RouteSearchV2.DriveRouteQuery) this.f1027b).hasAvoidpolygons()) {
            stringBuffer.append("&avoidpolygons=").append(((RouteSearchV2.DriveRouteQuery) this.f1027b).getAvoidpolygonsStr());
        }
        if (((RouteSearchV2.DriveRouteQuery) this.f1027b).hasAvoidRoad()) {
            stringBuffer.append("&avoidroad=").append(m1874b(((RouteSearchV2.DriveRouteQuery) this.f1027b).getAvoidRoad()));
        }
        stringBuffer.append("&output=json&geometry=false");
        if (((RouteSearchV2.DriveRouteQuery) this.f1027b).getExclude() != null) {
            stringBuffer.append("&exclude=").append(((RouteSearchV2.DriveRouteQuery) this.f1027b).getExclude());
        }
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    private static DriveRouteResultV2 m1922c(String str) throws AMapException {
        return C0652fy.m1975d(str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1898c() + "/direction/driving?";
    }
}
