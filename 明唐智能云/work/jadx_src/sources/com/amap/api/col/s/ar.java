package com.amap.api.col.s;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.route.RideRouteResult;
import com.amap.api.services.route.RouteSearch;

/* JADX INFO: compiled from: RideRouteSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class ar extends f<RouteSearch.RideRouteQuery, RideRouteResult> {
    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    protected final /* synthetic */ Object a(String str) throws AMapException {
        return c(str);
    }

    public ar(Context context, RouteSearch.RideRouteQuery rideRouteQuery) {
        super(context, rideRouteQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    protected final String a_() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("key=");
        stringBuffer.append(bw.f(this.e));
        stringBuffer.append("&origin=");
        stringBuffer.append(n.a(((RouteSearch.RideRouteQuery) this.b).getFromAndTo().getFrom()));
        stringBuffer.append("&destination=");
        stringBuffer.append(n.a(((RouteSearch.RideRouteQuery) this.b).getFromAndTo().getTo()));
        stringBuffer.append("&output=json");
        stringBuffer.append("&geometry=false");
        if (!TextUtils.isEmpty(((RouteSearch.RideRouteQuery) this.b).getExtensions())) {
            stringBuffer.append("&extensions=");
            stringBuffer.append(((RouteSearch.RideRouteQuery) this.b).getExtensions());
        } else {
            stringBuffer.append("&extensions=base");
        }
        return stringBuffer.toString();
    }

    private static RideRouteResult c(String str) throws AMapException {
        return v.j(str);
    }

    @Override // com.amap.api.col.s.dz
    public final String b() {
        return m.b() + "/direction/bicycling?";
    }
}
