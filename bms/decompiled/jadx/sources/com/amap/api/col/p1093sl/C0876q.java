package com.amap.api.col.p1093sl;

import android.location.Location;
import com.amap.api.maps.LocationSource;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;

/* JADX INFO: renamed from: com.amap.api.col.3sl.q */
/* JADX INFO: compiled from: AMapOnLocationChangedListener.java */
/* JADX INFO: loaded from: classes.dex */
final class C0876q implements LocationSource.OnLocationChangedListener {

    /* JADX INFO: renamed from: a */
    Location f2687a;

    /* JADX INFO: renamed from: b */
    private IAMapDelegate f2688b;

    C0876q(IAMapDelegate iAMapDelegate) {
        this.f2688b = iAMapDelegate;
    }

    @Override // com.amap.api.maps.LocationSource.OnLocationChangedListener
    public final void onLocationChanged(Location location) {
        this.f2687a = location;
        try {
            if (this.f2688b.isMyLocationEnabled()) {
                this.f2688b.showMyLocationOverlay(location);
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapOnLocationChangedListener", "onLocationChanged");
            th.printStackTrace();
        }
    }
}
