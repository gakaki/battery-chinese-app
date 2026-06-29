package com.autonavi.aps.amapapi.storage;

import com.amap.api.col.p1093sl.InterfaceC0770kh;
import com.amap.api.col.p1093sl.InterfaceC0771ki;
import com.amap.api.location.AMapLocation;
import io.dcloud.feature.p054ui.nativeui.C2286c;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.storage.b */
/* JADX INFO: compiled from: LastLocationInfo.java */
/* JADX INFO: loaded from: classes.dex */
@InterfaceC0770kh(m2973a = C2286c.f6186a)
public class C1070b {

    /* JADX INFO: renamed from: a */
    @InterfaceC0771ki(m2975a = "a2", m2976b = 6)
    private String f4235a;

    /* JADX INFO: renamed from: b */
    @InterfaceC0771ki(m2975a = "a3", m2976b = 5)
    private long f4236b;

    /* JADX INFO: renamed from: c */
    @InterfaceC0771ki(m2975a = "a4", m2976b = 6)
    private String f4237c;

    /* JADX INFO: renamed from: d */
    private AMapLocation f4238d;

    /* JADX INFO: renamed from: a */
    public final AMapLocation m4499a() {
        return this.f4238d;
    }

    /* JADX INFO: renamed from: a */
    public final void m4500a(long j) {
        this.f4236b = j;
    }

    /* JADX INFO: renamed from: a */
    public final void m4501a(AMapLocation aMapLocation) {
        this.f4238d = aMapLocation;
    }

    /* JADX INFO: renamed from: a */
    public final void m4502a(String str) {
        this.f4237c = str;
    }

    /* JADX INFO: renamed from: b */
    public final String m4503b() {
        return this.f4237c;
    }

    /* JADX INFO: renamed from: b */
    public final void m4504b(String str) {
        this.f4235a = str;
    }

    /* JADX INFO: renamed from: c */
    public final String m4505c() {
        return this.f4235a;
    }

    /* JADX INFO: renamed from: d */
    public final long m4506d() {
        return this.f4236b;
    }
}
