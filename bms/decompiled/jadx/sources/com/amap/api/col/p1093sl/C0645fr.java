package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.route.DistanceResult;
import com.amap.api.services.route.DistanceSearch;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fr */
/* JADX INFO: compiled from: DistanceSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0645fr extends AbstractC0636fi<DistanceSearch.DistanceQuery, DistanceResult> {

    /* JADX INFO: renamed from: g */
    private final String f1038g;

    /* JADX INFO: renamed from: h */
    private final String f1039h;

    /* JADX INFO: renamed from: i */
    private final String f1040i;

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m1918c(str);
    }

    public C0645fr(Context context, DistanceSearch.DistanceQuery distanceQuery) {
        super(context, distanceQuery);
        this.f1038g = "/distance?";
        this.f1039h = "|";
        this.f1040i = ",";
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1030e));
        List<LatLonPoint> origins = ((DistanceSearch.DistanceQuery) this.f1027b).getOrigins();
        if (origins != null && origins.size() > 0) {
            stringBuffer.append("&origins=");
            int size = origins.size();
            for (int i = 0; i < size; i++) {
                LatLonPoint latLonPoint = origins.get(i);
                if (latLonPoint != null) {
                    double dM1903a = C0644fq.m1903a(latLonPoint.getLatitude());
                    stringBuffer.append(C0644fq.m1903a(latLonPoint.getLongitude()));
                    stringBuffer.append(",");
                    stringBuffer.append(dM1903a);
                    if (i < size) {
                        stringBuffer.append("|");
                    }
                }
            }
        }
        LatLonPoint destination = ((DistanceSearch.DistanceQuery) this.f1027b).getDestination();
        if (destination != null) {
            double dM1903a2 = C0644fq.m1903a(destination.getLatitude());
            double dM1903a3 = C0644fq.m1903a(destination.getLongitude());
            stringBuffer.append("&destination=");
            stringBuffer.append(dM1903a3);
            stringBuffer.append(",");
            stringBuffer.append(dM1903a2);
        }
        stringBuffer.append("&type=").append(((DistanceSearch.DistanceQuery) this.f1027b).getType());
        if (!TextUtils.isEmpty(((DistanceSearch.DistanceQuery) this.f1027b).getExtensions())) {
            stringBuffer.append("&extensions=").append(((DistanceSearch.DistanceQuery) this.f1027b).getExtensions());
        } else {
            stringBuffer.append("&extensions=base");
        }
        stringBuffer.append("&output=json");
        if (((DistanceSearch.DistanceQuery) this.f1027b).getType() == 1) {
            stringBuffer.append("&strategy=").append(((DistanceSearch.DistanceQuery) this.f1027b).getMode());
        }
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    private static DistanceResult m1918c(String str) throws AMapException {
        return C0652fy.m2001l(str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1896a() + "/distance?";
    }
}
