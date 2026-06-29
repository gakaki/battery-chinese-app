package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.provider.Settings;
import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.DPoint;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.autonavi.aps.amapapi.filters.C1055a;
import com.autonavi.aps.amapapi.model.C1056a;
import com.autonavi.aps.amapapi.utils.C1078a;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1080c;
import com.autonavi.aps.amapapi.utils.C1081d;
import com.autonavi.aps.amapapi.utils.C1082e;
import com.autonavi.aps.amapapi.utils.C1083f;
import com.autonavi.aps.amapapi.utils.C1085h;
import com.autonavi.aps.amapapi.utils.C1086i;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.taobao.weex.common.Constants;
import io.dcloud.feature.weex_amap.adapter.Constant;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.g */
/* JADX INFO: compiled from: CoarseLocation.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0654g {

    /* JADX INFO: renamed from: a */
    public static volatile AMapLocation f1051a = null;

    /* JADX INFO: renamed from: b */
    private static String f1052b = "CoarseLocation";

    /* JADX INFO: renamed from: q */
    private static long f1053q = 0;

    /* JADX INFO: renamed from: r */
    private static boolean f1054r = false;

    /* JADX INFO: renamed from: s */
    private static boolean f1055s = false;

    /* JADX INFO: renamed from: t */
    private static boolean f1056t = false;

    /* JADX INFO: renamed from: u */
    private static boolean f1057u = false;

    /* JADX INFO: renamed from: f */
    private C1055a f1061f;

    /* JADX INFO: renamed from: j */
    private Handler f1065j;

    /* JADX INFO: renamed from: k */
    private Context f1066k;

    /* JADX INFO: renamed from: n */
    private LocationManager f1069n;

    /* JADX INFO: renamed from: o */
    private AMapLocationClientOption f1070o;

    /* JADX INFO: renamed from: c */
    private long f1058c = 0;

    /* JADX INFO: renamed from: d */
    private boolean f1059d = false;

    /* JADX INFO: renamed from: e */
    private int f1060e = 0;

    /* JADX INFO: renamed from: g */
    private int f1062g = 240;

    /* JADX INFO: renamed from: h */
    private int f1063h = 80;

    /* JADX INFO: renamed from: i */
    private int f1064i = 0;

    /* JADX INFO: renamed from: l */
    private long f1067l = 0;

    /* JADX INFO: renamed from: m */
    private int f1068m = 0;

    /* JADX INFO: renamed from: p */
    private Object f1071p = new Object();

    /* JADX INFO: renamed from: v */
    private boolean f1072v = true;

    /* JADX INFO: renamed from: w */
    private AMapLocationClientOption.GeoLanguage f1073w = AMapLocationClientOption.GeoLanguage.DEFAULT;

    /* JADX INFO: renamed from: x */
    private LocationListener f1074x = null;

    public C0654g(Context context, Handler handler) {
        this.f1061f = null;
        this.f1066k = context;
        this.f1065j = handler;
        try {
            this.f1069n = (LocationManager) context.getSystemService("location");
        } catch (Throwable th) {
            C1079b.m4607a(th, f1052b, "<init>");
        }
        this.f1061f = new C1055a();
    }

    /* JADX INFO: renamed from: a */
    public final void m2065a(AMapLocationClientOption aMapLocationClientOption) {
        this.f1070o = aMapLocationClientOption;
        if (aMapLocationClientOption == null) {
            this.f1070o = new AMapLocationClientOption();
        }
        new StringBuilder("option: ").append(this.f1070o.toString());
        C1081d.m4625a();
        if (!this.f1070o.isOnceLocation()) {
            m2057e();
        } else if (!m2054c()) {
            m2055d();
        } else {
            try {
                f1053q = C1086i.m4689a(this.f1066k, "pref", "lagt", f1053q);
            } catch (Throwable unused) {
            }
            m2060f();
        }
    }

    /* JADX INFO: renamed from: c */
    private boolean m2054c() {
        boolean zBooleanValue = true;
        try {
            if (C1087j.m4736c() >= 28) {
                if (this.f1069n == null) {
                    this.f1069n = (LocationManager) this.f1066k.getApplicationContext().getSystemService("location");
                }
                zBooleanValue = ((Boolean) C1083f.m4650a(this.f1069n, "isLocationEnabled", new Object[0])).booleanValue();
            }
            if (C1087j.m4736c() >= 24 && C1087j.m4736c() < 28) {
                if (Settings.Secure.getInt(this.f1066k.getContentResolver(), "location_mode", 0) == 0) {
                    return false;
                }
            }
        } catch (Throwable unused) {
            C1081d.m4625a();
        }
        return zBooleanValue;
    }

    /* JADX INFO: renamed from: d */
    private void m2055d() {
        m2053c(m2040a(12, "定位服务没有开启，请在设置中打开定位服务开关#1206"));
    }

    /* JADX INFO: renamed from: e */
    private void m2057e() {
        m2053c(m2040a(20, "模糊权限下不支持连续定位#2006"));
    }

    /* JADX INFO: renamed from: a */
    private static C1056a m2040a(int i, String str) {
        C1056a c1056a = new C1056a("");
        c1056a.setErrorCode(i);
        c1056a.setLocationDetail(str);
        return c1056a;
    }

    /* JADX INFO: renamed from: b */
    public final void m2067b(AMapLocationClientOption aMapLocationClientOption) {
        if (aMapLocationClientOption == null) {
            aMapLocationClientOption = new AMapLocationClientOption();
        }
        this.f1070o = aMapLocationClientOption;
        new StringBuilder("option: ").append(this.f1070o.toString());
        C1081d.m4625a();
        this.f1065j.removeMessages(100);
        if (this.f1073w != this.f1070o.getGeoLanguage()) {
            synchronized (this.f1071p) {
                f1051a = null;
            }
        }
        this.f1073w = this.f1070o.getGeoLanguage();
    }

    /* JADX INFO: renamed from: a */
    public final void m2063a() {
        C1081d.m4625a();
        LocationManager locationManager = this.f1069n;
        if (locationManager == null) {
            return;
        }
        try {
            LocationListener locationListener = this.f1074x;
            if (locationListener != null) {
                locationManager.removeUpdates(locationListener);
                ((a) this.f1074x).m2068a();
                this.f1074x = null;
                C1081d.m4625a();
            }
        } catch (Throwable th) {
            new StringBuilder("CoarseLocation | removeUpdates error ").append(th.getMessage());
            C1081d.m4625a();
        }
        try {
            Handler handler = this.f1065j;
            if (handler != null) {
                handler.removeMessages(100);
            }
        } catch (Throwable unused) {
        }
        this.f1064i = 0;
        this.f1058c = 0L;
        this.f1067l = 0L;
        this.f1060e = 0;
        this.f1068m = 0;
        this.f1061f.m4285a();
    }

    /* JADX INFO: renamed from: f */
    private void m2060f() {
        if (this.f1069n == null) {
            return;
        }
        try {
            this.f1072v = true;
            Looper looperMyLooper = Looper.myLooper();
            if (looperMyLooper == null) {
                looperMyLooper = this.f1066k.getMainLooper();
            }
            this.f1058c = C1087j.m4727b();
            if (m2052b(this.f1069n)) {
                if (this.f1074x == null) {
                    this.f1074x = new a(this);
                }
                this.f1069n.requestLocationUpdates("network", this.f1070o.getInterval(), this.f1070o.getDeviceModeDistanceFilter(), this.f1074x, looperMyLooper);
            }
            if (m2049a(this.f1069n)) {
                try {
                    if (C1087j.m4706a() - f1053q >= 259200000) {
                        if (C1087j.m4739c(this.f1066k, "WYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19MT0NBVElPTl9FWFRSQV9DT01NQU5EUw==")) {
                            this.f1069n.sendExtraCommand(GeocodeSearch.GPS, "force_xtra_injection", null);
                            f1053q = C1087j.m4706a();
                            SharedPreferences.Editor editorM4690a = C1086i.m4690a(this.f1066k, "pref");
                            C1086i.m4696a(editorM4690a, "lagt", f1053q);
                            C1086i.m4693a(editorM4690a);
                            C1081d.m4625a();
                        } else {
                            C1079b.m4607a(new Exception("n_alec"), "OPENSDK_CL", "rlu_n_alec");
                        }
                    }
                } catch (Throwable th) {
                    new StringBuilder("CoarseLocation | sendExtraCommand error: ").append(th.getMessage());
                    C1081d.m4625a();
                }
                if (this.f1074x == null) {
                    this.f1074x = new a(this);
                }
                this.f1069n.requestLocationUpdates(GeocodeSearch.GPS, this.f1070o.getInterval(), this.f1070o.getDeviceModeDistanceFilter(), this.f1074x, looperMyLooper);
                C1081d.m4625a();
            }
            if (f1055s || f1057u) {
                m2042a(100, "系统返回定位结果超时#2002", this.f1070o.getHttpTimeOut());
            }
            if (f1055s || f1057u) {
                return;
            }
            C1081d.m4625a();
            m2042a(100, "系统定位当前不可用#2003", 0L);
        } catch (SecurityException e) {
            C1081d.m4625a();
            this.f1072v = false;
            C1085h.m4675a((String) null, 2121);
            m2042a(101, e.getMessage() + "#2004", 0L);
        } catch (Throwable th2) {
            new StringBuilder("CoarseLocation | requestLocationUpdates error: ").append(th2.getMessage());
            C1081d.m4625a();
            C1079b.m4607a(th2, "CoarseLocation", "requestLocationUpdates part2");
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2049a(LocationManager locationManager) {
        try {
            if (f1054r) {
                return f1055s;
            }
            List<String> allProviders = locationManager.getAllProviders();
            if (allProviders == null || allProviders.size() <= 0) {
                f1055s = false;
            } else {
                f1055s = allProviders.contains(GeocodeSearch.GPS);
            }
            f1054r = true;
            return f1055s;
        } catch (Throwable th) {
            new StringBuilder("CoarseLocation | hasProvider error: ").append(th.getMessage());
            C1081d.m4625a();
            return f1055s;
        }
    }

    /* JADX INFO: renamed from: b */
    private static boolean m2052b(LocationManager locationManager) {
        try {
            if (f1056t) {
                return f1057u;
            }
            boolean zIsProviderEnabled = locationManager.isProviderEnabled("network");
            f1057u = zIsProviderEnabled;
            f1056t = true;
            return zIsProviderEnabled;
        } catch (Throwable th) {
            new StringBuilder("CoarseLocation | hasProvider error: ").append(th.getMessage());
            C1081d.m4625a();
            return f1057u;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2042a(int i, String str, long j) {
        try {
            if (this.f1065j != null) {
                Message messageObtain = Message.obtain();
                AMapLocation aMapLocation = new AMapLocation("");
                aMapLocation.setErrorCode(20);
                aMapLocation.setLocationDetail(str);
                aMapLocation.setLocationType(11);
                messageObtain.obj = aMapLocation;
                messageObtain.what = i;
                this.f1065j.sendMessageDelayed(messageObtain, j);
            }
        } catch (Throwable unused) {
            C1081d.m4627b();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m2043a(Location location) {
        Boolean bool;
        Handler handler = this.f1065j;
        if (handler != null) {
            handler.removeMessages(100);
        }
        if (location == null) {
            return;
        }
        try {
            AMapLocation aMapLocation = new AMapLocation(location);
            if (C1087j.m4716a(aMapLocation)) {
                if (GeocodeSearch.GPS.equals(location.getProvider())) {
                    aMapLocation.setProvider("gps_coarse");
                } else {
                    aMapLocation.setProvider("network_coarse");
                }
                aMapLocation.setLocationType(11);
                if (!this.f1059d && C1087j.m4716a(aMapLocation)) {
                    C1085h.m4680b(this.f1066k, C1087j.m4727b() - this.f1058c, C1079b.m4608a(aMapLocation.getLatitude(), aMapLocation.getLongitude()));
                    this.f1059d = true;
                }
                Boolean bool2 = Boolean.FALSE;
                try {
                    bool = (Boolean) C1083f.m4650a(location, "isFromMockProvider", new Object[0]);
                    try {
                        "CoarseLocation | isFromMock=".concat(String.valueOf(bool));
                        C1081d.m4625a();
                    } catch (Throwable unused) {
                        bool2 = bool;
                        bool = bool2;
                    }
                } catch (Throwable unused2) {
                }
                if (bool.booleanValue()) {
                    aMapLocation.setMock(true);
                    aMapLocation.setTrustedLevel(4);
                    if (!this.f1070o.isMockEnable()) {
                        int i = this.f1068m;
                        if (i <= 3) {
                            this.f1068m = i + 1;
                            return;
                        }
                        C1085h.m4675a((String) null, 2152);
                        aMapLocation.setErrorCode(15);
                        aMapLocation.setLocationDetail("CoarseLocation has been mocked!#2007");
                        aMapLocation.setLatitude(0.0d);
                        aMapLocation.setLongitude(0.0d);
                        aMapLocation.setAltitude(0.0d);
                        aMapLocation.setSpeed(0.0f);
                        aMapLocation.setAccuracy(0.0f);
                        aMapLocation.setBearing(0.0f);
                        aMapLocation.setExtras(null);
                        m2053c(aMapLocation);
                        return;
                    }
                } else {
                    this.f1068m = 0;
                }
                int iM2050b = m2050b(location);
                this.f1064i = iM2050b;
                aMapLocation.setSatellites(iM2050b);
                m2058e(aMapLocation);
                m2062g(aMapLocation);
                AMapLocation aMapLocationM2059f = m2059f(aMapLocation);
                m2047a(aMapLocationM2059f);
                m2051b(aMapLocationM2059f);
                synchronized (this.f1071p) {
                    m2048a(aMapLocationM2059f, f1051a);
                }
                m2053c(aMapLocationM2059f);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "CoarseLocation", "onLocationChanged");
        }
    }

    /* JADX INFO: renamed from: b */
    private static int m2050b(Location location) {
        Bundle extras = location.getExtras();
        int i = extras != null ? extras.getInt("satellites") : 0;
        C1081d.m4627b();
        return i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: g */
    public void m2061g() {
        try {
            C1081d.m4625a();
            this.f1064i = 0;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m2041a(int i) {
        if (i == 0) {
            try {
                C1081d.m4625a();
                this.f1064i = 0;
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.g$a */
    /* JADX INFO: compiled from: CoarseLocation.java */
    static class a implements LocationListener {

        /* JADX INFO: renamed from: a */
        private C0654g f1075a;

        /* JADX INFO: renamed from: a */
        final void m2068a() {
            this.f1075a = null;
        }

        a(C0654g c0654g) {
            this.f1075a = c0654g;
        }

        @Override // android.location.LocationListener
        public final void onLocationChanged(Location location) {
            try {
                C0654g c0654g = this.f1075a;
                if (c0654g != null) {
                    c0654g.m2043a(location);
                }
            } catch (Throwable unused) {
            }
        }

        @Override // android.location.LocationListener
        public final void onProviderDisabled(String str) {
            try {
                C0654g c0654g = this.f1075a;
                if (c0654g != null) {
                    c0654g.m2061g();
                }
            } catch (Throwable unused) {
            }
        }

        @Override // android.location.LocationListener
        public final void onProviderEnabled(String str) {
            if (GeocodeSearch.GPS.equalsIgnoreCase(str)) {
                C1081d.m4625a();
            }
        }

        @Override // android.location.LocationListener
        public final void onStatusChanged(String str, int i, Bundle bundle) {
            try {
                C0654g c0654g = this.f1075a;
                if (c0654g != null) {
                    c0654g.m2041a(i);
                }
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2047a(AMapLocation aMapLocation) {
        if (C1087j.m4716a(aMapLocation)) {
            this.f1060e++;
        }
    }

    /* JADX INFO: renamed from: b */
    private void m2051b(AMapLocation aMapLocation) {
        if (C1087j.m4716a(aMapLocation) && this.f1065j != null) {
            long jM4727b = C1087j.m4727b();
            if (this.f1070o.getInterval() <= 8000 || jM4727b - this.f1067l > this.f1070o.getInterval() - 8000) {
                Bundle bundle = new Bundle();
                bundle.putDouble("lat", aMapLocation.getLatitude());
                bundle.putDouble("lon", aMapLocation.getLongitude());
                bundle.putFloat(Constant.Name.RADIUS, aMapLocation.getAccuracy());
                bundle.putLong(Constants.Value.TIME, aMapLocation.getTime());
                Message messageObtain = Message.obtain();
                messageObtain.setData(bundle);
                messageObtain.what = 102;
                synchronized (this.f1071p) {
                    if (f1051a == null || C1087j.m4702a(aMapLocation, f1051a) > this.f1063h) {
                        this.f1065j.sendMessage(messageObtain);
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: c */
    private void m2053c(AMapLocation aMapLocation) {
        if (this.f1070o.getLocationMode().equals(AMapLocationClientOption.AMapLocationMode.Device_Sensors) && this.f1070o.getDeviceModeDistanceFilter() > 0.0f) {
            m2056d(aMapLocation);
        } else if (C1087j.m4727b() - this.f1067l >= this.f1070o.getInterval() - 200) {
            this.f1067l = C1087j.m4727b();
            m2056d(aMapLocation);
        }
    }

    /* JADX INFO: renamed from: d */
    private void m2056d(AMapLocation aMapLocation) {
        if (this.f1065j != null) {
            C1081d.m4625a();
            Message messageObtain = Message.obtain();
            messageObtain.obj = aMapLocation;
            messageObtain.what = 101;
            this.f1065j.sendMessage(messageObtain);
        }
    }

    /* JADX INFO: renamed from: e */
    private void m2058e(AMapLocation aMapLocation) {
        try {
            if (C1079b.m4608a(aMapLocation.getLatitude(), aMapLocation.getLongitude()) && this.f1070o.isOffset()) {
                DPoint dPointM4633a = C1082e.m4633a(this.f1066k, new DPoint(aMapLocation.getLatitude(), aMapLocation.getLongitude()));
                aMapLocation.setLatitude(dPointM4633a.getLatitude());
                aMapLocation.setLongitude(dPointM4633a.getLongitude());
                aMapLocation.setOffset(this.f1070o.isOffset());
                aMapLocation.setCoordType(AMapLocation.COORD_TYPE_GCJ02);
                return;
            }
            aMapLocation.setOffset(false);
            aMapLocation.setCoordType(AMapLocation.COORD_TYPE_WGS84);
        } catch (Throwable th) {
            aMapLocation.setOffset(false);
            aMapLocation.setCoordType(AMapLocation.COORD_TYPE_WGS84);
            new StringBuilder("CoarseLocation | offset error: ").append(th.getMessage());
            C1081d.m4625a();
        }
    }

    /* JADX INFO: renamed from: f */
    private AMapLocation m2059f(AMapLocation aMapLocation) {
        if (!C1087j.m4716a(aMapLocation) || this.f1060e < 3) {
            return aMapLocation;
        }
        if (aMapLocation.getAccuracy() < 0.0f || aMapLocation.getAccuracy() == Float.MAX_VALUE) {
            aMapLocation.setAccuracy(0.0f);
        }
        if (aMapLocation.getSpeed() < 0.0f || aMapLocation.getSpeed() == Float.MAX_VALUE) {
            aMapLocation.setSpeed(0.0f);
        }
        return this.f1061f.m4283a(aMapLocation);
    }

    /* JADX INFO: renamed from: a */
    public final void m2064a(Bundle bundle) {
        if (bundle != null) {
            try {
                bundle.setClassLoader(AMapLocation.class.getClassLoader());
                this.f1062g = bundle.getInt("I_MAX_GEO_DIS");
                this.f1063h = bundle.getInt("I_MIN_GEO_DIS");
                AMapLocation aMapLocation = (AMapLocation) bundle.getParcelable("loc");
                if (TextUtils.isEmpty(aMapLocation.getAdCode())) {
                    return;
                }
                synchronized (this.f1071p) {
                    f1051a = aMapLocation;
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "CoarseLocation", "setLastGeoLocation");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2048a(AMapLocation aMapLocation, AMapLocation aMapLocation2) {
        if (aMapLocation2 == null || !this.f1070o.isNeedAddress() || C1087j.m4702a(aMapLocation, aMapLocation2) >= this.f1062g) {
            return;
        }
        C1079b.m4601a(aMapLocation, aMapLocation2);
    }

    /* JADX INFO: renamed from: b */
    public final int m2066b() {
        LocationManager locationManager = this.f1069n;
        if (locationManager == null || !m2049a(locationManager)) {
            return 1;
        }
        int i = Settings.Secure.getInt(this.f1066k.getContentResolver(), "location_mode", 0);
        if (i == 0) {
            return 2;
        }
        if (i == 2) {
            return 3;
        }
        return !this.f1072v ? 4 : 0;
    }

    /* JADX INFO: renamed from: g */
    private static void m2062g(AMapLocation aMapLocation) {
        if (C1087j.m4716a(aMapLocation) && C1078a.m4597s()) {
            long time = aMapLocation.getTime();
            long jCurrentTimeMillis = System.currentTimeMillis();
            long jM4623a = C1080c.m4623a(time, jCurrentTimeMillis, C1078a.m4598t());
            if (jM4623a != time) {
                aMapLocation.setTime(jM4623a);
                C1085h.m4663a(time, jCurrentTimeMillis);
            }
        }
    }
}
