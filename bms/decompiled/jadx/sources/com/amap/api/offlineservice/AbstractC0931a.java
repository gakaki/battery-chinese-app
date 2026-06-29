package com.amap.api.offlineservice;

import android.view.View;
import android.widget.RelativeLayout;
import com.amap.api.maps.offlinemap.OfflineMapActivity;

/* JADX INFO: renamed from: com.amap.api.offlineservice.a */
/* JADX INFO: compiled from: ServiceModule.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0931a {

    /* JADX INFO: renamed from: a */
    protected OfflineMapActivity f3151a = null;

    /* JADX INFO: renamed from: a */
    public abstract void mo1797a(View view);

    /* JADX INFO: renamed from: a */
    public final void m3957a(OfflineMapActivity offlineMapActivity) {
        this.f3151a = offlineMapActivity;
    }

    /* JADX INFO: renamed from: b */
    public abstract void mo1800b();

    /* JADX INFO: renamed from: c */
    public boolean mo1801c() {
        return true;
    }

    /* JADX INFO: renamed from: d */
    public abstract RelativeLayout mo1802d();

    /* JADX INFO: renamed from: e */
    public abstract void mo1803e();

    /* JADX INFO: renamed from: a */
    public final void m3956a() {
        this.f3151a.showScr();
    }

    /* JADX INFO: renamed from: a */
    public final int m3955a(float f) {
        return this.f3151a != null ? (int) ((f * (r0.getResources().getDisplayMetrics().densityDpi / 160.0f)) + 0.5f) : (int) f;
    }
}
