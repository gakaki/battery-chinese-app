package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: AmapLocation.java */
/* JADX INFO: loaded from: classes.dex */
public class kq {
    public String a;
    public long b = 0;
    public long c = 0;
    public double d = 0.0d;
    public double e = 0.0d;
    public double f = 0.0d;
    public float g = 0.0f;
    public float h = 0.0f;
    public float i = 0.0f;
    public boolean j = false;

    public kq(String str) {
        this.a = str;
    }

    public final double a(kq kqVar) {
        if (kqVar != null) {
            return lb.a(this.e, this.d, kqVar.e, kqVar.d);
        }
        return 0.0d;
    }
}
