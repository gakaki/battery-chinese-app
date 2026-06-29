package com.amap.api.maps.model;

import com.amap.api.col.p1093sl.C0581dh;
import com.autonavi.amap.mapcore.DPoint;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.maps.model.a */
/* JADX INFO: compiled from: PointQuadTree.java */
/* JADX INFO: loaded from: classes.dex */
final class C0913a {

    /* JADX INFO: renamed from: a */
    private final C0581dh f3048a;

    /* JADX INFO: renamed from: b */
    private final int f3049b;

    /* JADX INFO: renamed from: c */
    private List<WeightedLatLng> f3050c;

    /* JADX INFO: renamed from: d */
    private List<C0913a> f3051d;

    protected C0913a(C0581dh c0581dh) {
        this(c0581dh, 0);
    }

    private C0913a(double d, double d2, double d3, double d4, int i) {
        this(new C0581dh(d, d2, d3, d4), i);
    }

    private C0913a(C0581dh c0581dh, int i) {
        this.f3051d = null;
        this.f3048a = c0581dh;
        this.f3049b = i;
    }

    /* JADX INFO: renamed from: a */
    protected final void m3908a(WeightedLatLng weightedLatLng) {
        DPoint point = weightedLatLng.getPoint();
        if (this.f3048a.m1424a(point.f3974x, point.f3975y)) {
            m3905a(point.f3974x, point.f3975y, weightedLatLng);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3905a(double d, double d2, WeightedLatLng weightedLatLng) {
        if (this.f3051d == null) {
            if (this.f3050c == null) {
                this.f3050c = new ArrayList();
            }
            this.f3050c.add(weightedLatLng);
            if (this.f3050c.size() <= 50 || this.f3049b >= 40) {
                return;
            }
            m3904a();
            return;
        }
        if (d2 < this.f3048a.f663f) {
            if (d < this.f3048a.f662e) {
                this.f3051d.get(0).m3905a(d, d2, weightedLatLng);
                return;
            } else {
                this.f3051d.get(1).m3905a(d, d2, weightedLatLng);
                return;
            }
        }
        if (d < this.f3048a.f662e) {
            this.f3051d.get(2).m3905a(d, d2, weightedLatLng);
        } else {
            this.f3051d.get(3).m3905a(d, d2, weightedLatLng);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3904a() {
        ArrayList arrayList = new ArrayList(4);
        this.f3051d = arrayList;
        arrayList.add(new C0913a(this.f3048a.f658a, this.f3048a.f662e, this.f3048a.f659b, this.f3048a.f663f, this.f3049b + 1));
        this.f3051d.add(new C0913a(this.f3048a.f662e, this.f3048a.f660c, this.f3048a.f659b, this.f3048a.f663f, this.f3049b + 1));
        this.f3051d.add(new C0913a(this.f3048a.f658a, this.f3048a.f662e, this.f3048a.f663f, this.f3048a.f661d, this.f3049b + 1));
        this.f3051d.add(new C0913a(this.f3048a.f662e, this.f3048a.f660c, this.f3048a.f663f, this.f3048a.f661d, this.f3049b + 1));
        List<WeightedLatLng> list = this.f3050c;
        this.f3050c = null;
        for (WeightedLatLng weightedLatLng : list) {
            m3905a(weightedLatLng.getPoint().f3974x, weightedLatLng.getPoint().f3975y, weightedLatLng);
        }
    }

    /* JADX INFO: renamed from: a */
    protected final Collection<WeightedLatLng> m3907a(C0581dh c0581dh) {
        ArrayList arrayList = new ArrayList();
        m3906a(c0581dh, arrayList);
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    private void m3906a(C0581dh c0581dh, Collection<WeightedLatLng> collection) {
        if (this.f3048a.m1425a(c0581dh)) {
            List<C0913a> list = this.f3051d;
            if (list != null) {
                Iterator<C0913a> it = list.iterator();
                while (it.hasNext()) {
                    it.next().m3906a(c0581dh, collection);
                }
            } else if (this.f3050c != null) {
                if (c0581dh.m1427b(this.f3048a)) {
                    collection.addAll(this.f3050c);
                    return;
                }
                for (WeightedLatLng weightedLatLng : this.f3050c) {
                    if (c0581dh.m1426a(weightedLatLng.getPoint())) {
                        collection.add(weightedLatLng);
                    }
                }
            }
        }
    }
}
