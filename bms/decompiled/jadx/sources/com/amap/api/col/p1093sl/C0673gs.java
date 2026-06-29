package com.amap.api.col.p1093sl;

import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.route.RouteSearch;
import com.amap.api.services.route.RouteSearchV2;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gs */
/* JADX INFO: compiled from: RequestConfig.java */
/* JADX INFO: loaded from: classes.dex */
public class C0673gs {

    /* JADX INFO: renamed from: r */
    private static volatile C0673gs f1155r;

    /* JADX INFO: renamed from: a */
    boolean f1156a = true;

    /* JADX INFO: renamed from: b */
    boolean f1157b = true;

    /* JADX INFO: renamed from: c */
    boolean f1158c = true;

    /* JADX INFO: renamed from: d */
    boolean f1159d = true;

    /* JADX INFO: renamed from: e */
    boolean f1160e = true;

    /* JADX INFO: renamed from: f */
    boolean f1161f = true;

    /* JADX INFO: renamed from: g */
    boolean f1162g = true;

    /* JADX INFO: renamed from: h */
    int f1163h = 25;

    /* JADX INFO: renamed from: i */
    int f1164i = 100;

    /* JADX INFO: renamed from: j */
    int f1165j = 100;

    /* JADX INFO: renamed from: k */
    int f1166k = 100;

    /* JADX INFO: renamed from: l */
    int f1167l = 6;

    /* JADX INFO: renamed from: m */
    int f1168m = 100;

    /* JADX INFO: renamed from: n */
    int f1169n = 5000;

    /* JADX INFO: renamed from: o */
    int f1170o = 1200;

    /* JADX INFO: renamed from: p */
    int f1171p = 100000000;

    /* JADX INFO: renamed from: q */
    int f1172q = 16;

    /* JADX INFO: renamed from: a */
    public final void m2145a(int i) {
        this.f1163h = i;
    }

    /* JADX INFO: renamed from: a */
    public final void m2151a(boolean z) {
        this.f1156a = z;
    }

    /* JADX INFO: renamed from: b */
    public final void m2152b(int i) {
        this.f1164i = i;
    }

    /* JADX INFO: renamed from: b */
    public final void m2155b(boolean z) {
        this.f1158c = z;
    }

    /* JADX INFO: renamed from: c */
    public final void m2156c(int i) {
        this.f1165j = i;
    }

    /* JADX INFO: renamed from: c */
    public final void m2158c(boolean z) {
        this.f1159d = z;
    }

    /* JADX INFO: renamed from: d */
    public final void m2159d(int i) {
        this.f1166k = i;
    }

    /* JADX INFO: renamed from: d */
    public final void m2160d(boolean z) {
        this.f1160e = z;
    }

    /* JADX INFO: renamed from: e */
    public final void m2161e(int i) {
        this.f1167l = i;
    }

    /* JADX INFO: renamed from: e */
    public final void m2162e(boolean z) {
        this.f1161f = z;
    }

    /* JADX INFO: renamed from: f */
    public final void m2163f(int i) {
        this.f1168m = i;
    }

    /* JADX INFO: renamed from: f */
    public final void m2164f(boolean z) {
        this.f1162g = z;
    }

    /* JADX INFO: renamed from: g */
    public final void m2165g(int i) {
        this.f1169n = i;
    }

    /* JADX INFO: renamed from: g */
    public final void m2166g(boolean z) {
        this.f1157b = z;
    }

    /* JADX INFO: renamed from: h */
    public final void m2167h(int i) {
        this.f1170o = i;
    }

    /* JADX INFO: renamed from: i */
    public final void m2168i(int i) {
        this.f1171p = i;
    }

    /* JADX INFO: renamed from: j */
    public final void m2169j(int i) {
        this.f1172q = i;
    }

    /* JADX INFO: renamed from: k */
    public final int m2170k(int i) {
        int i2;
        return (this.f1159d && (i2 = this.f1168m) < i) ? i2 : i;
    }

    /* JADX INFO: renamed from: l */
    public final int m2171l(int i) {
        int i2;
        return (this.f1159d && (i2 = this.f1163h) < i) ? i2 : i;
    }

    /* JADX INFO: renamed from: a */
    public static C0673gs m2143a() {
        if (f1155r == null) {
            synchronized (C0673gs.class) {
                if (f1155r == null) {
                    f1155r = new C0673gs();
                }
            }
        }
        return f1155r;
    }

