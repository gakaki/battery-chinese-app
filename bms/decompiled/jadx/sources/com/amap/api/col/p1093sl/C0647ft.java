package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.DriveRoutePlanResult;
import com.amap.api.services.route.RouteSearch;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ft */
/* JADX INFO: compiled from: DrivePlanSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0647ft extends AbstractC0636fi<RouteSearch.DrivePlanQuery, DriveRoutePlanResult> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m1920c(str);
    }

    public C0647ft(Context context, RouteSearch.DrivePlanQuery drivePlanQuery) {
        super(context, drivePlanQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1030e));
        if (((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo() != null) {
            stringBuffer.append("&origin=").append(C0644fq.m1906a(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getFrom()));
            if (!C0652fy.m1995i(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getStartPoiID())) {
                stringBuffer.append("&originid=").append(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getStartPoiID());
            }
            stringBuffer.append("&destination=").append(C0644fq.m1906a(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getTo()));
            if (!C0652fy.m1995i(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getDestinationPoiID())) {
                stringBuffer.append("&destinationid=").append(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getDestinationPoiID());
            }
            if (!C0652fy.m1995i(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getOriginType())) {
                stringBuffer.append("&origintype=").append(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getOriginType());
            }
            if (!C0652fy.m1995i(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getDestinationType())) {
                stringBuffer.append("&destinationtype=").append(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getDestinationType());
            }
            if (!C0652fy.m1995i(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getPlateProvince())) {
                stringBuffer.append("&province=").append(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getPlateProvince());
            }
            if (!C0652fy.m1995i(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getPlateNumber())) {
                stringBuffer.append("&number=").append(((RouteSearch.DrivePlanQuery) this.f1027b).getFromAndTo().getPlateNumber());
            }
        }
        if (((RouteSearch.DrivePlanQuery) this.f1027b).getDestParentPoiID() != null) {
            stringBuffer.append("&parentid=").append(((RouteSearch.DrivePlanQuery) this.f1027b).getDestParentPoiID());
        }
        StringBuffer stringBufferAppend = stringBuffer.append("&strategy=");
        StringBuilder sb = new StringBuilder();
        sb.append(((RouteSearch.DrivePlanQuery) this.f1027b).getMode());
        stringBufferAppend.append(sb.toString());
        StringBuffer stringBufferAppend2 = stringBuffer.append("&cartype=");
        StringBuilder sb2 = new StringBuilder();
        sb2.append(((RouteSearch.DrivePlanQuery) this.f1027b).getCarType());
        stringBufferAppend2.append(sb2.toString());
        StringBuffer stringBufferAppend3 = stringBuffer.append("&firsttime=");
        StringBuilder sb3 = new StringBuilder();
        sb3.append(((RouteSearch.DrivePlanQuery) this.f1027b).getFirstTime());
        stringBufferAppend3.append(sb3.toString());
        StringBuffer stringBufferAppend4 = stringBuffer.append("&interval=");
        StringBuilder sb4 = new StringBuilder();
        sb4.append(((RouteSearch.DrivePlanQuery) this.f1027b).getInterval());
        stringBufferAppend4.append(sb4.toString());
        StringBuffer stringBufferAppend5 = stringBuffer.append("&count=");
        StringBuilder sb5 = new StringBuilder();
        sb5.append(((RouteSearch.DrivePlanQuery) this.f1027b).getCount());
        stringBufferAppend5.append(sb5.toString());
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    private static DriveRoutePlanResult m1920c(String str) throws AMapException {
        return C0652fy.m2005n(str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1897b() + "/etd/driving?";
    }
}
