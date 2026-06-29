package com.amap.api.fence;

import android.app.PendingIntent;
import android.content.Context;
import com.amap.api.col.p1093sl.C0492a;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.DPoint;
import com.autonavi.aps.amapapi.utils.C1079b;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class GeoFenceClient {
    public static final int GEOFENCE_IN = 1;
    public static final int GEOFENCE_OUT = 2;
    public static final int GEOFENCE_STAYED = 4;

    /* JADX INFO: renamed from: a */
    Context f2842a;

    /* JADX INFO: renamed from: b */
    C0492a f2843b;

    public GeoFenceClient(Context context) {
        this.f2842a = null;
        this.f2843b = null;
        try {
            if (context == null) {
                throw new IllegalArgumentException("Context参数不能为null");
            }
            Context applicationContext = context.getApplicationContext();
            this.f2842a = applicationContext;
            this.f2843b = m3763a(applicationContext);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "<init>");
        }
    }

    /* JADX INFO: renamed from: a */
    private static C0492a m3763a(Context context) {
        return new C0492a(context);
    }

    public PendingIntent createPendingIntent(String str) {
        try {
            return this.f2843b.m743a(str);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "creatPendingIntent");
            return null;
        }
    }

    public void setActivateAction(int i) {
        try {
            this.f2843b.m745a(i);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "setActivatesAction");
        }
    }

    public void setGeoFenceListener(GeoFenceListener geoFenceListener) {
        try {
            this.f2843b.m749a(geoFenceListener);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "setGeoFenceListener");
        }
    }

    public void setLocationClientOption(AMapLocationClientOption aMapLocationClientOption) {
        try {
            this.f2843b.m751a(aMapLocationClientOption);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "setGeoFenceListener");
        }
    }

    public void addGeoFence(DPoint dPoint, float f, String str) {
        try {
            this.f2843b.m752a(dPoint, f, str);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "addGeoFence round");
        }
    }

    public void addGeoFence(List<DPoint> list, String str) {
        try {
            this.f2843b.m757a(list, str);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "addGeoFence polygon");
        }
    }

    public void addGeoFence(String str, String str2, DPoint dPoint, float f, int i, String str3) {
        try {
            this.f2843b.m754a(str, str2, dPoint, f, i, str3);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "addGeoFence searche");
        }
    }

    public void addGeoFence(String str, String str2, String str3, int i, String str4) {
        try {
            this.f2843b.m755a(str, str2, str3, i, str4);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "addGeoFence searche");
        }
    }

    public void addGeoFence(String str, String str2) {
        try {
            this.f2843b.m753a(str, str2);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "addGeoFence district");
        }
    }

    public void removeGeoFence() {
        try {
            this.f2843b.m744a();
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "removeGeoFence");
        }
    }

    public boolean removeGeoFence(GeoFence geoFence) {
        try {
            return this.f2843b.m758a(geoFence);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "removeGeoFence1");
            return false;
        }
    }

    public List<GeoFence> getAllGeoFence() {
        ArrayList arrayList = new ArrayList();
        try {
            return this.f2843b.m759b();
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "getGeoFenceList");
            return arrayList;
        }
    }

    public void setGeoFenceAble(String str, boolean z) {
        try {
            this.f2843b.m756a(str, z);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "setGeoFenceAble");
        }
    }

    public void pauseGeoFence() {
        try {
            this.f2843b.m770f();
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "pauseGeoFence");
        }
    }

    public void resumeGeoFence() {
        try {
            this.f2843b.m774h();
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "resumeGeoFence");
        }
    }

    public boolean isPause() {
        try {
            return this.f2843b.m777i();
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceClient", "isPause");
            return true;
        }
    }
}