    /* JADX INFO: renamed from: a */
    public final void m2147a(RouteSearch.FromAndTo fromAndTo, List<LatLonPoint> list) throws AMapException {
        double dM1904a;
        if (!this.f1158c || fromAndTo == null || fromAndTo.getFrom() == null || fromAndTo.getTo() == null) {
            return;
        }
        if (list != null && list.size() != 0) {
            LatLonPoint from = fromAndTo.getFrom();
            LatLonPoint to = fromAndTo.getTo();
            double d = 0.0d;
            for (LatLonPoint latLonPoint : list) {
                double dM1904a2 = C0644fq.m1904a(from, latLonPoint);
                Double.isNaN(dM1904a2);
                d += dM1904a2;
                from = latLonPoint;
            }
            double dM1904a3 = C0644fq.m1904a(from, to);
            Double.isNaN(dM1904a3);
            dM1904a = d + dM1904a3;
        } else {
            dM1904a = C0644fq.m1904a(fromAndTo.getFrom(), fromAndTo.getTo());
        }
        if (this.f1169n < dM1904a / 1000.0d) {
            throw new AMapException(AMapException.AMAP_OVER_DIRECTION_RANGE);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m2146a(RouteSearch.FromAndTo fromAndTo) throws AMapException {
        if (!this.f1160e || fromAndTo == null || fromAndTo.getFrom() == null || fromAndTo.getTo() == null) {
            return;
        }
        double dM1904a = C0644fq.m1904a(fromAndTo.getFrom(), fromAndTo.getTo());
        Double.isNaN(dM1904a);
        if (this.f1170o < dM1904a / 1000.0d) {
            throw new AMapException(AMapException.AMAP_OVER_DIRECTION_RANGE);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m2148a(RouteSearchV2.FromAndTo fromAndTo) throws AMapException {
        if (!this.f1160e || fromAndTo == null || fromAndTo.getFrom() == null || fromAndTo.getTo() == null) {
            return;
        }
        double dM1904a = C0644fq.m1904a(fromAndTo.getFrom(), fromAndTo.getTo());
        Double.isNaN(dM1904a);
        if (this.f1170o < dM1904a / 1000.0d) {
            throw new AMapException(AMapException.AMAP_OVER_DIRECTION_RANGE);
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m2153b(RouteSearch.FromAndTo fromAndTo) throws AMapException {
        if (!this.f1161f || fromAndTo == null || fromAndTo.getFrom() == null || fromAndTo.getTo() == null) {
            return;
        }
        double dM1904a = C0644fq.m1904a(fromAndTo.getFrom(), fromAndTo.getTo());
        Double.isNaN(dM1904a);
        if (this.f1166k < dM1904a / 1000.0d) {
            throw new AMapException(AMapException.AMAP_OVER_DIRECTION_RANGE);
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m2154b(RouteSearchV2.FromAndTo fromAndTo) throws AMapException {
        if (!this.f1161f || fromAndTo == null || fromAndTo.getFrom() == null || fromAndTo.getTo() == null) {
            return;
        }
        double dM1904a = C0644fq.m1904a(fromAndTo.getFrom(), fromAndTo.getTo());
        Double.isNaN(dM1904a);
        if (this.f1166k < dM1904a / 1000.0d) {
            throw new AMapException(AMapException.AMAP_OVER_DIRECTION_RANGE);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m2150a(List<LatLonPoint> list) throws AMapException {
        if (this.f1162g && list != null) {
            if (this.f1167l < list.size()) {
                throw new AMapException(AMapException.AMAP_CLIENT_OVER_PASSBY_MAX_COUNT_EXCEPTION);
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public static void m2144b(List<LatLonPoint> list) throws AMapException {
        if (list != null && 16 < list.size()) {
            throw new AMapException(AMapException.AMAP_CLIENT_OVER_PASSBY_MAX_COUNT_EXCEPTION);
        }
    }

    /* JADX INFO: renamed from: c */
    public final void m2157c(List<List<LatLonPoint>> list) throws AMapException {
        if (this.f1156a && list != null) {
            if (this.f1165j < list.size()) {
                throw new AMapException(AMapException.AMAP_CLIENT_OVER_PASSAREA_MAX_COUNT_EXCEPTION);
            }
            for (List<LatLonPoint> list2 : list) {
                double dM1913b = C0644fq.m1913b(list2);
                if (this.f1172q < list2.size()) {
                    throw new AMapException(AMapException.AMAP_CLIENT_OVER_PASSAREA_ITEM_POINT_COUNT_EXCEPTION);
                }
                if (this.f1171p < dM1913b) {
                    throw new AMapException(AMapException.AMAP_CLIENT_OVER_PASSAREA_MAX_AREA_EXCEPTION);
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m2149a(String str) throws AMapException {
        if (str != null && this.f1157b && str.length() > this.f1164i) {
            throw new AMapException(AMapException.AMAP_CLIENT_OVER_KEYWORD_LEN_MAX_COUNT_EXCEPTION);
        }
    }
}
