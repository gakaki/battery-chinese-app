package com.autonavi.aps.amapapi.storage;

import com.amap.api.col.p0003l.hi;
import com.amap.api.col.p0003l.hj;
import com.amap.api.location.AMapLocation;
import com.umeng.analytics.pro.ak;

/* JADX INFO: compiled from: LastLocationInfo.java */
/* JADX INFO: loaded from: classes.dex */
@hi(a = ak.aF)
public class b {

    @hj(a = "a2", b = 6)
    private String a;

    @hj(a = "a3", b = 5)
    private long b;

    @hj(a = "a4", b = 6)
    private String c;
    private AMapLocation d;

    public final AMapLocation a() {
        return this.d;
    }

    public final void a(AMapLocation aMapLocation) {
        this.d = aMapLocation;
    }

    public final String b() {
        return this.c;
    }

    public final void a(String str) {
        this.c = str;
    }

    public final String c() {
        return this.a;
    }

    public final void b(String str) {
        this.a = str;
    }

    public final long d() {
        return this.b;
    }

    public final void a(long j) {
        this.b = j;
    }
}
