package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.BusRouteResultV2;
import com.amap.api.services.route.RouteSearchV2;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fk */
/* JADX INFO: compiled from: BusRouteSearchHandlerV2.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0638fk extends AbstractC0636fi<RouteSearchV2.BusRouteQuery, BusRouteResultV2> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m1878c(str);
    }

    public C0638fk(Context context, RouteSearchV2.BusRouteQuery busRouteQuery) {
        super(context, busRouteQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1030e));
        stringBuffer.append("&origin=").append(C0644fq.m1906a(((RouteSearchV2.BusRouteQuery) this.f1027b).getFromAndTo().getFrom()));
        stringBuffer.append("&destination=").append(C0644fq.m1906a(((RouteSearchV2.BusRouteQuery) this.f1027b).getFromAndTo().getTo()));
        String city = ((RouteSearchV2.BusRouteQuery) this.f1027b).getCity();
        if (!C0652fy.m1995i(city)) {
            city = m1874b(city);
            stringBuffer.append("&city1=").append(city);
        }
        if (!C0652fy.m1995i(((RouteSearchV2.BusRouteQuery) this.f1027b).getCity())) {
            stringBuffer.append("&city2=").append(m1874b(city));
        }
        StringBuffer stringBufferAppend = stringBuffer.append("&strategy=");
        StringBuilder sb = new StringBuilder();
        sb.append(((RouteSearchV2.BusRouteQuery) this.f1027b).getMode());
        stringBufferAppend.append(sb.toString());
        stringBuffer.append("&nightflag=").append(((RouteSearchV2.BusRouteQuery) this.f1027b).getNightFlag());
        stringBuffer.append("&show_fields=").append(C0644fq.m1905a(((RouteSearchV2.BusRouteQuery) this.f1027b).getShowFields()));
        String originPoiId = ((RouteSearchV2.BusRouteQuery) this.f1027b).getOriginPoiId();
        if (!TextUtils.isEmpty(originPoiId)) {
            stringBuffer.append("&originpoi=").append(originPoiId);
        }
        String destinationPoiId = ((RouteSearchV2.BusRouteQuery) this.f1027b).getDestinationPoiId();
        if (!TextUtils.isEmpty(destinationPoiId)) {
            stringBuffer.append("&destinationpoi=").append(destinationPoiId);
        }
        String ad1 = ((RouteSearchV2.BusRouteQuery) this.f1027b).getAd1();
        if (!TextUtils.isEmpty(ad1)) {
            stringBuffer.append("&ad1=").append(ad1);
        }
        String ad2 = ((RouteSearchV2.BusRouteQuery) this.f1027b).getAd2();
        if (!TextUtils.isEmpty(ad2)) {
            stringBuffer.append("&ad2=").append(ad2);
        }
        String date = ((RouteSearchV2.BusRouteQuery) this.f1027b).getDate();
        if (!TextUtils.isEmpty(date)) {
            stringBuffer.append("&date=").append(date);
        }
        String time = ((RouteSearchV2.BusRouteQuery) this.f1027b).getTime();
        if (!TextUtils.isEmpty(time)) {
            stringBuffer.append("&time=").append(time);
        }
        stringBuffer.append("&AlternativeRoute=").append(((RouteSearchV2.BusRouteQuery) this.f1027b).getAlternativeRoute());
        stringBuffer.append("&multiexport=").append(((RouteSearchV2.BusRouteQuery) this.f1027b).getMultiExport());
        stringBuffer.append("&max_trans=").append(((RouteSearchV2.BusRouteQuery) this.f1027b).getMaxTrans());
        stringBuffer.append("&output=json");
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    private static BusRouteResultV2 m1878c(String str) throws AMapException {
        return C0652fy.m1962b(str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1898c() + "/direction/transit/integrated?";
    }
}
