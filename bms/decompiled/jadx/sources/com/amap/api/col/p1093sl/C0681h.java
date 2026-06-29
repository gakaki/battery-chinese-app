package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;
import android.location.GnssStatus;
import android.location.GpsSatellite;
import android.location.GpsStatus;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Build;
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
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.WebAppActivity;
import io.dcloud.feature.weex_amap.adapter.Constant;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.h */
/* JADX INFO: compiled from: GpsLocation.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0681h {

    /* JADX INFO: renamed from: j */
    static AMapLocation f1176j = null;

    /* JADX INFO: renamed from: k */
    static long f1177k = 0;

    /* JADX INFO: renamed from: l */
    static Object f1178l = new Object();

    /* JADX INFO: renamed from: q */
    static long f1179q = 0;

    /* JADX INFO: renamed from: t */
    static boolean f1180t = false;

    /* JADX INFO: renamed from: u */
    static boolean f1181u = false;

    /* JADX INFO: renamed from: y */
    public static volatile AMapLocation f1182y;

    /* JADX INFO: renamed from: F */
    private GnssStatus.Callback f1188F;

    /* JADX INFO: renamed from: a */
    Handler f1193a;

    /* JADX INFO: renamed from: b */
    LocationManager f1194b;

    /* JADX INFO: renamed from: c */
    AMapLocationClientOption f1195c;

    /* JADX INFO: renamed from: f */
    C1055a f1198f;

    /* JADX INFO: renamed from: z */
    private Context f1211z;

    /* JADX INFO: renamed from: A */
    private long f1183A = 0;

    /* JADX INFO: renamed from: d */
    long f1196d = 0;

    /* JADX INFO: renamed from: e */
    boolean f1197e = false;

    /* JADX INFO: renamed from: B */
    private int f1184B = 0;

    /* JADX INFO: renamed from: g */
    int f1199g = 240;

    /* JADX INFO: renamed from: h */
    int f1200h = 80;

    /* JADX INFO: renamed from: i */
    AMapLocation f1201i = null;

    /* JADX INFO: renamed from: m */
    long f1202m = 0;

    /* JADX INFO: renamed from: n */
    float f1203n = 0.0f;

    /* JADX INFO: renamed from: o */
    Object f1204o = new Object();

    /* JADX INFO: renamed from: p */
    Object f1205p = new Object();

    /* JADX INFO: renamed from: C */
    private int f1185C = 0;

    /* JADX INFO: renamed from: D */
    private GpsStatus f1186D = null;

    /* JADX INFO: renamed from: E */
    private GpsStatus.Listener f1187E = null;

    /* JADX INFO: renamed from: r */
    AMapLocationClientOption.GeoLanguage f1206r = AMapLocationClientOption.GeoLanguage.DEFAULT;

    /* JADX INFO: renamed from: s */
    boolean f1207s = true;

    /* JADX INFO: renamed from: v */
    long f1208v = 0;

    /* JADX INFO: renamed from: w */
    int f1209w = 0;

    /* JADX INFO: renamed from: x */
    LocationListener f1210x = null;

    /* JADX INFO: renamed from: G */
    private String f1189G = null;

    /* JADX INFO: renamed from: H */
    private boolean f1190H = false;

    /* JADX INFO: renamed from: I */
    private int f1191I = 0;

    /* JADX INFO: renamed from: J */
    private boolean f1192J = false;

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m2188a(int i) {
        if (i == 0) {
            try {
                this.f1196d = 0L;
                this.f1185C = 0;
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: c */
    public final void m2227c() {
        this.f1209w = 0;
    }

    /* JADX INFO: renamed from: e */
    public final int m2229e() {
        return this.f1185C;
    }

    public C0681h(Context context, Handler handler) {
        this.f1198f = null;
        this.f1211z = context;
        this.f1193a = handler;
        try {
            this.f1194b = (LocationManager) context.getSystemService("location");
        } catch (Throwable th) {
            C1079b.m4607a(th, "GpsLocation", "<init>");
        }
        this.f1198f = new C1055a();
    }

    /* JADX INFO: renamed from: a */
    public final void m2224a(AMapLocationClientOption aMapLocationClientOption) {
        this.f1195c = aMapLocationClientOption;
        if (aMapLocationClientOption == null) {
            this.f1195c = new AMapLocationClientOption();
        }
        try {
            f1179q = C1086i.m4689a(this.f1211z, "pref", "lagt", f1179q);
        } catch (Throwable unused) {
        }
        m2213i();
    }

    /* JADX INFO: renamed from: b */
    public final void m2225b(AMapLocationClientOption aMapLocationClientOption) {
        Handler handler;
        if (aMapLocationClientOption == null) {
            aMapLocationClientOption = new AMapLocationClientOption();
        }
        this.f1195c = aMapLocationClientOption;
        if (aMapLocationClientOption.getLocationMode() != AMapLocationClientOption.AMapLocationMode.Device_Sensors && (handler = this.f1193a) != null) {
            handler.removeMessages(8);
        }
        if (this.f1206r != this.f1195c.getGeoLanguage()) {
            synchronized (this.f1204o) {
                f1182y = null;
            }
        }
        this.f1206r = this.f1195c.getGeoLanguage();
    }

    /* JADX INFO: renamed from: a */
    public final void m2222a() {
        LocationManager locationManager = this.f1194b;
        if (locationManager == null) {
            return;
        }
        try {
            LocationListener locationListener = this.f1210x;
            if (locationListener != null) {
                locationManager.removeUpdates(locationListener);
                ((a) this.f1210x).m2231a();
                this.f1210x = null;
            }
        } catch (Throwable unused) {
        }
        try {
            GpsStatus.Listener listener = this.f1187E;
            if (listener != null) {
                this.f1194b.removeGpsStatusListener(listener);
            }
        } catch (Throwable unused2) {
        }
        try {
            GnssStatus.Callback callback = this.f1188F;
            if (callback != null) {
                this.f1194b.unregisterGnssStatusCallback(callback);
            }
        } catch (Throwable unused3) {
        }
        try {
            Handler handler = this.f1193a;
            if (handler != null) {
                handler.removeMessages(8);
            }
        } catch (Throwable unused4) {
        }
        this.f1185C = 0;
        this.f1183A = 0L;
        this.f1208v = 0L;
        this.f1196d = 0L;
        this.f1184B = 0;
        this.f1209w = 0;
        this.f1198f.m4285a();
        this.f1201i = null;
        this.f1202m = 0L;
        this.f1203n = 0.0f;
        this.f1189G = null;
        this.f1192J = false;
    }

    /* JADX INFO: renamed from: i */
    private void m2213i() {
        if (this.f1194b == null) {
            return;
        }
        try {
            m2218n();
            this.f1207s = true;
            Looper looperMyLooper = Looper.myLooper();
            if (looperMyLooper == null) {
                looperMyLooper = this.f1211z.getMainLooper();
            }
            Looper looper = looperMyLooper;
            this.f1183A = C1087j.m4727b();
            if (m2200a(this.f1194b)) {
                try {
                    if (C1087j.m4706a() - f1179q >= 259200000) {
                        if (C1087j.m4739c(this.f1211z, "WYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19MT0NBVElPTl9FWFRSQV9DT01NQU5EUw==")) {
                            this.f1194b.sendExtraCommand(GeocodeSearch.GPS, "force_xtra_injection", null);
                            f1179q = C1087j.m4706a();
                            SharedPreferences.Editor editorM4690a = C1086i.m4690a(this.f1211z, "pref");
                            C1086i.m4696a(editorM4690a, "lagt", f1179q);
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
                if (this.f1210x == null) {
                    this.f1210x = new a(this);
                }
                if (this.f1195c.getLocationMode().equals(AMapLocationClientOption.AMapLocationMode.Device_Sensors) && this.f1195c.getDeviceModeDistanceFilter() > 0.0f) {
                    this.f1194b.requestLocationUpdates(GeocodeSearch.GPS, this.f1195c.getInterval(), this.f1195c.getDeviceModeDistanceFilter(), this.f1210x, looper);
                } else {
                    this.f1194b.requestLocationUpdates(GeocodeSearch.GPS, 900L, 0.0f, this.f1210x, looper);
                }
                if (Build.VERSION.SDK_INT >= 24) {
                    GnssStatus.Callback callback = new GnssStatus.Callback() { // from class: com.amap.api.col.3sl.h.1
                        @Override // android.location.GnssStatus.Callback
                        public final void onStarted() {
                            C0681h.m2214j();
                        }

                        @Override // android.location.GnssStatus.Callback
                        public final void onStopped() {
                            C0681h.this.m2215k();
                        }

                        @Override // android.location.GnssStatus.Callback
                        public final void onFirstFix(int i) {
                            C0681h.m2216l();
                        }

                        @Override // android.location.GnssStatus.Callback
                        public final void onSatelliteStatusChanged(GnssStatus gnssStatus) {
                            C0681h.this.m2190a(gnssStatus);
                        }
                    };
                    this.f1188F = callback;
                    this.f1194b.registerGnssStatusCallback(callback);
                } else {
                    GpsStatus.Listener listener = new GpsStatus.Listener() { // from class: com.amap.api.col.3sl.h.2
                        @Override // android.location.GpsStatus.Listener
                        public final void onGpsStatusChanged(int i) {
                            try {
                                if (C0681h.this.f1194b == null) {
                                    return;
                                }
                                C0681h c0681h = C0681h.this;
                                c0681h.f1186D = c0681h.f1194b.getGpsStatus(C0681h.this.f1186D);
                                if (i == 1) {
                                    C0681h.m2214j();
                                    return;
                                }
                                if (i == 2) {
                                    C0681h.this.m2215k();
                                } else if (i == 3) {
                                    C0681h.m2216l();
                                } else {
                                    if (i != 4) {
                                        return;
                                    }
                                    C0681h.this.m2217m();
                                }
                            } catch (Throwable th2) {
                                new StringBuilder("GpsLocation | onGpsStatusChanged error: ").append(th2.getMessage());
                                C1081d.m4625a();
                                C1079b.m4607a(th2, "GpsLocation", "onGpsStatusChanged");
                            }
                        }
                    };
                    this.f1187E = listener;
                    this.f1194b.addGpsStatusListener(listener);
                    C1081d.m4625a();
                }
                m2189a(8, 14, "no enough satellites#1401", this.f1195c.getHttpTimeOut());
                return;
            }
            C1081d.m4625a();
            m2189a(8, 14, "no gps provider#1402", 0L);
        } catch (SecurityException e) {
            C1081d.m4625a();
            this.f1207s = false;
            C1085h.m4675a((String) null, 2121);
            m2189a(2, 12, e.getMessage() + "#1201", 0L);
        } catch (Throwable th2) {
            new StringBuilder("GpsLocation | requestLocationUpdates error: ").append(th2.getMessage());
            C1081d.m4625a();
            C1079b.m4607a(th2, "GpsLocation", "requestLocationUpdates part2");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: j */
    public static void m2214j() {
        C1081d.m4625a();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: k */
    public void m2215k() {
        C1081d.m4625a();
        this.f1185C = 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: l */
    public static void m2216l() {
        C1081d.m4625a();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: m */
    public void m2217m() {
        Iterable<GpsSatellite> satellites;
        int i = 0;
        try {
            GpsStatus gpsStatus = this.f1186D;
            if (gpsStatus != null && (satellites = gpsStatus.getSatellites()) != null) {
                Iterator<GpsSatellite> it = satellites.iterator();
                int maxSatellites = this.f1186D.getMaxSatellites();
                while (it.hasNext() && i < maxSatellites) {
                    if (it.next().usedInFix()) {
                        i++;
                    }
                }
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "GpsLocation", "GPS_EVENT_SATELLITE_STATUS");
        }
        this.f1185C = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m2190a(GnssStatus gnssStatus) {
        int i = 0;
        if (gnssStatus != null) {
            try {
                if (Build.VERSION.SDK_INT >= 24) {
                    int satelliteCount = gnssStatus.getSatelliteCount();
                    int i2 = 0;
                    while (i < satelliteCount) {
                        try {
                            if (gnssStatus.usedInFix(i)) {
                                i2++;
                            }
                            i++;
                        } catch (Throwable th) {
                            th = th;
                            i = i2;
                            C1079b.m4607a(th, "GpsLocation_Gnss", "GPS_EVENT_SATELLITE_STATUS");
                            this.f1185C = i;
                        }
                    }
                    i = i2;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        }
        this.f1185C = i;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2200a(LocationManager locationManager) {
        try {
            if (f1180t) {
                return f1181u;
            }
            List<String> allProviders = locationManager.getAllProviders();
            if (allProviders == null || allProviders.size() <= 0) {
                f1181u = false;
            } else {
                f1181u = allProviders.contains(GeocodeSearch.GPS);
            }
            f1180t = true;
            return f1181u;
        } catch (Throwable th) {
            new StringBuilder("GpsLocation | hasProvider error: ").append(th.getMessage());
            C1081d.m4625a();
            return f1181u;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2189a(int i, int i2, String str, long j) {
        try {
            if (this.f1193a == null || this.f1195c.getLocationMode() != AMapLocationClientOption.AMapLocationMode.Device_Sensors) {
                return;
            }
            Message messageObtain = Message.obtain();
            AMapLocation aMapLocation = new AMapLocation("");
            aMapLocation.setProvider(GeocodeSearch.GPS);
            aMapLocation.setErrorCode(i2);
            aMapLocation.setLocationDetail(str);
            aMapLocation.setLocationType(1);
            messageObtain.obj = aMapLocation;
            messageObtain.what = i;
            this.f1193a.sendMessageDelayed(messageObtain, j);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m2191a(Location location) {
        Handler handler = this.f1193a;
        if (handler != null) {
            handler.removeMessages(8);
        }
        if (location == null) {
            return;
        }
        try {
            AMapLocation aMapLocation = new AMapLocation(location);
            if (C1087j.m4716a(aMapLocation)) {
                aMapLocation.setProvider(GeocodeSearch.GPS);
                aMapLocation.setLocationType(1);
                if (!this.f1197e && C1087j.m4716a(aMapLocation)) {
                    C1085h.m4666a(this.f1211z, C1087j.m4727b() - this.f1183A, C1079b.m4608a(aMapLocation.getLatitude(), aMapLocation.getLongitude()));
                    this.f1197e = true;
                }
                if (C1087j.m4715a(aMapLocation, this.f1185C)) {
                    aMapLocation.setMock(true);
                    aMapLocation.setTrustedLevel(4);
                    if (!this.f1195c.isMockEnable()) {
                        int i = this.f1209w;
                        if (i <= 3) {
                            this.f1209w = i + 1;
                            return;
                        }
                        C1085h.m4675a((String) null, 2152);
                        aMapLocation.setErrorCode(15);
                        aMapLocation.setLocationDetail("GpsLocation has been mocked!#1501");
                        aMapLocation.setLatitude(0.0d);
                        aMapLocation.setLongitude(0.0d);
                        aMapLocation.setAltitude(0.0d);
                        aMapLocation.setSpeed(0.0f);
                        aMapLocation.setAccuracy(0.0f);
                        aMapLocation.setBearing(0.0f);
                        aMapLocation.setExtras(null);
                        m2205c(aMapLocation);
                        return;
                    }
                } else {
                    this.f1209w = 0;
                }
                aMapLocation.setSatellites(this.f1185C);
                m2207e(aMapLocation);
                m2208f(aMapLocation);
                m2212h(aMapLocation);
                AMapLocation aMapLocationM2209g = m2209g(aMapLocation);
                m2197a(aMapLocationM2209g);
                m2202b(aMapLocationM2209g);
                synchronized (this.f1204o) {
                    m2198a(aMapLocationM2209g, f1182y);
                }
                try {
                    if (C1087j.m4716a(aMapLocationM2209g)) {
                        if (this.f1201i != null) {
                            this.f1202m = location.getTime() - this.f1201i.getTime();
                            this.f1203n = C1087j.m4702a(this.f1201i, aMapLocationM2209g);
                        }
                        synchronized (this.f1205p) {
                            this.f1201i = aMapLocationM2209g.m7776clone();
                        }
                        this.f1189G = null;
                        this.f1190H = false;
                        this.f1191I = 0;
                    }
                } catch (Throwable th) {
                    C1079b.m4607a(th, "GpsLocation", "onLocationChangedLast");
                }
                m2205c(aMapLocationM2209g);
            }
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "GpsLocation", "onLocationChanged");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m2199a(String str) {
        try {
            if (GeocodeSearch.GPS.equalsIgnoreCase(str)) {
                this.f1196d = 0L;
                this.f1185C = 0;
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.h$a */
    /* JADX INFO: compiled from: GpsLocation.java */
    static class a implements LocationListener {

        /* JADX INFO: renamed from: a */
        private C0681h f1214a;

        /* JADX INFO: renamed from: a */
        final void m2231a() {
            this.f1214a = null;
        }

        @Override // android.location.LocationListener
        public final void onProviderEnabled(String str) {
        }

        a(C0681h c0681h) {
            this.f1214a = c0681h;
        }

        @Override // android.location.LocationListener
        public final void onLocationChanged(Location location) {
            try {
                new StringBuilder("tid=").append(Thread.currentThread().getId());
                C1081d.m4625a();
                C0681h c0681h = this.f1214a;
                if (c0681h != null) {
                    c0681h.m2191a(location);
                }
            } catch (Throwable unused) {
            }
        }

        @Override // android.location.LocationListener
        public final void onProviderDisabled(String str) {
            try {
                C0681h c0681h = this.f1214a;
                if (c0681h != null) {
                    c0681h.m2199a(str);
                }
            } catch (Throwable unused) {
            }
        }

        @Override // android.location.LocationListener
        public final void onStatusChanged(String str, int i, Bundle bundle) {
            try {
                C0681h c0681h = this.f1214a;
                if (c0681h != null) {
                    c0681h.m2188a(i);
                }
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2197a(AMapLocation aMapLocation) {
        if (C1087j.m4716a(aMapLocation)) {
            this.f1196d = C1087j.m4727b();
            synchronized (f1178l) {
                f1177k = C1087j.m4727b();
                f1176j = aMapLocation.m7776clone();
            }
            this.f1184B++;
        }
    }

    /* JADX INFO: renamed from: b */
    private void m2202b(AMapLocation aMapLocation) {
        if (C1087j.m4716a(aMapLocation) && this.f1193a != null) {
            long jM4727b = C1087j.m4727b();
            if (this.f1195c.getInterval() <= 8000 || jM4727b - this.f1208v > this.f1195c.getInterval() - 8000) {
                Bundle bundle = new Bundle();
                bundle.putDouble("lat", aMapLocation.getLatitude());
                bundle.putDouble("lon", aMapLocation.getLongitude());
                bundle.putFloat(Constant.Name.RADIUS, aMapLocation.getAccuracy());
                bundle.putLong(Constants.Value.TIME, aMapLocation.getTime());
                Message messageObtain = Message.obtain();
                messageObtain.setData(bundle);
                messageObtain.what = 5;
                synchronized (this.f1204o) {
                    if (f1182y == null || C1087j.m4702a(aMapLocation, f1182y) > this.f1200h) {
                        this.f1193a.sendMessage(messageObtain);
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: c */
    private void m2205c(AMapLocation aMapLocation) {
        if (aMapLocation.getErrorCode() != 15 || AMapLocationClientOption.AMapLocationMode.Device_Sensors.equals(this.f1195c.getLocationMode())) {
            if (this.f1195c.getLocationMode().equals(AMapLocationClientOption.AMapLocationMode.Device_Sensors) && this.f1195c.getDeviceModeDistanceFilter() > 0.0f) {
                m2206d(aMapLocation);
            } else if (C1087j.m4727b() - this.f1208v >= this.f1195c.getInterval() - 200) {
                this.f1208v = C1087j.m4727b();
                m2206d(aMapLocation);
            }
        }
    }

    /* JADX INFO: renamed from: d */
    private void m2206d(AMapLocation aMapLocation) {
        if (this.f1193a != null) {
            Message messageObtain = Message.obtain();
            messageObtain.obj = aMapLocation;
            messageObtain.what = 2;
            this.f1193a.sendMessage(messageObtain);
        }
    }

    /* JADX INFO: renamed from: b */
    public final boolean m2226b() {
        return C1087j.m4727b() - this.f1196d <= 2800;
    }

    /* JADX INFO: renamed from: e */
    private void m2207e(AMapLocation aMapLocation) {
        try {
            if (C1079b.m4608a(aMapLocation.getLatitude(), aMapLocation.getLongitude()) && this.f1195c.isOffset()) {
                DPoint dPointM4633a = C1082e.m4633a(this.f1211z, new DPoint(aMapLocation.getLatitude(), aMapLocation.getLongitude()));
                aMapLocation.setLatitude(dPointM4633a.getLatitude());
                aMapLocation.setLongitude(dPointM4633a.getLongitude());
                aMapLocation.setOffset(this.f1195c.isOffset());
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
    private void m2208f(AMapLocation aMapLocation) {
        try {
            int i = this.f1185C;
            if (i >= 4) {
                aMapLocation.setGpsAccuracyStatus(1);
            } else if (i == 0) {
                aMapLocation.setGpsAccuracyStatus(-1);
            } else {
                aMapLocation.setGpsAccuracyStatus(0);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: g */
    private AMapLocation m2209g(AMapLocation aMapLocation) {
        if (!C1087j.m4716a(aMapLocation) || this.f1184B < 3) {
            return aMapLocation;
        }
        if (aMapLocation.getAccuracy() < 0.0f || aMapLocation.getAccuracy() == Float.MAX_VALUE) {
            aMapLocation.setAccuracy(0.0f);
        }
        if (aMapLocation.getSpeed() < 0.0f || aMapLocation.getSpeed() == Float.MAX_VALUE) {
            aMapLocation.setSpeed(0.0f);
        }
        return this.f1198f.m4283a(aMapLocation);
    }

    /* JADX INFO: renamed from: a */
    public final void m2223a(Bundle bundle) {
        if (bundle != null) {
            try {
                bundle.setClassLoader(AMapLocation.class.getClassLoader());
                this.f1199g = bundle.getInt("I_MAX_GEO_DIS");
                this.f1200h = bundle.getInt("I_MIN_GEO_DIS");
                AMapLocation aMapLocation = (AMapLocation) bundle.getParcelable("loc");
                if (TextUtils.isEmpty(aMapLocation.getAdCode())) {
                    return;
                }
                synchronized (this.f1204o) {
                    f1182y = aMapLocation;
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "GpsLocation", "setLastGeoLocation");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2198a(AMapLocation aMapLocation, AMapLocation aMapLocation2) {
        if (aMapLocation2 == null || !this.f1195c.isNeedAddress() || C1087j.m4702a(aMapLocation, aMapLocation2) >= this.f1199g) {
            return;
        }
        C1079b.m4601a(aMapLocation, aMapLocation2);
    }

    /* JADX WARN: Removed duplicated region for block: B:48:0x0098  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final AMapLocation m2221a(AMapLocation aMapLocation, String str) {
        long j;
        if (this.f1201i == null) {
            return aMapLocation;
        }
        if ((!this.f1195c.isMockEnable() && this.f1201i.isMock()) || !C1087j.m4716a(this.f1201i)) {
            return aMapLocation;
        }
        AMapLocation aMapLocationM2220p = m2220p();
        if (aMapLocationM2220p != null && C1087j.m4716a(aMapLocationM2220p)) {
            aMapLocationM2220p.setTrustedLevel(2);
            return aMapLocationM2220p;
        }
        float speed = this.f1201i.getSpeed();
        if (speed == 0.0f) {
            long j2 = this.f1202m;
            if (j2 > 0 && j2 < 8) {
                float f = this.f1203n;
                if (f > 0.0f) {
                    speed = f / j2;
                }
            }
        }
        if (aMapLocation == null || !C1087j.m4716a(aMapLocation)) {
            j = 30000;
        } else if (aMapLocation.getAccuracy() < 200.0f) {
            int i = this.f1191I + 1;
            this.f1191I = i;
            if (this.f1189G == null && i >= 2) {
                this.f1190H = true;
            }
            j = speed > 5.0f ? 10000L : 15000L;
        } else {
            if (!TextUtils.isEmpty(this.f1189G)) {
                this.f1190H = false;
                this.f1191I = 0;
            }
            if (speed > 5.0f) {
                j = 20000;
            }
        }
        long jM4727b = C1087j.m4727b() - this.f1196d;
        if (jM4727b > 30000) {
            return aMapLocation;
        }
        if (jM4727b >= j) {
            if (this.f1190H && m2203b(str)) {
                AMapLocation aMapLocationM7776clone = this.f1201i.m7776clone();
                aMapLocationM7776clone.setTrustedLevel(3);
                return aMapLocationM7776clone;
            }
            this.f1189G = null;
            this.f1191I = 0;
            synchronized (this.f1205p) {
                this.f1201i = null;
            }
            this.f1202m = 0L;
            this.f1203n = 0.0f;
            return aMapLocation;
        }
        if (this.f1189G == null && this.f1191I >= 2) {
            this.f1189G = str;
        }
        AMapLocation aMapLocationM7776clone2 = this.f1201i.m7776clone();
        aMapLocationM7776clone2.setTrustedLevel(2);
        return aMapLocationM7776clone2;
    }

    /* JADX INFO: renamed from: b */
    private boolean m2203b(String str) {
        try {
            ArrayList<String> arrayListM4730b = C1087j.m4730b(str);
            ArrayList<String> arrayListM4730b2 = C1087j.m4730b(this.f1189G);
            if (arrayListM4730b.size() < 8 || arrayListM4730b2.size() < 8) {
                return false;
            }
            return C1087j.m4719a(this.f1189G, str);
        } catch (Throwable unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: d */
    public final int m2228d() {
        LocationManager locationManager = this.f1194b;
        if (locationManager == null || !m2200a(locationManager)) {
            return 1;
        }
        int i = Settings.Secure.getInt(this.f1211z.getContentResolver(), "location_mode", 0);
        if (i == 0) {
            return 2;
        }
        if (i == 2) {
            return 3;
        }
        return !this.f1207s ? 4 : 0;
    }

    /* JADX INFO: renamed from: n */
    private void m2218n() {
        if (C1087j.m4727b() - f1177k > WebAppActivity.SPLASH_SECOND || !C1087j.m4716a(f1176j)) {
            return;
        }
        if (this.f1195c.isMockEnable() || !f1176j.isMock()) {
            this.f1196d = C1087j.m4727b();
            m2205c(f1176j);
        }
    }

    /* JADX INFO: renamed from: o */
    private static boolean m2219o() {
        try {
            return ((Boolean) C1083f.m4652a(C0729iu.m2670c("KY29tLmFtYXAuYXBpLm5hdmkuQU1hcE5hdmk="), C0729iu.m2670c("UaXNOYXZpU3RhcnRlZA=="), (Object[]) null, (Class<?>[]) null)).booleanValue();
        } catch (Throwable unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: p */
    private AMapLocation m2220p() {
        float f;
        float f2;
        try {
            if (C1087j.m4716a(this.f1201i) && C1078a.m4589k() && m2219o()) {
                JSONObject jSONObject = new JSONObject((String) C1083f.m4652a(C0729iu.m2670c("KY29tLmFtYXAuYXBpLm5hdmkuQU1hcE5hdmk="), C0729iu.m2670c("UZ2V0TmF2aUxvY2F0aW9u"), (Object[]) null, (Class<?>[]) null));
                long jOptLong = jSONObject.optLong(Constants.Value.TIME);
                if (!this.f1192J) {
                    this.f1192J = true;
                    C1085h.m4676a("useNaviLoc", "use NaviLoc");
                }
                if (C1087j.m4706a() - jOptLong <= 5500) {
                    double dOptDouble = jSONObject.optDouble("lat", 0.0d);
                    double dOptDouble2 = jSONObject.optDouble("lng", 0.0d);
                    float f3 = 0.0f;
                    try {
                        f = Float.parseFloat(jSONObject.optString("accuracy", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT));
                    } catch (NumberFormatException unused) {
                        f = 0.0f;
                    }
                    double dOptDouble3 = jSONObject.optDouble("altitude", 0.0d);
                    try {
                        f2 = Float.parseFloat(jSONObject.optString("bearing", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT));
                    } catch (NumberFormatException unused2) {
                        f2 = 0.0f;
                    }
                    try {
                        f3 = (Float.parseFloat(jSONObject.optString("speed", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT)) * 10.0f) / 36.0f;
                    } catch (NumberFormatException unused3) {
                    }
                    AMapLocation aMapLocation = new AMapLocation("lbs");
                    aMapLocation.setLocationType(9);
                    aMapLocation.setLatitude(dOptDouble);
                    aMapLocation.setLongitude(dOptDouble2);
                    aMapLocation.setAccuracy(f);
                    aMapLocation.setAltitude(dOptDouble3);
                    aMapLocation.setBearing(f2);
                    aMapLocation.setSpeed(f3);
                    aMapLocation.setTime(jOptLong);
                    aMapLocation.setCoordType(AMapLocation.COORD_TYPE_GCJ02);
                    if (C1087j.m4702a(aMapLocation, this.f1201i) <= 300.0f) {
                        synchronized (this.f1205p) {
                            this.f1201i.setLongitude(dOptDouble2);
                            this.f1201i.setLatitude(dOptDouble);
                            this.f1201i.setAccuracy(f);
                            this.f1201i.setBearing(f2);
                            this.f1201i.setSpeed(f3);
                            this.f1201i.setTime(jOptLong);
                            this.f1201i.setCoordType(AMapLocation.COORD_TYPE_GCJ02);
                        }
                        return aMapLocation;
                    }
                }
            }
        } catch (Throwable unused4) {
        }
        return null;
    }

    /* JADX INFO: renamed from: f */
    public final boolean m2230f() {
        AMapLocationClientOption aMapLocationClientOption = this.f1195c;
        return (aMapLocationClientOption == null || aMapLocationClientOption.isOnceLocation() || C1087j.m4727b() - this.f1196d <= 300000) ? false : true;
    }

    /* JADX INFO: renamed from: h */
    private static void m2212h(AMapLocation aMapLocation) {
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
