package com.amap.api.col.p1093sl;

import com.amap.api.maps.model.LatLng;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dt */
/* JADX INFO: compiled from: SegmentsIntersect.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0593dt {
    /* JADX INFO: renamed from: a */
    private static double m1479a(LatLng latLng, LatLng latLng2, LatLng latLng3) {
        double d = latLng.latitude - latLng3.latitude;
        return ((latLng.longitude - latLng3.longitude) * (latLng.latitude - latLng2.latitude)) - ((latLng.longitude - latLng2.longitude) * d);
    }

    /* JADX INFO: renamed from: b */
    private static boolean m1481b(LatLng latLng, LatLng latLng2, LatLng latLng3) {
        double d = latLng.longitude - latLng2.longitude > 0.0d ? latLng.longitude : latLng2.longitude;
        return (((latLng.longitude - latLng2.longitude) > 0.0d ? 1 : ((latLng.longitude - latLng2.longitude) == 0.0d ? 0 : -1)) < 0 ? latLng.longitude : latLng2.longitude) <= latLng3.longitude && latLng3.longitude <= d && (((latLng.latitude - latLng2.latitude) > 0.0d ? 1 : ((latLng.latitude - latLng2.latitude) == 0.0d ? 0 : -1)) < 0 ? latLng.latitude : latLng2.latitude) <= latLng3.latitude && latLng3.latitude <= (((latLng.latitude - latLng2.latitude) > 0.0d ? 1 : ((latLng.latitude - latLng2.latitude) == 0.0d ? 0 : -1)) > 0 ? latLng.latitude : latLng2.latitude);
    }

    /* JADX INFO: renamed from: a */
    public static boolean m1480a(LatLng latLng, LatLng latLng2, LatLng latLng3, LatLng latLng4) {
        double dM1479a = m1479a(latLng3, latLng4, latLng);
        double dM1479a2 = m1479a(latLng3, latLng4, latLng2);
        double dM1479a3 = m1479a(latLng, latLng2, latLng3);
        double dM1479a4 = m1479a(latLng, latLng2, latLng4);
        if (((dM1479a > 0.0d && dM1479a2 < 0.0d) || (dM1479a < 0.0d && dM1479a2 > 0.0d)) && ((dM1479a3 > 0.0d && dM1479a4 < 0.0d) || (dM1479a3 < 0.0d && dM1479a4 > 0.0d))) {
            return true;
        }
        if (dM1479a == 0.0d && m1481b(latLng3, latLng4, latLng)) {
            return true;
        }
        if (dM1479a2 == 0.0d && m1481b(latLng3, latLng4, latLng2)) {
            return true;
        }
        if (dM1479a3 == 0.0d && m1481b(latLng, latLng2, latLng3)) {
            return true;
        }
        return dM1479a4 == 0.0d && m1481b(latLng, latLng2, latLng4);
    }
}
