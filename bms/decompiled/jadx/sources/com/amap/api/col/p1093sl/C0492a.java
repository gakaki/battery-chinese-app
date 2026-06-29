package com.amap.api.col.p1093sl;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Log;
import com.amap.api.fence.GeoFence;
import com.amap.api.fence.GeoFenceListener;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClient;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.AMapLocationListener;
import com.amap.api.location.DPoint;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.services.district.DistrictSearchQuery;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1085h;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;
import com.nostra13.dcloudimageloader.core.download.BaseImageDownloader;
import io.dcloud.feature.p053gg.dcloud.ADSim;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.a */
/* JADX INFO: compiled from: GeoFenceManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0492a {

    /* JADX INFO: renamed from: A */
    private static boolean f84A = false;

    /* JADX INFO: renamed from: b */
    Context f86b;

    /* JADX INFO: renamed from: a */
    C1085h f85a = null;

    /* JADX INFO: renamed from: c */
    PendingIntent f87c = null;

    /* JADX INFO: renamed from: d */
    String f88d = null;

    /* JADX INFO: renamed from: e */
    GeoFenceListener f89e = null;

    /* JADX INFO: renamed from: z */
    private Object f110z = new Object();

    /* JADX INFO: renamed from: f */
    volatile int f90f = 1;

    /* JADX INFO: renamed from: g */
    ArrayList<GeoFence> f91g = new ArrayList<>();

    /* JADX INFO: renamed from: h */
    c f92h = null;

    /* JADX INFO: renamed from: i */
    Object f93i = new Object();

    /* JADX INFO: renamed from: j */
    Object f94j = new Object();

    /* JADX INFO: renamed from: k */
    a f95k = null;

    /* JADX INFO: renamed from: l */
    b f96l = null;

    /* JADX INFO: renamed from: m */
    volatile boolean f97m = false;

    /* JADX INFO: renamed from: n */
    volatile boolean f98n = false;

    /* JADX INFO: renamed from: o */
    volatile boolean f99o = false;

    /* JADX INFO: renamed from: p */
    C0519b f100p = null;

    /* JADX INFO: renamed from: q */
    C0546c f101q = null;

    /* JADX INFO: renamed from: r */
    AMapLocationClient f102r = null;

    /* JADX INFO: renamed from: s */
    volatile AMapLocation f103s = null;

    /* JADX INFO: renamed from: t */
    long f104t = 0;

    /* JADX INFO: renamed from: u */
    AMapLocationClientOption f105u = null;

    /* JADX INFO: renamed from: v */
    int f106v = 0;

    /* JADX INFO: renamed from: w */
    AMapLocationListener f107w = new AMapLocationListener() { // from class: com.amap.api.col.3sl.a.1
        @Override // com.amap.api.location.AMapLocationListener
        public final void onLocationChanged(AMapLocation aMapLocation) {
            boolean z;
            int errorCode;
            try {
                if (!C0492a.this.f109y && C0492a.this.f99o) {
                    C0492a.this.f103s = aMapLocation;
                    if (aMapLocation != null) {
                        errorCode = aMapLocation.getErrorCode();
                        if (aMapLocation.getErrorCode() == 0) {
                            C0492a.this.f104t = C1087j.m4727b();
                            C0492a.this.m747a(5, (Bundle) null, 0L);
                            z = true;
                        } else {
                            C0492a.m723a("定位失败", aMapLocation.getErrorCode(), aMapLocation.getErrorInfo(), "locationDetail:" + aMapLocation.getLocationDetail());
                            z = false;
                        }
                    } else {
                        z = false;
                        errorCode = 8;
                    }
                    if (z) {
                        C0492a.this.f106v = 0;
                        C0492a.this.m747a(6, (Bundle) null, 0L);
                        return;
                    }
                    Bundle bundle = new Bundle();
                    if (!C0492a.this.f97m) {
                        C0492a.this.m760b(7);
                        bundle.putLong("interval", 2000L);
                        C0492a.this.m747a(8, bundle, 2000L);
                    }
                    C0492a.this.f106v++;
                    if (C0492a.this.f106v >= 3) {
                        bundle.putInt(GeoFence.BUNDLE_KEY_LOCERRORCODE, errorCode);
                        C0492a.this.m746a(1002, bundle);
                    }
                }
            } catch (Throwable unused) {
            }
        }
    };

    /* JADX INFO: renamed from: x */
    final int f108x = 3;

    /* JADX INFO: renamed from: y */
    volatile boolean f109y = false;

    /* JADX INFO: renamed from: a */
    public final void m749a(GeoFenceListener geoFenceListener) {
        try {
            this.f89e = geoFenceListener;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: i */
    public final boolean m777i() {
        return this.f109y;
    }

    public C0492a(Context context) {
        this.f86b = null;
        try {
            this.f86b = context.getApplicationContext();
            m736j();
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManger", "<init>");
        }
    }

    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:14:0x002b -> B:38:0x0030). Please report as a decompilation issue!!! */
    /* JADX INFO: renamed from: j */
    private void m736j() {
        if (!this.f99o) {
            this.f99o = true;
        }
        if (this.f98n) {
            return;
        }
        try {
            if (Looper.myLooper() == null) {
                this.f92h = new c(this.f86b.getMainLooper());
            } else {
                this.f92h = new c();
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManger", "init 1");
        }
        try {
            b bVar = new b("fenceActionThread");
            this.f96l = bVar;
            bVar.setPriority(5);
            this.f96l.start();
            this.f95k = new a(this.f96l.getLooper());
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "GeoFenceManger", "init 2");
        }
        try {
            this.f100p = new C0519b(this.f86b);
            this.f101q = new C0546c();
            this.f105u = new AMapLocationClientOption();
            AMapLocationClient aMapLocationClient = new AMapLocationClient(this.f86b);
            this.f102r = aMapLocationClient;
            aMapLocationClient.setLocationListener(this.f107w);
            if (this.f85a == null) {
                this.f85a = new C1085h();
            }
        } catch (Throwable th3) {
            C1079b.m4607a(th3, "GeoFenceManger", "initBase");
        }
        this.f98n = true;
        try {
            String str = this.f88d;
            if (str != null && this.f87c == null) {
                m743a(str);
            }
        } catch (Throwable th4) {
            C1079b.m4607a(th4, "GeoFenceManger", "init 4");
        }
        if (f84A) {
            return;
        }
        f84A = true;
        C1085h.m4673a(this.f86b, "O020", (JSONObject) null);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.a$b */
    /* JADX INFO: compiled from: GeoFenceManager.java */
    static class b extends HandlerThread {
        public b(String str) {
            super(str);
        }

        @Override // android.os.HandlerThread, java.lang.Thread, java.lang.Runnable
        public final void run() {
            try {
                super.run();
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.a$a */
    /* JADX INFO: compiled from: GeoFenceManager.java */
    class a extends Handler {
        public a(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            try {
                switch (message.what) {
                    case 0:
                        C0492a.this.m761b(message.getData());
                        break;
                    case 1:
                        C0492a.this.m765c(message.getData());
                        break;
                    case 2:
                        C0492a.this.m769e(message.getData());
                        break;
                    case 3:
                        C0492a.this.m767d(message.getData());
                        break;
                    case 4:
                        C0492a.this.m771f(message.getData());
                        break;
                    case 5:
                        C0492a.this.m768e();
                        break;
                    case 6:
                        C0492a c0492a = C0492a.this;
                        c0492a.m750a(c0492a.f103s);
                        break;
                    case 7:
                        C0492a.this.m766d();
                        break;
                    case 8:
                        C0492a.this.m778j(message.getData());
                        break;
                    case 9:
                        C0492a.this.m748a(message.getData());
                        break;
                    case 10:
                        C0492a.this.m763c();
                        break;
                    case 11:
                        C0492a.this.m775h(message.getData());
                        break;
                    case 12:
                        C0492a.this.m773g(message.getData());
                        break;
                    case 13:
                        C0492a.this.m772g();
                        break;
                }
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.a$c */
    /* JADX INFO: compiled from: GeoFenceManager.java */
    class c extends Handler {
        public c(Looper looper) {
            super(looper);
        }

        public c() {
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            try {
                Bundle data = message.getData();
                switch (message.what) {
                    case 1000:
                        C0492a.this.m776i(data);
                        return;
                    case 1001:
                        try {
                            C0492a.this.m762b((GeoFence) data.getParcelable("geoFence"));
                            return;
                        } catch (Throwable th) {
                            th.printStackTrace();
                            return;
                        }
                    case 1002:
                        try {
                            C0492a.this.m764c(data.getInt(GeoFence.BUNDLE_KEY_LOCERRORCODE));
                            return;
                        } catch (Throwable th2) {
                            th2.printStackTrace();
                            return;
                        }
                    default:
                        return;
                }
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final PendingIntent m743a(String str) {
        ArrayList<GeoFence> arrayList;
        synchronized (this.f110z) {
            try {
                Intent intent = new Intent(str);
                intent.setPackage(C0716ih.m2411c(this.f86b));
                if (Build.VERSION.SDK_INT >= 31 && this.f86b.getApplicationInfo().targetSdkVersion >= 31) {
                    this.f87c = PendingIntent.getBroadcast(this.f86b, 0, intent, 33554432);
                } else {
                    this.f87c = PendingIntent.getBroadcast(this.f86b, 0, intent, 0);
                }
                this.f88d = str;
                arrayList = this.f91g;
            } finally {
            }
            if (arrayList != null && !arrayList.isEmpty()) {
                for (GeoFence geoFence : this.f91g) {
                    geoFence.setPendingIntent(this.f87c);
                    geoFence.setPendingIntentAction(this.f88d);
                }
            }
        }
        return this.f87c;
    }

    /* JADX INFO: renamed from: a */
    public final void m745a(int i) {
        try {
            m736j();
            if (i > 7 || i <= 0) {
                i = 1;
            }
            Bundle bundle = new Bundle();
            bundle.putInt("activatesAction", i);
            m747a(9, bundle, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "setActivateAction");
        }
    }

    /* JADX INFO: renamed from: a */
    final void m748a(Bundle bundle) {
        int i = 1;
        if (bundle != null) {
            try {
                i = bundle.getInt("activatesAction", 1);
            } catch (Throwable th) {
                C1079b.m4607a(th, "GeoFenceManager", "doSetActivatesAction");
                return;
            }
        }
        if (this.f90f != i) {
            ArrayList<GeoFence> arrayList = this.f91g;
            if (arrayList != null && !arrayList.isEmpty()) {
                for (GeoFence geoFence : this.f91g) {
                    geoFence.setStatus(0);
                    geoFence.setEnterTime(-1L);
                }
            }
            m740n();
        }
        this.f90f = i;
    }

    /* JADX INFO: renamed from: a */
    public final void m751a(AMapLocationClientOption aMapLocationClientOption) {
        try {
            this.f105u = aMapLocationClientOption.m7777clone();
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m752a(DPoint dPoint, float f, String str) {
        try {
            m736j();
            Bundle bundle = new Bundle();
            bundle.putParcelable("centerPoint", dPoint);
            bundle.putFloat("fenceRadius", f);
            bundle.putString(GeoFence.BUNDLE_KEY_CUSTOMID, str);
            m747a(0, bundle, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "addRoundGeoFence");
        }
    }

    /* JADX INFO: renamed from: b */
    final void m761b(Bundle bundle) {
        String string;
        try {
            ArrayList<? extends Parcelable> arrayList = new ArrayList<>();
            String str = "";
            int iM733c = 1;
            if (bundle == null || bundle.isEmpty()) {
                string = str;
            } else {
                DPoint dPoint = (DPoint) bundle.getParcelable("centerPoint");
                string = bundle.getString(GeoFence.BUNDLE_KEY_CUSTOMID);
                if (dPoint == null) {
                    str = string;
                    string = str;
                } else if (dPoint.getLatitude() > 90.0d || dPoint.getLatitude() < -90.0d || dPoint.getLongitude() > 180.0d || dPoint.getLongitude() < -180.0d) {
                    m723a("添加围栏失败", 1, "经纬度错误，传入的纬度：" + dPoint.getLatitude() + "传入的经度:" + dPoint.getLongitude(), new String[0]);
                } else {
                    GeoFence geoFenceM722a = m722a(bundle, false);
                    iM733c = m733c(geoFenceM722a);
                    if (iM733c == 0) {
                        arrayList.add(geoFenceM722a);
                    }
                }
            }
            Bundle bundle2 = new Bundle();
            bundle2.putInt(MyLocationStyle.ERROR_CODE, iM733c);
            bundle2.putParcelableArrayList("resultList", arrayList);
            bundle2.putString(GeoFence.BUNDLE_KEY_CUSTOMID, string);
            m746a(1000, bundle2);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "doAddGeoFenceRound");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m757a(List<DPoint> list, String str) {
        try {
            m736j();
            Bundle bundle = new Bundle();
            bundle.putParcelableArrayList("pointList", new ArrayList<>(list));
            bundle.putString(GeoFence.BUNDLE_KEY_CUSTOMID, str);
            m747a(1, bundle, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "addPolygonGeoFence");
        }
    }

    /* JADX INFO: renamed from: c */
    final void m765c(Bundle bundle) {
        GeoFence geoFenceM722a;
        try {
            ArrayList<? extends Parcelable> arrayList = new ArrayList<>();
            String str = "";
            int iM733c = 1;
            if (bundle != null && !bundle.isEmpty()) {
                ArrayList parcelableArrayList = bundle.getParcelableArrayList("pointList");
                String string = bundle.getString(GeoFence.BUNDLE_KEY_CUSTOMID);
                if (parcelableArrayList != null && parcelableArrayList.size() > 2 && (iM733c = m733c((geoFenceM722a = m722a(bundle, true)))) == 0) {
                    arrayList.add(geoFenceM722a);
                }
                str = string;
            }
            Bundle bundle2 = new Bundle();
            bundle2.putString(GeoFence.BUNDLE_KEY_CUSTOMID, str);
            bundle2.putInt(MyLocationStyle.ERROR_CODE, iM733c);
            bundle2.putParcelableArrayList("resultList", arrayList);
            m746a(1000, bundle2);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "doAddGeoFencePolygon");
        }
    }

    /* JADX INFO: renamed from: a */
    private GeoFence m722a(Bundle bundle, boolean z) {
        GeoFence geoFence = new GeoFence();
        ArrayList arrayList = new ArrayList();
        DPoint dPoint = new DPoint();
        if (z) {
            geoFence.setType(1);
            arrayList = bundle.getParcelableArrayList("pointList");
            if (arrayList != null) {
                dPoint = m729b(arrayList);
            }
            geoFence.setMaxDis2Center(m728b(dPoint, arrayList));
            geoFence.setMinDis2Center(m719a(dPoint, arrayList));
        } else {
            geoFence.setType(0);
            dPoint = (DPoint) bundle.getParcelable("centerPoint");
            if (dPoint != null) {
                arrayList.add(dPoint);
            }
            float f = bundle.getFloat("fenceRadius", 1000.0f);
            float f2 = f > 0.0f ? f : 1000.0f;
            geoFence.setRadius(f2);
            geoFence.setMinDis2Center(f2);
            geoFence.setMaxDis2Center(f2);
        }
        geoFence.setActivatesAction(this.f90f);
        geoFence.setCustomId(bundle.getString(GeoFence.BUNDLE_KEY_CUSTOMID));
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(arrayList);
        geoFence.setPointList(arrayList2);
        geoFence.setCenter(dPoint);
        geoFence.setPendingIntentAction(this.f88d);
        geoFence.setExpiration(-1L);
        geoFence.setPendingIntent(this.f87c);
        StringBuilder sb = new StringBuilder();
        sb.append(C0546c.m1215a());
        geoFence.setFenceId(sb.toString());
        C1085h c1085h = this.f85a;
        if (c1085h != null) {
            c1085h.m4682a(this.f86b, 2);
        }
        return geoFence;
    }

    /* JADX INFO: renamed from: a */
    public final void m754a(String str, String str2, DPoint dPoint, float f, int i, String str3) {
        try {
            m736j();
            if (f <= 0.0f || f > 50000.0f) {
                f = 3000.0f;
            }
            if (i <= 0) {
                i = 10;
            }
            if (i > 25) {
                i = 25;
            }
            Bundle bundle = new Bundle();
            bundle.putString("keyWords", str);
            bundle.putString("poiType", str2);
            bundle.putParcelable("centerPoint", dPoint);
            bundle.putFloat("aroundRadius", f);
            bundle.putInt("searchSize", i);
            bundle.putString(GeoFence.BUNDLE_KEY_CUSTOMID, str3);
            m747a(3, bundle, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "addNearbyGeoFence");
        }
    }

    /* JADX INFO: renamed from: d */
    final void m767d(Bundle bundle) {
        m730b(2, bundle);
    }

    /* JADX INFO: renamed from: a */
    public final void m755a(String str, String str2, String str3, int i, String str4) {
        try {
            m736j();
            if (i <= 0) {
                i = 10;
            }
            if (i > 25) {
                i = 25;
            }
            Bundle bundle = new Bundle();
            bundle.putString("keyWords", str);
            bundle.putString("poiType", str2);
            bundle.putString(DistrictSearchQuery.KEYWORDS_CITY, str3);
            bundle.putInt("searchSize", i);
            bundle.putString(GeoFence.BUNDLE_KEY_CUSTOMID, str4);
            m747a(2, bundle, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "addKeywordGeoFence");
        }
    }

    /* JADX INFO: renamed from: e */
    final void m769e(Bundle bundle) {
        m730b(1, bundle);
    }

    /* JADX INFO: renamed from: a */
    public final void m753a(String str, String str2) {
        try {
            m736j();
            Bundle bundle = new Bundle();
            bundle.putString("keyWords", str);
            bundle.putString(GeoFence.BUNDLE_KEY_CUSTOMID, str2);
            m747a(4, bundle, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "addDistricetGeoFence");
        }
    }

    /* JADX INFO: renamed from: f */
    final void m771f(Bundle bundle) {
        m730b(3, bundle);
    }

    /* JADX INFO: renamed from: a */
    private static boolean m724a(int i, String str, String str2, DPoint dPoint) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        if (i != 1) {
            if (i == 2) {
                if (dPoint == null) {
                    return false;
                }
                if (dPoint.getLatitude() > 90.0d || dPoint.getLatitude() < -90.0d || dPoint.getLongitude() > 180.0d || dPoint.getLongitude() < -180.0d) {
                    m723a("添加围栏失败", 0, "经纬度错误，传入的纬度：" + dPoint.getLatitude() + "传入的经度:" + dPoint.getLongitude(), new String[0]);
                    return false;
                }
            }
        } else if (TextUtils.isEmpty(str2)) {
            return false;
        }
        return true;
    }

    /* JADX WARN: Removed duplicated region for block: B:55:0x014e  */
    /* JADX INFO: renamed from: b */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m730b(int i, Bundle bundle) {
        String str;
        int iM734d;
        String str2;
        int i2;
        int i3;
        int i4;
        String strM1059a;
        Bundle bundle2 = new Bundle();
        try {
            ArrayList<? extends Parcelable> arrayList = new ArrayList<>();
            if (bundle != null) {
                try {
                    if (bundle.isEmpty()) {
                        str2 = MyLocationStyle.ERROR_CODE;
                        i2 = 1;
                    } else {
                        List<GeoFence> arrayList2 = new ArrayList<>();
                        String string = bundle.getString(GeoFence.BUNDLE_KEY_CUSTOMID);
                        String string2 = bundle.getString("keyWords");
                        String string3 = bundle.getString(DistrictSearchQuery.KEYWORDS_CITY);
                        String string4 = bundle.getString("poiType");
                        DPoint dPoint = (DPoint) bundle.getParcelable("centerPoint");
                        int i5 = bundle.getInt("searchSize", 10);
                        float f = bundle.getFloat("aroundRadius", 3000.0f);
                        if (m724a(i, string2, string4, dPoint)) {
                            Bundle bundle3 = new Bundle();
                            bundle3.putString(GeoFence.BUNDLE_KEY_CUSTOMID, string);
                            bundle3.putString("pendingIntentAction", this.f88d);
                            bundle3.putLong("expiration", -1L);
                            bundle3.putInt("activatesAction", this.f90f);
                            try {
                                if (i == 1) {
                                    str2 = MyLocationStyle.ERROR_CODE;
                                    i3 = 3;
                                    i4 = 2;
                                    bundle3.putFloat("fenceRadius", 1000.0f);
                                    strM1059a = this.f100p.m1059a(this.f86b, "http://restsdk.amap.com/v3/place/text?", string2, string4, string3, String.valueOf(i5));
                                } else if (i == 2) {
                                    double dM4725b = C1087j.m4725b(dPoint.getLatitude());
                                    double dM4725b2 = C1087j.m4725b(dPoint.getLongitude());
                                    int iIntValue = Float.valueOf(f).intValue();
                                    bundle3.putFloat("fenceRadius", 200.0f);
                                    C0519b c0519b = this.f100p;
                                    Context context = this.f86b;
                                    String strValueOf = String.valueOf(i5);
                                    String strValueOf2 = String.valueOf(dM4725b);
                                    String strValueOf3 = String.valueOf(dM4725b2);
                                    String strValueOf4 = String.valueOf(iIntValue);
                                    str2 = MyLocationStyle.ERROR_CODE;
                                    i4 = 2;
                                    strM1059a = c0519b.m1060a(context, "http://restsdk.amap.com/v3/place/around?", string2, string4, strValueOf, strValueOf2, strValueOf3, strValueOf4);
                                    i3 = 3;
                                } else {
                                    strM1059a = i != 3 ? null : this.f100p.m1058a(this.f86b, "http://restsdk.amap.com/v3/config/district?", string2);
                                    str2 = MyLocationStyle.ERROR_CODE;
                                    i3 = 3;
                                    i4 = 2;
                                }
                                if (strM1059a != null) {
                                    int iM1214a = 1 == i ? C0546c.m1214a(strM1059a, arrayList2, bundle3) : 0;
                                    if (i4 == i) {
                                        iM1214a = C0546c.m1217b(strM1059a, arrayList2, bundle3);
                                    }
                                    if (i3 == i) {
                                        iM1214a = this.f101q.m1218c(strM1059a, arrayList2, bundle3);
                                    }
                                    if (iM1214a == 10000) {
                                        if (arrayList2.isEmpty()) {
                                            iM734d = 16;
                                        } else {
                                            iM734d = m720a(arrayList2);
                                            if (iM734d == 0) {
                                                try {
                                                    arrayList.addAll(arrayList2);
                                                } catch (Throwable th) {
                                                    th = th;
                                                    str = str2;
                                                    try {
                                                        C1079b.m4607a(th, "GeoFenceManager", "doAddGeoFenceNearby");
                                                        bundle2.putInt(str, 8);
                                                        m746a(1000, bundle2);
                                                        return;
                                                    } catch (Throwable th2) {
                                                        bundle2.putInt(str, iM734d);
                                                        m746a(1000, bundle2);
                                                        throw th2;
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        iM734d = m734d(iM1214a);
                                    }
                                } else {
                                    iM734d = 4;
                                }
                            } catch (Throwable th3) {
                                th = th3;
                                str = MyLocationStyle.ERROR_CODE;
                                iM734d = 0;
                                C1079b.m4607a(th, "GeoFenceManager", "doAddGeoFenceNearby");
                                bundle2.putInt(str, 8);
                                m746a(1000, bundle2);
                                return;
                            }
                        } else {
                            str2 = MyLocationStyle.ERROR_CODE;
                            iM734d = 1;
                        }
                        bundle2.putString(GeoFence.BUNDLE_KEY_CUSTOMID, string);
                        bundle2.putParcelableArrayList("resultList", arrayList);
                        i2 = iM734d;
                    }
                } catch (Throwable th4) {
                    th = th4;
                }
            }
            bundle2.putInt(str2, i2);
            m746a(1000, bundle2);
        } catch (Throwable th5) {
            th = th5;
            str = MyLocationStyle.ERROR_CODE;
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m744a() {
        try {
            this.f99o = false;
            m747a(10, (Bundle) null, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "removeGeoFence");
        }
    }

    /* JADX INFO: renamed from: a */
    public final boolean m758a(GeoFence geoFence) {
        try {
            ArrayList<GeoFence> arrayList = this.f91g;
            if (arrayList != null && !arrayList.isEmpty()) {
                if (!this.f91g.contains(geoFence)) {
                    return false;
                }
                if (this.f91g.size() == 1) {
                    this.f99o = false;
                }
                Bundle bundle = new Bundle();
                bundle.putParcelable("fc", geoFence);
                m747a(11, bundle, 0L);
                return true;
            }
            this.f99o = false;
            m747a(10, (Bundle) null, 0L);
            return true;
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "removeGeoFence(GeoFence)");
            return false;
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m756a(String str, boolean z) {
        try {
            m736j();
            Bundle bundle = new Bundle();
            bundle.putString("fid", str);
            bundle.putBoolean("ab", z);
            m747a(12, bundle, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "setGeoFenceAble");
        }
    }

    /* JADX INFO: renamed from: g */
    final void m773g(Bundle bundle) {
        if (bundle != null) {
            try {
                if (bundle.isEmpty()) {
                    return;
                }
                String string = bundle.getString("fid");
                if (TextUtils.isEmpty(string)) {
                    return;
                }
                boolean z = bundle.getBoolean("ab", true);
                ArrayList<GeoFence> arrayList = this.f91g;
                if (arrayList != null && !arrayList.isEmpty()) {
                    Iterator<GeoFence> it = this.f91g.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            break;
                        }
                        GeoFence next = it.next();
                        if (next.getFenceId().equals(string)) {
                            next.setAble(z);
                            break;
                        }
                    }
                }
                if (!z) {
                    if (m737k()) {
                        m772g();
                        return;
                    }
                    return;
                }
                m740n();
            } catch (Throwable th) {
                C1079b.m4607a(th, "GeoFenceManager", "doSetGeoFenceAble");
            }
        }
    }

    /* JADX INFO: renamed from: k */
    private boolean m737k() {
        ArrayList<GeoFence> arrayList = this.f91g;
        if (arrayList == null || arrayList.isEmpty()) {
            return true;
        }
        Iterator<GeoFence> it = this.f91g.iterator();
        while (it.hasNext()) {
            if (it.next().isAble()) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: b */
    public final List<GeoFence> m759b() {
        try {
            if (this.f91g == null) {
                this.f91g = new ArrayList<>();
            }
            return (ArrayList) this.f91g.clone();
        } catch (Throwable unused) {
            return new ArrayList();
        }
    }

    /* JADX INFO: renamed from: h */
    final void m775h(Bundle bundle) {
        try {
            if (this.f91g != null) {
                GeoFence geoFence = (GeoFence) bundle.getParcelable("fc");
                if (this.f91g.contains(geoFence)) {
                    this.f91g.remove(geoFence);
                }
                if (this.f91g.size() <= 0) {
                    m763c();
                } else {
                    m740n();
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: c */
    final void m763c() {
        try {
            if (!this.f98n) {
                return;
            }
            ArrayList<GeoFence> arrayList = this.f91g;
            if (arrayList != null) {
                arrayList.clear();
                this.f91g = null;
            }
            if (this.f99o) {
                return;
            }
            m739m();
            AMapLocationClient aMapLocationClient = this.f102r;
            if (aMapLocationClient != null) {
                aMapLocationClient.stopLocation();
                this.f102r.onDestroy();
            }
            this.f102r = null;
            if (this.f96l != null) {
                this.f96l.quitSafely();
            }
            this.f96l = null;
            this.f100p = null;
            synchronized (this.f110z) {
                PendingIntent pendingIntent = this.f87c;
                if (pendingIntent != null) {
                    pendingIntent.cancel();
                }
                this.f87c = null;
            }
            m738l();
            C1085h c1085h = this.f85a;
            if (c1085h != null) {
                c1085h.m4684b(this.f86b);
            }
        } catch (Throwable unused) {
        }
        this.f97m = false;
        this.f98n = false;
    }

    /* JADX INFO: renamed from: l */
    private void m738l() {
        try {
            synchronized (this.f94j) {
                c cVar = this.f92h;
                if (cVar != null) {
                    cVar.removeCallbacksAndMessages(null);
                }
                this.f92h = null;
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "destroyResultHandler");
        }
    }

    /* JADX INFO: renamed from: c */
    private int m733c(GeoFence geoFence) {
        try {
            if (this.f91g == null) {
                this.f91g = new ArrayList<>();
            }
            if (this.f91g.contains(geoFence)) {
                return 17;
            }
            this.f91g.add(geoFence);
            return 0;
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "addGeoFence2List");
            m723a("添加围栏失败", 8, th.getMessage(), new String[0]);
            return 8;
        }
    }

    /* JADX INFO: renamed from: a */
    private int m720a(List<GeoFence> list) {
        try {
            if (this.f91g == null) {
                this.f91g = new ArrayList<>();
            }
            Iterator<GeoFence> it = list.iterator();
            while (it.hasNext()) {
                m733c(it.next());
            }
            return 0;
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "addGeoFenceList");
            m723a("添加围栏失败", 8, th.getMessage(), new String[0]);
            return 8;
        }
    }

    /* JADX INFO: renamed from: a */
    final void m747a(int i, Bundle bundle, long j) {
        try {
            synchronized (this.f93i) {
                a aVar = this.f95k;
                if (aVar != null) {
                    Message messageObtainMessage = aVar.obtainMessage();
                    messageObtainMessage.what = i;
                    messageObtainMessage.setData(bundle);
                    this.f95k.sendMessageDelayed(messageObtainMessage, j);
                }
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "sendActionHandlerMessage");
        }
    }

    /* JADX INFO: renamed from: b */
    final void m760b(int i) {
        try {
            synchronized (this.f93i) {
                a aVar = this.f95k;
                if (aVar != null) {
                    aVar.removeMessages(i);
                }
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "removeActionHandlerMessage");
        }
    }

    /* JADX INFO: renamed from: m */
    private void m739m() {
        try {
            synchronized (this.f93i) {
                a aVar = this.f95k;
                if (aVar != null) {
                    aVar.removeCallbacksAndMessages(null);
                }
                this.f95k = null;
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "destroyActionHandler");
        }
    }

    /* JADX INFO: renamed from: a */
    final void m746a(int i, Bundle bundle) {
        try {
            synchronized (this.f94j) {
                c cVar = this.f92h;
                if (cVar != null) {
                    Message messageObtainMessage = cVar.obtainMessage();
                    messageObtainMessage.what = i;
                    messageObtainMessage.setData(bundle);
                    this.f92h.sendMessage(messageObtainMessage);
                }
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "sendResultHandlerMessage");
        }
    }

    /* JADX INFO: renamed from: i */
    final void m776i(Bundle bundle) {
        if (bundle != null) {
            try {
                if (bundle.isEmpty()) {
                    return;
                }
                int i = bundle.getInt(MyLocationStyle.ERROR_CODE);
                ArrayList parcelableArrayList = bundle.getParcelableArrayList("resultList");
                if (parcelableArrayList == null) {
                    parcelableArrayList = new ArrayList();
                }
                String string = bundle.getString(GeoFence.BUNDLE_KEY_CUSTOMID);
                if (string == null) {
                    string = "";
                }
                GeoFenceListener geoFenceListener = this.f89e;
                if (geoFenceListener != null) {
                    geoFenceListener.onGeoFenceCreateFinished((ArrayList) parcelableArrayList.clone(), i, string);
                }
                if (i == 0) {
                    m740n();
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "GeoFenceManager", "resultAddGeoFenceFinished");
            }
        }
    }

    /* JADX INFO: renamed from: n */
    private void m740n() {
        if (this.f109y || this.f95k == null) {
            return;
        }
        if (m742p()) {
            m747a(6, (Bundle) null, 0L);
            m747a(5, (Bundle) null, 0L);
        } else {
            m760b(7);
            m747a(7, (Bundle) null, 0L);
        }
    }

    /* JADX INFO: renamed from: a */
    private static Bundle m721a(GeoFence geoFence, String str, String str2, int i, int i2) {
        Bundle bundle = new Bundle();
        if (str == null) {
            str = "";
        }
        bundle.putString(GeoFence.BUNDLE_KEY_FENCEID, str);
        bundle.putString(GeoFence.BUNDLE_KEY_CUSTOMID, str2);
        bundle.putInt("event", i);
        bundle.putInt(GeoFence.BUNDLE_KEY_LOCERRORCODE, i2);
        bundle.putParcelable(GeoFence.BUNDLE_KEY_FENCE, geoFence);
        return bundle;
    }

    /* JADX INFO: renamed from: c */
    final void m764c(int i) {
        try {
            if (this.f86b != null) {
                synchronized (this.f110z) {
                    if (this.f87c == null) {
                        return;
                    }
                    Intent intent = new Intent();
                    intent.putExtras(m721a((GeoFence) null, (String) null, (String) null, 4, i));
                    this.f87c.send(this.f86b, 0, intent);
                }
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "resultRemindLocationError");
        }
    }

    /* JADX INFO: renamed from: b */
    final void m762b(GeoFence geoFence) {
        try {
            synchronized (this.f110z) {
                if (this.f86b != null) {
                    if (this.f87c == null && geoFence.getPendingIntent() == null) {
                        return;
                    }
                    Intent intent = new Intent();
                    intent.putExtras(m721a(geoFence, geoFence.getFenceId(), geoFence.getCustomId(), geoFence.getStatus(), 0));
                    String str = this.f88d;
                    if (str != null) {
                        intent.setAction(str);
                    }
                    intent.setPackage(C0716ih.m2411c(this.f86b));
                    if (geoFence.getPendingIntent() != null) {
                        geoFence.getPendingIntent().send(this.f86b, 0, intent);
                    } else {
                        this.f87c.send(this.f86b, 0, intent);
                    }
                }
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "resultTriggerGeoFence");
        }
    }

    /* JADX INFO: renamed from: a */
    final void m750a(AMapLocation aMapLocation) {
        ArrayList<GeoFence> arrayList;
        try {
            if (this.f109y || (arrayList = this.f91g) == null || arrayList.isEmpty() || aMapLocation == null || aMapLocation.getErrorCode() != 0) {
                return;
            }
            for (GeoFence geoFence : this.f91g) {
                if (geoFence.isAble() && m731b(aMapLocation, geoFence) && m725a(geoFence, this.f90f)) {
                    geoFence.setCurrentLocation(aMapLocation);
                    m735d(geoFence);
                }
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "doCheckFence");
        }
    }

    /* JADX INFO: renamed from: d */
    private void m735d(GeoFence geoFence) {
        Bundle bundle = new Bundle();
        bundle.putParcelable("geoFence", geoFence);
        m746a(1001, bundle);
    }

    /* JADX INFO: renamed from: d */
    final void m766d() {
        try {
            if (this.f102r != null) {
                m741o();
                this.f105u.setLocationCacheEnable(true);
                this.f105u.setNeedAddress(false);
                this.f105u.setOnceLocation(true);
                this.f102r.setLocationOption(this.f105u);
                this.f102r.startLocation();
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "doStartOnceLocation");
        }
    }

    /* JADX INFO: renamed from: o */
    private void m741o() {
        try {
            if (this.f97m) {
                m760b(8);
            }
            AMapLocationClient aMapLocationClient = this.f102r;
            if (aMapLocationClient != null) {
                aMapLocationClient.stopLocation();
            }
            this.f97m = false;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: j */
    final void m778j(Bundle bundle) {
        try {
            if (this.f102r != null) {
                long j = 2000;
                if (bundle != null && !bundle.isEmpty()) {
                    j = bundle.getLong("interval", 2000L);
                }
                this.f105u.setOnceLocation(false);
                this.f105u.setInterval(j);
                this.f105u.setLocationCacheEnable(true);
                this.f105u.setNeedAddress(false);
                this.f102r.setLocationOption(this.f105u);
                if (this.f97m) {
                    return;
                }
                this.f102r.stopLocation();
                this.f102r.startLocation();
                this.f97m = true;
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "doStartContinueLocation");
        }
    }

    /* JADX INFO: renamed from: p */
    private boolean m742p() {
        return this.f103s != null && C1087j.m4716a(this.f103s) && C1087j.m4727b() - this.f104t < 10000;
    }

    /* JADX INFO: renamed from: e */
    final void m768e() {
        try {
            if (!this.f109y && C1087j.m4716a(this.f103s)) {
                float fM718a = m718a(this.f103s, this.f91g);
                if (fM718a == Float.MAX_VALUE) {
                    return;
                }
                if (fM718a < 1000.0f) {
                    m760b(7);
                    Bundle bundle = new Bundle();
                    bundle.putLong("interval", 2000L);
                    m747a(8, bundle, 500L);
                    return;
                }
                if (fM718a < 5000.0f) {
                    m741o();
                    m760b(7);
                    m747a(7, (Bundle) null, 10000L);
                } else {
                    m741o();
                    m760b(7);
                    m747a(7, (Bundle) null, (long) (((fM718a - 4000.0f) / 100.0f) * 1000.0f));
                }
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "doCheckLocationPolicy");
        }
    }

    /* JADX INFO: renamed from: b */
    private static DPoint m729b(List<DPoint> list) {
        DPoint dPoint = new DPoint();
        if (list == null) {
            return dPoint;
        }
        try {
            double latitude = 0.0d;
            double longitude = 0.0d;
            for (DPoint dPoint2 : list) {
                latitude += dPoint2.getLatitude();
                longitude += dPoint2.getLongitude();
            }
            double size = list.size();
            Double.isNaN(size);
            double dM4725b = C1087j.m4725b(latitude / size);
            double size2 = list.size();
            Double.isNaN(size2);
            return new DPoint(dM4725b, C1087j.m4725b(longitude / size2));
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceUtil", "getPolygonCenter");
            return dPoint;
        }
    }

    /* JADX INFO: renamed from: a */
    private static float m718a(AMapLocation aMapLocation, List<GeoFence> list) {
        float fMin = Float.MAX_VALUE;
        if (aMapLocation != null && aMapLocation.getErrorCode() == 0 && list != null && !list.isEmpty()) {
            DPoint dPoint = new DPoint(aMapLocation.getLatitude(), aMapLocation.getLongitude());
            for (GeoFence geoFence : list) {
                if (geoFence.isAble()) {
                    float fM4703a = C1087j.m4703a(dPoint, geoFence.getCenter());
                    if (fM4703a > geoFence.getMinDis2Center() && fM4703a < geoFence.getMaxDis2Center()) {
                        return 0.0f;
                    }
                    if (fM4703a > geoFence.getMaxDis2Center()) {
                        fMin = Math.min(fMin, fM4703a - geoFence.getMaxDis2Center());
                    }
                    if (fM4703a < geoFence.getMinDis2Center()) {
                        fMin = Math.min(fMin, geoFence.getMinDis2Center() - fM4703a);
                    }
                }
            }
        }
        return fMin;
    }

    /* JADX INFO: renamed from: a */
    static float m719a(DPoint dPoint, List<DPoint> list) {
        float fMin = Float.MAX_VALUE;
        if (dPoint != null && list != null && !list.isEmpty()) {
            Iterator<DPoint> it = list.iterator();
            while (it.hasNext()) {
                fMin = Math.min(fMin, C1087j.m4703a(dPoint, it.next()));
            }
        }
        return fMin;
    }

    /* JADX INFO: renamed from: b */
    static float m728b(DPoint dPoint, List<DPoint> list) {
        float fMax = Float.MIN_VALUE;
        if (dPoint != null && list != null && !list.isEmpty()) {
            Iterator<DPoint> it = list.iterator();
            while (it.hasNext()) {
                fMax = Math.max(fMax, C1087j.m4703a(dPoint, it.next()));
            }
        }
        return fMax;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m727a(AMapLocation aMapLocation, DPoint dPoint, float f) {
        return C1087j.m4704a(new double[]{dPoint.getLatitude(), dPoint.getLongitude(), aMapLocation.getLatitude(), aMapLocation.getLongitude()}) <= f;
    }

    /* JADX INFO: renamed from: b */
    private static boolean m732b(AMapLocation aMapLocation, List<DPoint> list) {
        if (list.size() < 3) {
            return false;
        }
        return C1079b.m4611a(new DPoint(aMapLocation.getLatitude(), aMapLocation.getLongitude()), list);
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x0029 A[Catch: all -> 0x0054, TryCatch #0 {all -> 0x0054, blocks: (B:3:0x0001, B:6:0x0009, B:8:0x000f, B:10:0x0019, B:18:0x0029, B:19:0x0031, B:21:0x0037, B:24:0x0045), top: B:31:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0045 A[Catch: all -> 0x0054, TRY_LEAVE, TryCatch #0 {all -> 0x0054, blocks: (B:3:0x0001, B:6:0x0009, B:8:0x000f, B:10:0x0019, B:18:0x0029, B:19:0x0031, B:21:0x0037, B:24:0x0045), top: B:31:0x0001 }] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static boolean m726a(AMapLocation aMapLocation, GeoFence geoFence) {
        boolean z = false;
        try {
            if (C1087j.m4716a(aMapLocation) && geoFence != null && geoFence.getPointList() != null && !geoFence.getPointList().isEmpty()) {
                int type = geoFence.getType();
                if (type == 0) {
                    if (m727a(aMapLocation, geoFence.getCenter(), geoFence.getRadius())) {
                        return true;
                    }
                } else if (type == 1) {
                    Iterator<List<DPoint>> it = geoFence.getPointList().iterator();
                    while (it.hasNext()) {
                        if (m732b(aMapLocation, it.next())) {
                            z = true;
                        }
                    }
                } else if (type != 2) {
                    if (type != 3) {
                    }
                }
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "Utils", "isInGeoFence");
        }
        return z;
    }

    /* JADX INFO: renamed from: b */
    private static boolean m731b(AMapLocation aMapLocation, GeoFence geoFence) {
        boolean z = false;
        try {
            if (m726a(aMapLocation, geoFence)) {
                if (geoFence.getEnterTime() == -1) {
                    if (geoFence.getStatus() != 1) {
                        geoFence.setEnterTime(C1087j.m4727b());
                        geoFence.setStatus(1);
                        return true;
                    }
                } else if (geoFence.getStatus() != 3 && C1087j.m4727b() - geoFence.getEnterTime() > 600000) {
                    geoFence.setStatus(3);
                    return true;
                }
            } else if (geoFence.getStatus() != 2) {
                try {
                    geoFence.setStatus(2);
                    geoFence.setEnterTime(-1L);
                    z = true;
                } catch (Throwable th) {
                    th = th;
                    z = true;
                    C1079b.m4607a(th, "Utils", "isFenceStatusChanged");
                }
            }
        } catch (Throwable th2) {
            th = th2;
        }
        return z;
    }

    /* JADX WARN: Removed duplicated region for block: B:21:0x0030  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static boolean m725a(GeoFence geoFence, int i) {
        boolean z;
        boolean z2 = false;
        if ((i & 1) == 1) {
            try {
                if (geoFence.getStatus() == 1) {
                    z2 = true;
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "Utils", "remindStatus");
                return z2;
            }
        }
        if ((i & 2) == 2 && geoFence.getStatus() == 2) {
            z2 = true;
        }
        if ((i & 4) == 4) {
            z = geoFence.getStatus() != 3 ? z2 : true;
        }
        return z;
    }

    /* JADX INFO: renamed from: d */
    private static int m734d(int i) {
        if (i != 1 && i != 7 && i != 4 && i != 5 && i != 16 && i != 17) {
            switch (i) {
                case ADSim.INTISPLSH /* 10000 */:
                    i = 0;
                    break;
                case GLMapStaticValue.AM_CALLBACK_CHANGEMAPLOGO /* 10001 */:
                case GLMapStaticValue.AM_CALLBACK_NEED_NEXTFRAME /* 10002 */:
                case 10007:
                case 10008:
                case 10009:
                case 10012:
                case 10013:
                    i = 7;
                    break;
                case GLMapStaticValue.AM_CALLBACK_INDOOR_NETWORK_ERR /* 10003 */:
                case 10004:
                case 10005:
                case 10006:
                case 10010:
                case 10011:
                case 10014:
                case 10015:
                case 10016:
                case 10017:
                    i = 4;
                    break;
                default:
                    switch (i) {
                        case BaseImageDownloader.DEFAULT_HTTP_READ_TIMEOUT /* 20000 */:
                        case 20001:
                        case 20002:
                            i = 1;
                            break;
                        case 20003:
                        default:
                            i = 8;
                            break;
                    }
                    break;
            }
        }
        if (i != 0) {
            m723a("添加围栏失败", i, "searchErrCode is ".concat(String.valueOf(i)), new String[0]);
        }
        return i;
    }

    /* JADX INFO: renamed from: a */
    static void m723a(String str, int i, String str2, String... strArr) {
        StringBuffer stringBuffer = new StringBuffer("===========================================\n");
        stringBuffer.append("              " + str + "                ").append("\n-------------------------------------------\n");
        stringBuffer.append("errorCode:".concat(String.valueOf(i))).append("\n");
        stringBuffer.append("错误信息:".concat(String.valueOf(str2))).append("\n");
        if (strArr.length > 0) {
            for (String str3 : strArr) {
                stringBuffer.append(str3).append("\n");
            }
        }
        stringBuffer.append("===========================================\n");
        Log.i("fenceErrLog", stringBuffer.toString());
    }

    /* JADX INFO: renamed from: f */
    public final void m770f() {
        try {
            m736j();
            this.f109y = true;
            m747a(13, (Bundle) null, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "pauseGeoFence");
        }
    }

    /* JADX INFO: renamed from: g */
    final void m772g() {
        try {
            m760b(7);
            m760b(8);
            AMapLocationClient aMapLocationClient = this.f102r;
            if (aMapLocationClient != null) {
                aMapLocationClient.stopLocation();
            }
            this.f97m = false;
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "doPauseGeoFence");
        }
    }

    /* JADX INFO: renamed from: h */
    public final void m774h() {
        try {
            m736j();
            if (this.f109y) {
                this.f109y = false;
                m740n();
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GeoFenceManager", "resumeGeoFence");
        }
    }
}
