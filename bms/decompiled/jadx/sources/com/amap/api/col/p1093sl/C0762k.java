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
import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.DPoint;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.autonavi.aps.amapapi.filters.C1055a;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1081d;
import com.autonavi.aps.amapapi.utils.C1082e;
import com.autonavi.aps.amapapi.utils.C1085h;
import com.autonavi.aps.amapapi.utils.C1086i;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.taobao.weex.common.Constants;
import io.dcloud.WebAppActivity;
import io.dcloud.feature.weex_amap.adapter.Constant;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.k */
/* JADX INFO: compiled from: NetworkLocation.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0762k {

    /* JADX INFO: renamed from: j */
    static AMapLocation f1928j = null;

    /* JADX INFO: renamed from: k */
    static long f1929k = 0;

    /* JADX INFO: renamed from: l */
    static Object f1930l = new Object();

    /* JADX INFO: renamed from: q */
    static long f1931q = 0;

    /* JADX INFO: renamed from: t */
    static boolean f1932t = false;

    /* JADX INFO: renamed from: u */
    static boolean f1933u = false;

    /* JADX INFO: renamed from: y */
    public static volatile AMapLocation f1934y;

    /* JADX INFO: renamed from: a */
    Handler f1940a;

    /* JADX INFO: renamed from: b */
    LocationManager f1941b;

    /* JADX INFO: renamed from: c */
    AMapLocationClientOption f1942c;

    /* JADX INFO: renamed from: f */
    C1055a f1945f;

    /* JADX INFO: renamed from: z */
    private Context f1958z;

    /* JADX INFO: renamed from: A */
    private String f1935A = null;

    /* JADX INFO: renamed from: B */
    private int f1936B = 0;

    /* JADX INFO: renamed from: C */
    private boolean f1937C = false;

    /* JADX INFO: renamed from: D */
    private long f1938D = 0;

    /* JADX INFO: renamed from: d */
    long f1943d = 0;

    /* JADX INFO: renamed from: e */
    boolean f1944e = false;

    /* JADX INFO: renamed from: E */
    private int f1939E = 0;

    /* JADX INFO: renamed from: g */
    int f1946g = 240;

    /* JADX INFO: renamed from: h */
    int f1947h = 80;

    /* JADX INFO: renamed from: i */
    AMapLocation f1948i = null;

    /* JADX INFO: renamed from: m */
    long f1949m = 0;

    /* JADX INFO: renamed from: n */
    float f1950n = 0.0f;

    /* JADX INFO: renamed from: o */
    Object f1951o = new Object();

    /* JADX INFO: renamed from: p */
    Object f1952p = new Object();

    /* JADX INFO: renamed from: r */
    AMapLocationClientOption.GeoLanguage f1953r = AMapLocationClientOption.GeoLanguage.DEFAULT;

    /* JADX INFO: renamed from: s */
    boolean f1954s = true;

    /* JADX INFO: renamed from: v */
    long f1955v = 0;

    /* JADX INFO: renamed from: w */
    int f1956w = 0;

    /* JADX INFO: renamed from: x */
    LocationListener f1957x = null;

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m2920a(int i) {
        if (i == 0) {
            try {
                this.f1943d = 0L;
            } catch (Throwable unused) {
            }
        }
    }

    public C0762k(Context context, Handler handler) {
        this.f1945f = null;
        this.f1958z = context;
        this.f1940a = handler;
        try {
            this.f1941b = (LocationManager) context.getSystemService("location");
        } catch (Throwable th) {
            C1079b.m4607a(th, "NetworkLocation", "<init>");
        }
        this.f1945f = new C1055a();
    }

    /* JADX INFO: renamed from: a */
    public final void m2941a(AMapLocationClientOption aMapLocationClientOption) {
        this.f1942c = aMapLocationClientOption;
        if (aMapLocationClientOption == null) {
            this.f1942c = new AMapLocationClientOption();
        }
        try {
            f1931q = C1086i.m4689a(this.f1958z, "pref", "lagt", f1931q);
        } catch (Throwable unused) {
        }
        m2933d();
    }

    /* JADX INFO: renamed from: a */
    public final void m2939a() {
        LocationManager locationManager = this.f1941b;
        if (locationManager == null) {
            return;
        }
        try {
            LocationListener locationListener = this.f1957x;
            if (locationListener != null) {
                locationManager.removeUpdates(locationListener);
                ((a) this.f1957x).m2944a();
                this.f1957x = null;
            }
        } catch (Throwable unused) {
        }
        try {
            Handler handler = this.f1940a;
            if (handler != null) {
                handler.removeMessages(17);
            }
        } catch (Throwable unused2) {
        }
        this.f1938D = 0L;
        this.f1955v = 0L;
        this.f1943d = 0L;
        this.f1939E = 0;
        this.f1956w = 0;
        this.f1945f.m4285a();
        this.f1948i = null;
        this.f1949m = 0L;
        this.f1950n = 0.0f;
        this.f1935A = null;
    }

    /* JADX INFO: renamed from: d */
    private void m2933d() {
        if (this.f1941b == null) {
            return;
        }
        try {
            m2935e();
            this.f1954s = true;
            Looper looperMyLooper = Looper.myLooper();
            if (looperMyLooper == null) {
                looperMyLooper = this.f1958z.getMainLooper();
            }
            Looper looper = looperMyLooper;
            this.f1938D = C1087j.m4727b();
            if (m2929a(this.f1941b)) {
                try {
                    if (C1087j.m4706a() - f1931q >= 259200000) {
                        if (C1087j.m4739c(this.f1958z, "WYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19MT0NBVElPTl9FWFRSQV9DT01NQU5EUw==")) {
                            this.f1941b.sendExtraCommand(GeocodeSearch.GPS, "force_xtra_injection", null);
                            f1931q = C1087j.m4706a();
                            SharedPreferences.Editor editorM4690a = C1086i.m4690a(this.f1958z, "pref");
                            C1086i.m4696a(editorM4690a, "lagt", f1931q);
                            C1086i.m4693a(editorM4690a);
                            C1081d.m4625a();
                        } else {
                            C1079b.m4607a(new Exception("n_alec"), "OPENSDK_GL", "rlu_n_alec");
                        }
                    }
                } catch (Throwable th) {
                    new StringBuilder("GpsLocation | sendExtraCommand error: ").append(th.getMessage());
                    C1081d.m4625a();
                }
                if (this.f1957x == null) {
                    this.f1957x = new a(this);
                }
                if (this.f1942c.getLocationMode().equals(AMapLocationClientOption.AMapLocationMode.Battery_Saving) && this.f1942c.getDeviceModeDistanceFilter() > 0.0f) {
                    this.f1941b.requestLocationUpdates("network", this.f1942c.getInterval(), this.f1942c.getDeviceModeDistanceFilter(), this.f1957x, looper);
                } else {
                    this.f1941b.requestLocationUpdates("network", 900L, 0.0f, this.f1957x, looper);
                }
                m2921a(17, 13, "no enough satellites#1401", this.f1942c.getHttpTimeOut());
                return;
            }
            C1081d.m4625a();
            m2921a(17, 13, "no network provider#1402", 0L);
        } catch (SecurityException e) {
            C1081d.m4625a();
            this.f1954s = false;
            C1085h.m4675a((String) null, 2121);
            m2921a(15, 12, e.getMessage() + "#1201", 0L);
        } catch (Throwable th2) {
            new StringBuilder("NetworkLocation | requestLocationUpdates error: ").append(th2.getMessage());
            C1081d.m4625a();
            C1079b.m4607a(th2, "NetworkLocation", "requestLocationUpdates part2");
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2929a(LocationManager locationManager) {
        try {
            if (f1932t) {
                return f1933u;
            }
            List<String> allProviders = locationManager.getAllProviders();
            if (allProviders == null || allProviders.size() <= 0) {
                f1933u = false;
            } else {
                f1933u = allProviders.contains("network");
            }
            f1932t = true;
            return f1933u;
        } catch (Throwable th) {
            new StringBuilder("NetworkLocation | hasProvider error: ").append(th.getMessage());
            C1081d.m4625a();
            return f1933u;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2921a(int i, int i2, String str, long j) {
        try {
            if (this.f1940a == null || this.f1942c.getLocationMode() != AMapLocationClientOption.AMapLocationMode.Battery_Saving) {
                return;
            }
            Message messageObtain = Message.obtain();
            AMapLocation aMapLocation = new AMapLocation("");
            aMapLocation.setProvider("network");
            aMapLocation.setErrorCode(i2);
            aMapLocation.setLocationDetail(str);
            aMapLocation.setLocationType(12);
            messageObtain.obj = aMapLocation;
            messageObtain.what = i;
            this.f1940a.sendMessageDelayed(messageObtain, j);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m2922a(Location location) {
        Handler handler = this.f1940a;
        if (handler != null) {
            handler.removeMessages(17);
        }
        if (location == null) {
            return;
        }
        try {
            AMapLocation aMapLocation = new AMapLocation(location);
            if (C1087j.m4716a(aMapLocation)) {
                aMapLocation.setProvider("network");
                aMapLocation.setLocationType(12);
                if (!this.f1944e && C1087j.m4716a(aMapLocation)) {
                    C1085h.m4666a(this.f1958z, C1087j.m4727b() - this.f1938D, C1079b.m4608a(aMapLocation.getLatitude(), aMapLocation.getLongitude()));
                    this.f1944e = true;
                }
                m2936e(aMapLocation);
                AMapLocation aMapLocationM2937f = m2937f(aMapLocation);
                m2926a(aMapLocationM2937f);
                m2930b(aMapLocationM2937f);
                synchronized (this.f1951o) {
                    m2927a(aMapLocationM2937f, f1934y);
                }
                try {
                    if (C1087j.m4716a(aMapLocationM2937f)) {
                        if (this.f1948i != null) {
                            this.f1949m = location.getTime() - this.f1948i.getTime();
                            this.f1950n = C1087j.m4702a(this.f1948i, aMapLocationM2937f);
                        }
                        synchronized (this.f1952p) {
                            this.f1948i = aMapLocationM2937f.m7776clone();
                        }
                        this.f1935A = null;
                        this.f1937C = false;
                        this.f1936B = 0;
                    }
                } catch (Throwable th) {
                    C1079b.m4607a(th, "NetworkLocation", "onLocationChangedLast");
                }
                m2932c(aMapLocationM2937f);
            }
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "NetworkLocation", "onLocationChanged");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m2928a(String str) {
        try {
            if ("network".equalsIgnoreCase(str)) {
                this.f1943d = 0L;
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.k$a */
    /* JADX INFO: compiled from: NetworkLocation.java */
    static class a implements LocationListener {

        /* JADX INFO: renamed from: a */
        private C0762k f1959a;

        /* JADX INFO: renamed from: a */
        final void m2944a() {
            this.f1959a = null;
        }

        @Override // android.location.LocationListener
        public final void onProviderEnabled(String str) {
        }

        a(C0762k c0762k) {
            this.f1959a = c0762k;
        }

        @Override // android.location.LocationListener
        public final void onLocationChanged(Location location) {
            try {
                new StringBuilder("tid=").append(Thread.currentThread().getId());
                C1081d.m4625a();
                C0762k c0762k = this.f1959a;
                if (c0762k != null) {
                    c0762k.m2922a(location);
                }
            } catch (Throwable unused) {
            }
        }

        @Override // android.location.LocationListener
        public final void onProviderDisabled(String str) {
            try {
                C0762k c0762k = this.f1959a;
                if (c0762k != null) {
                    c0762k.m2928a(str);
                }
            } catch (Throwable unused) {
            }
        }

        @Override // android.location.LocationListener
        public final void onStatusChanged(String str, int i, Bundle bundle) {
            try {
                C0762k c0762k = this.f1959a;
                if (c0762k != null) {
                    c0762k.m2920a(i);
                }
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2926a(AMapLocation aMapLocation) {
        if (C1087j.m4716a(aMapLocation)) {
            this.f1943d = C1087j.m4727b();
            synchronized (f1930l) {
                f1929k = C1087j.m4727b();
                f1928j = aMapLocation.m7776clone();
            }
            this.f1939E++;
        }
    }

    /* JADX INFO: renamed from: b */
    private void m2930b(AMapLocation aMapLocation) {
        if (C1087j.m4716a(aMapLocation) && this.f1940a != null) {
            long jM4727b = C1087j.m4727b();
            if (this.f1942c.getInterval() <= 8000 || jM4727b - this.f1955v > this.f1942c.getInterval() - 8000) {
                Bundle bundle = new Bundle();
                bundle.putDouble("lat", aMapLocation.getLatitude());
                bundle.putDouble("lon", aMapLocation.getLongitude());
                bundle.putFloat(Constant.Name.RADIUS, aMapLocation.getAccuracy());
                bundle.putLong(Constants.Value.TIME, aMapLocation.getTime());
                Message messageObtain = Message.obtain();
                messageObtain.setData(bundle);
                messageObtain.what = 14;
                synchronized (this.f1951o) {
                    if (f1934y == null || C1087j.m4702a(aMapLocation, f1934y) > this.f1947h) {
                        this.f1940a.sendMessage(messageObtain);
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: c */
    private void m2932c(AMapLocation aMapLocation) {
        if (aMapLocation.getErrorCode() != 15 || AMapLocationClientOption.AMapLocationMode.Battery_Saving.equals(this.f1942c.getLocationMode())) {
            if (this.f1942c.getLocationMode().equals(AMapLocationClientOption.AMapLocationMode.Battery_Saving) && this.f1942c.getDeviceModeDistanceFilter() > 0.0f) {
                m2934d(aMapLocation);
            } else if (C1087j.m4727b() - this.f1955v >= this.f1942c.getInterval() - 200) {
                this.f1955v = C1087j.m4727b();
                m2934d(aMapLocation);
            }
        }
    }

    /* JADX INFO: renamed from: d */
    private void m2934d(AMapLocation aMapLocation) {
        if (this.f1940a != null) {
            Message messageObtain = Message.obtain();
            messageObtain.obj = aMapLocation;
            messageObtain.what = 15;
            this.f1940a.sendMessage(messageObtain);
        }
    }

    /* JADX INFO: renamed from: e */
    private void m2936e(AMapLocation aMapLocation) {
        try {
            if (C1079b.m4608a(aMapLocation.getLatitude(), aMapLocation.getLongitude()) && this.f1942c.isOffset()) {
                DPoint dPointM4633a = C1082e.m4633a(this.f1958z, new DPoint(aMapLocation.getLatitude(), aMapLocation.getLongitude()));
                aMapLocation.setLatitude(dPointM4633a.getLatitude());
                aMapLocation.setLongitude(dPointM4633a.getLongitude());
                aMapLocation.setOffset(this.f1942c.isOffset());
                aMapLocation.setCoordType(AMapLocation.COORD_TYPE_GCJ02);
                return;
            }
            aMapLocation.setOffset(false);
            aMapLocation.setCoordType(AMapLocation.COORD_TYPE_WGS84);
        } catch (Throwable unused) {
            aMapLocation.setOffset(false);
            aMapLocation.setCoordType(AMapLocation.COORD_TYPE_WGS84);
        }
    }

    /* JADX INFO: renamed from: f */
    private AMapLocation m2937f(AMapLocation aMapLocation) {
        if (!C1087j.m4716a(aMapLocation) || this.f1939E < 3) {
            return aMapLocation;
        }
        if (aMapLocation.getAccuracy() < 0.0f || aMapLocation.getAccuracy() == Float.MAX_VALUE) {
            aMapLocation.setAccuracy(0.0f);
        }
        if (aMapLocation.getSpeed() < 0.0f || aMapLocation.getSpeed() == Float.MAX_VALUE) {
            aMapLocation.setSpeed(0.0f);
        }
        return this.f1945f.m4283a(aMapLocation);
    }

    /* JADX INFO: renamed from: a */
    public final void m2940a(Bundle bundle) {
        if (bundle != null) {
            try {
                bundle.setClassLoader(AMapLocation.class.getClassLoader());
                this.f1946g = bundle.getInt("I_MAX_GEO_DIS");
                this.f1947h = bundle.getInt("I_MIN_GEO_DIS");
                AMapLocation aMapLocation = (AMapLocation) bundle.getParcelable("loc");
                if (TextUtils.isEmpty(aMapLocation.getAdCode())) {
                    return;
                }
                synchronized (this.f1951o) {
                    f1934y = aMapLocation;
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "NetworkLocation", "setLastGeoLocation");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2927a(AMapLocation aMapLocation, AMapLocation aMapLocation2) {
        if (aMapLocation2 == null || !this.f1942c.isNeedAddress() || C1087j.m4702a(aMapLocation, aMapLocation2) >= this.f1946g) {
            return;
        }
        C1079b.m4601a(aMapLocation, aMapLocation2);
    }

    /* JADX INFO: renamed from: e */
    private void m2935e() {
        if (C1087j.m4727b() - f1929k > WebAppActivity.SPLASH_SECOND || !C1087j.m4716a(f1928j)) {
            return;
        }
        if (this.f1942c.isMockEnable() || !f1928j.isMock()) {
            this.f1943d = C1087j.m4727b();
            m2932c(f1928j);
        }
    }

    /* JADX INFO: renamed from: b */
    public final boolean m2942b() {
        AMapLocationClientOption aMapLocationClientOption = this.f1942c;
        return (aMapLocationClientOption == null || aMapLocationClientOption.isOnceLocation() || C1087j.m4727b() - this.f1943d <= 300000) ? false : true;
    }

    /* JADX WARN: Removed duplicated region for block: B:42:0x0088  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final AMapLocation m2938a(AMapLocation aMapLocation, String str) {
        long j;
        if (this.f1948i == null) {
            return aMapLocation;
        }
        if ((!this.f1942c.isMockEnable() && this.f1948i.isMock()) || !C1087j.m4716a(this.f1948i)) {
            return aMapLocation;
        }
        float speed = this.f1948i.getSpeed();
        if (speed == 0.0f) {
            long j2 = this.f1949m;
            if (j2 > 0 && j2 < 8) {
                float f = this.f1950n;
                if (f > 0.0f) {
                    speed = f / j2;
                }
            }
        }
        if (aMapLocation == null || !C1087j.m4716a(aMapLocation)) {
            j = 30000;
        } else if (aMapLocation.getAccuracy() < 200.0f) {
            int i = this.f1936B + 1;
            this.f1936B = i;
            if (this.f1935A == null && i >= 2) {
                this.f1937C = true;
            }
            j = speed > 5.0f ? 10000L : 15000L;
        } else {
            if (!TextUtils.isEmpty(this.f1935A)) {
                this.f1937C = false;
                this.f1936B = 0;
            }
            if (speed > 5.0f) {
                j = 20000;
            }
        }
        long jM4727b = C1087j.m4727b() - this.f1943d;
        if (jM4727b > 30000) {
            return aMapLocation;
        }
        if (jM4727b >= j) {
            if (this.f1937C && m2931b(str)) {
                AMapLocation aMapLocationM7776clone = this.f1948i.m7776clone();
                aMapLocationM7776clone.setTrustedLevel(3);
                return aMapLocationM7776clone;
            }
            this.f1935A = null;
            this.f1936B = 0;
            synchronized (this.f1952p) {
                this.f1948i = null;
            }
            this.f1949m = 0L;
            this.f1950n = 0.0f;
            return aMapLocation;
        }
        if (this.f1935A == null && this.f1936B >= 2) {
            this.f1935A = str;
        }
        AMapLocation aMapLocationM7776clone2 = this.f1948i.m7776clone();
        aMapLocationM7776clone2.setTrustedLevel(2);
        return aMapLocationM7776clone2;
    }

    /* JADX INFO: renamed from: b */
    private boolean m2931b(String str) {
        try {
            ArrayList<String> arrayListM4730b = C1087j.m4730b(str);
            ArrayList<String> arrayListM4730b2 = C1087j.m4730b(this.f1935A);
            if (arrayListM4730b.size() < 8 || arrayListM4730b2.size() < 8) {
                return false;
            }
            return C1087j.m4719a(this.f1935A, str);
        } catch (Throwable unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: c */
    public final boolean m2943c() {
        return C1087j.m4727b() - this.f1943d <= 2800;
    }
}
