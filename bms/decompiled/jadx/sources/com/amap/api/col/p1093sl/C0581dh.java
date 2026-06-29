package com.amap.api.col.p1093sl;

import com.autonavi.amap.mapcore.DPoint;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dh */
/* JADX INFO: compiled from: Bounds.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0581dh {

    /* JADX INFO: renamed from: a */
    public final double f658a;

    /* JADX INFO: renamed from: b */
    public final double f659b;

    /* JADX INFO: renamed from: c */
    public final double f660c;

    /* JADX INFO: renamed from: d */
    public final double f661d;

    /* JADX INFO: renamed from: e */
    public final double f662e;

    /* JADX INFO: renamed from: f */
    public final double f663f;

    /* JADX INFO: renamed from: a */
    private boolean m1423a(double d, double d2, double d3, double d4) {
        return d < this.f660c && this.f658a < d2 && d3 < this.f661d && this.f659b < d4;
    }

    /* JADX INFO: renamed from: a */
    public final boolean m1424a(double d, double d2) {
        return this.f658a <= d && d <= this.f660c && this.f659b <= d2 && d2 <= this.f661d;
    }

    public C0581dh(double d, double d2, double d3, double d4) {
        this.f658a = d;
        this.f659b = d3;
        this.f660c = d2;
        this.f661d = d4;
        this.f662e = (d + d2) / 2.0d;
        this.f663f = (d3 + d4) / 2.0d;
    }

    /* JADX INFO: renamed from: a */
    public final boolean m1426a(DPoint dPoint) {
        return m1424a(dPoint.f3974x, dPoint.f3975y);
    }

    /* JADX INFO: renamed from: a */
    public final boolean m1425a(C0581dh c0581dh) {
        return m1423a(c0581dh.f658a, c0581dh.f660c, c0581dh.f659b, c0581dh.f661d);
    }

    /* JADX INFO: renamed from: b */
    public final boolean m1427b(C0581dh c0581dh) {
        return c0581dh.f658a >= this.f658a && c0581dh.f660c <= this.f660c && c0581dh.f659b >= this.f659b && c0581dh.f661d <= this.f661d;
    }
}
