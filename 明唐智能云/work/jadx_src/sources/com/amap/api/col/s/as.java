package com.amap.api.col.s;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.RideRouteResultV2;
import com.amap.api.services.route.RouteSearchV2;

/* JADX INFO: compiled from: RideRouteSearchHandlerV2.java */
/* JADX INFO: loaded from: classes.dex */
public final class as extends f<RouteSearchV2.RideRouteQuery, RideRouteResultV2> {
    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    protected final /* synthetic */ Object a(String str) throws AMapException {
        return c(str);
    }

    public as(Context context, RouteSearchV2.RideRouteQuery rideRouteQuery) {
        super(context, rideRouteQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    protected final String a_() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("key=");
        stringBuffer.append(bw.f(this.e));
        stringBuffer.append("&origin=");
        stringBuffer.append(n.a(((RouteSearchV2.RideRouteQuery) this.b).getFromAndTo().getFrom()));
        stringBuffer.append("&destination=");
        stringBuffer.append(n.a(((RouteSearchV2.RideRouteQuery) this.b).getFromAndTo().getTo()));
        stringBuffer.append("&alternative_route=");
        stringBuffer.append(((RouteSearchV2.RideRouteQuery) this.b).getAlternativeRoute());
        stringBuffer.append("&output=json");
        stringBuffer.append("&show_fields=");
        stringBuffer.append(n.a(((RouteSearchV2.RideRouteQuery) this.b).getShowFields()));
        return stringBuffer.toString();
    }

    private static RideRouteResultV2 c(String str) throws AMapException {
        return v.k(str);
    }

    @Override // com.amap.api.col.s.dz
    public final String b() {
        return m.c() + "/direction/bicycling?";
    }
}
