package com.amap.api.col.p1093sl;

import com.amap.api.col.p1093sl.C0670gp;
import com.amap.api.services.core.LatLonPoint;
import java.util.Iterator;
import java.util.LinkedHashMap;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gr */
/* JADX INFO: compiled from: RequestCacheWorkerCheckDistance.java */
/* JADX INFO: loaded from: classes.dex */
final class C0672gr extends C0671gq {

    /* JADX INFO: renamed from: a */
    private double f1152a;

    /* JADX INFO: renamed from: a */
    public final double m2141a() {
        return this.f1152a;
    }

    public C0672gr(String... strArr) {
        super(strArr);
        this.f1152a = 0.0d;
    }

    @Override // com.amap.api.col.p1093sl.C0671gq
    /* JADX INFO: renamed from: a */
    protected final boolean mo2137a(LinkedHashMap<C0670gp.b, Object> linkedHashMap, C0670gp.b bVar) {
        if (linkedHashMap != null && bVar != null) {
            if (bVar.f1140b == null) {
                return super.mo2137a(linkedHashMap, bVar);
            }
            for (C0670gp.b bVar2 : linkedHashMap.keySet()) {
                if (bVar2 != null && bVar2.f1139a != null && bVar2.f1139a.equals(bVar.f1139a) && (bVar2.f1140b instanceof a) && ((a) bVar2.f1140b).m2142a(bVar.f1140b)) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // com.amap.api.col.p1093sl.C0671gq
    /* JADX INFO: renamed from: b */
    protected final Object mo2138b(LinkedHashMap<C0670gp.b, Object> linkedHashMap, C0670gp.b bVar) {
        if (linkedHashMap != null && bVar != null) {
            if (bVar.f1140b == null) {
                return super.mo2138b(linkedHashMap, bVar);
            }
            for (C0670gp.b bVar2 : linkedHashMap.keySet()) {
                if (bVar2 != null && bVar2.f1139a != null && bVar2.f1139a.equals(bVar.f1139a) && (bVar2.f1140b instanceof a) && ((a) bVar2.f1140b).m2142a(bVar.f1140b)) {
                    return linkedHashMap.get(bVar2);
                }
            }
        }
        return null;
    }

    @Override // com.amap.api.col.p1093sl.C0671gq
    /* JADX INFO: renamed from: c */
    protected final Object mo2140c(LinkedHashMap<C0670gp.b, Object> linkedHashMap, C0670gp.b bVar) {
        C0670gp.b next;
        if (linkedHashMap != null && bVar != null) {
            if (bVar.f1140b == null) {
                return super.mo2140c(linkedHashMap, bVar);
            }
            Iterator<C0670gp.b> it = linkedHashMap.keySet().iterator();
            while (true) {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                if (next != null && next.f1139a != null && next.f1139a.equals(bVar.f1139a) && (next.f1140b instanceof a) && ((a) next.f1140b).m2142a(bVar.f1140b)) {
                    break;
                }
            }
            if (next != null) {
                return linkedHashMap.remove(next);
            }
        }
        return null;
    }

    @Override // com.amap.api.col.p1093sl.C0671gq
    /* JADX INFO: renamed from: a */
    public final void mo2135a(C0670gp.a aVar) {
        super.mo2135a(aVar);
        if (aVar != null) {
            this.f1152a = aVar.m2129d();
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gr$a */
    /* JADX INFO: compiled from: RequestCacheWorkerCheckDistance.java */
    static class a {

        /* JADX INFO: renamed from: a */
        LatLonPoint f1153a;

        /* JADX INFO: renamed from: b */
        double f1154b;

        public a(double d, double d2, double d3) {
            this.f1153a = null;
            this.f1154b = 0.0d;
            this.f1153a = new LatLonPoint(d, d2);
            this.f1154b = d3;
        }

        /* JADX INFO: renamed from: a */
        public final boolean m2142a(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && getClass() == obj.getClass()) {
                LatLonPoint latLonPoint = this.f1153a;
                a aVar = (a) obj;
                if (latLonPoint == aVar.f1153a) {
                    return true;
                }
                if (latLonPoint != null && C0644fq.m1904a(latLonPoint, r3) <= aVar.f1154b) {
                    return true;
                }
            }
            return false;
        }
    }
}
