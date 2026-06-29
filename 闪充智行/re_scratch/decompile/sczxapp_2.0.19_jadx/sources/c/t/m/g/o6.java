package c.t.m.g;

import android.location.GnssMeasurementsEvent;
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
import android.text.format.DateFormat;
import androidx.core.graphics.ColorKt$$ExternalSyntheticApiModelOutline0;
import c.t.m.g.f7;
import c.t.m.g.p6;
import c.t.m.g.v0;
import com.taobao.weex.el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import com.tencent.map.geolocation.TencentLocation;
import com.tencent.map.geolocation.TencentLocationManagerOptions;
import com.tencent.tencentmap.lbssdk.officialservice.TxGposListener;
import io.dcloud.common.util.TestUtil;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public final class o6 implements LocationListener, TxGposListener {
    public static boolean L;
    public static Location M;
    public static Location N;
    public a B;
    public LocationManager C;
    public volatile Location D;
    public b F;
    public v6 G;
    public Handler H;
    public final v5 a;
    public final w5 b;
    public volatile GpsStatus d;
    public volatile Object e;
    public volatile Location f;
    public long h;
    public volatile boolean r;
    public long u;
    public long v;
    public long w;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public AtomicInteger f153c = new AtomicInteger(1024);
    public volatile long i = 0;
    public volatile long j = 0;
    public volatile long k = 0;
    public long l = 1000;
    public boolean m = false;
    public boolean n = false;
    public AtomicInteger o = new AtomicInteger(0);
    public AtomicInteger p = new AtomicInteger(0);
    public ArrayList<Float> q = new ArrayList<>();
    public volatile boolean s = true;
    public int x = 0;
    public boolean y = false;
    public long A = -1;
    public final ConcurrentHashMap<Integer, Integer> I = new ConcurrentHashMap<>();
    public long J = 0;
    public final double[] K = new double[2];
    public Location g = new Location("gps");
    public g6 z = g6.a();
    public o6 t = this;
    public v0 E = new v0();

    /* JADX INFO: compiled from: TML */
    public class a extends Handler {
        public a(Looper looper) {
            super(looper);
        }

        public final void a(Message message) {
            long j;
            boolean z;
            Integer num = (Integer) o6.this.I.get(Integer.valueOf(message.what));
            int i = message.what;
            if (i != 1101) {
                removeMessages(i);
                o6.this.I.put(Integer.valueOf(message.what), 0);
            } else {
                o6.this.I.put(Integer.valueOf(message.what), Integer.valueOf(num == null ? 0 : num.intValue() - 1));
            }
            int i2 = 10;
            switch (message.what) {
                case 1101:
                    Location location = (Location) message.obj;
                    int i3 = message.arg1;
                    if (location != null) {
                        boolean zB = o6.b(o6.this.a, location);
                        e6.a(16, zB);
                        boolean zA = m8.a(location);
                        if (zA && !zB) {
                            if (i3 == 1200) {
                                o6 o6Var = o6.this;
                                boolean zA2 = o6Var.a(location, o6Var.D);
                                o6.this.D = location;
                                j = 0;
                                o6.this.w = System.currentTimeMillis();
                                if (zA2) {
                                    if (f8.d()) {
                                        f8.c("TxGpsProvider", location.getLatitude() + "," + location.getLongitude() + ",isFilter=" + zA2);
                                    }
                                    if (f8.e()) {
                                        f8.d("G", String.format(Locale.ENGLISH, "l,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f,%s", Double.valueOf(location.getLatitude()), Double.valueOf(location.getLongitude()), Double.valueOf(location.getAltitude()), Float.valueOf(location.getAccuracy()), Float.valueOf(location.getBearing()), Float.valueOf(location.getSpeed()), "f"));
                                    }
                                }
                            } else {
                                j = 0;
                            }
                            Location location2 = new Location(location);
                            if (o6.this.h() && o6.this.G != null && i3 == 1200) {
                                o6.this.G.a(6002, 0, 0, location2);
                            }
                            if (i3 == 1201) {
                                o6.this.f = location;
                                o6.this.j = System.currentTimeMillis();
                                if (f8.d()) {
                                    f8.c("TxGpsProvider", "mLastRtkTime: " + o6.this.j);
                                }
                            } else {
                                n5.j().a(location);
                                o6.this.k = System.currentTimeMillis();
                                if (f8.d()) {
                                    f8.c("TxGpsProvider", "mLastGpsTime: " + o6.this.k);
                                }
                            }
                            long jCurrentTimeMillis = System.currentTimeMillis() - o6.this.j;
                            long jCurrentTimeMillis2 = System.currentTimeMillis() - o6.this.k;
                            if (f8.d()) {
                                f8.c("TxGpsProvider", "lastRtkElapse: " + jCurrentTimeMillis + ", lastGpsElapse: " + jCurrentTimeMillis2);
                            }
                            int i4 = (o6.L && w3.a(location.getLatitude(), location.getLongitude())) ? 1 : 0;
                            double[] dArr = new double[2];
                            Arrays.fill(dArr, 0.0d);
                            if (i4 != 0) {
                                m8.a(location, dArr);
                            } else {
                                dArr[0] = location.getLatitude();
                                dArr[1] = location.getLongitude();
                            }
                            if (i3 == 1201) {
                                z = true;
                                p5.j().a(TencentLocation.RTK_PROVIDER, o6.this.a(location), i4, dArr[0], dArr[1], location.getAltitude(), location.getAccuracy(), location.getBearing(), location.getSpeed(), location.getTime());
                            } else {
                                z = true;
                                if (i3 == 1200 && jCurrentTimeMillis > 1500) {
                                    p5.j().a("gnss", 0, i4, dArr[0], dArr[1], location.getAltitude(), location.getAccuracy(), location.getBearing(), location.getSpeed(), location.getTime());
                                }
                            }
                            if (o6.this.x != 20 || i3 != 1201) {
                                if ((o6.this.x == 21 || o6.this.x == 22 || o6.this.x == 31) && i3 == 1200) {
                                    if (o6.this.x == 22) {
                                        if (f8.d()) {
                                            f8.c("TxGpsProvider", "beidou only, Elapse:" + jCurrentTimeMillis);
                                        }
                                    } else if (jCurrentTimeMillis < 2500) {
                                        if (f8.d()) {
                                            f8.c("TxGpsProvider", "rtk valid, Elapse:" + jCurrentTimeMillis);
                                        }
                                    } else if (f8.d()) {
                                        f8.c("TxGpsProvider", "rtk invalid, Elapse:" + jCurrentTimeMillis);
                                    }
                                }
                                i2.a().a(new m2(location));
                                o6.this.b(location);
                                if (f8.d()) {
                                    f8.c("TxGpsProvider", "notifyListeners, location: " + location);
                                }
                                o6.this.m();
                                o6.this.f153c.set(o6.this.f153c.get() | 2);
                                if (o6.this.A == -1 || o6.this.A == j) {
                                    o6.this.a(z);
                                    o6.this.A = System.currentTimeMillis();
                                }
                            } else if (f8.d()) {
                                f8.c("TxGpsProvider", "gps first rtk return");
                            }
                        } else if (f8.e()) {
                            f8.d("G", "gl re:" + zA + ",mock:" + zB);
                        }
                    } else if (f8.e()) {
                        f8.d("G", "gl null");
                    }
                    break;
                case 1102:
                    o6.this.m();
                    if (f8.e()) {
                        f8.d("G", "vf:" + o6.this.o.get() + "," + o6.this.p.get());
                    }
                    if (System.currentTimeMillis() - o6.this.J > 10000) {
                        o6.this.J = System.currentTimeMillis();
                        if (f8.c()) {
                            b8.a("gps,vf," + o6.this.o.get() + "," + o6.this.p.get());
                        }
                    }
                    o6.this.i();
                    if ((o6.this.d != null || o6.this.e != null) && o6.this.q != null && o6.this.q.size() > 0) {
                        try {
                            o6 o6Var2 = o6.this;
                            o6Var2.s = o6Var2.z.a(o6.this.q, o6.this.o.get());
                            n5.j().a(o6.this.s);
                        } catch (Throwable th) {
                            if (f8.d()) {
                                f8.a("TxGpsProvider", "judgeIO Error!", th);
                            }
                        }
                    }
                    if (o6.this.s) {
                        if (o6.this.A == -1 || o6.this.A == 0) {
                            o6.this.a(true);
                        }
                        o6.this.A = System.currentTimeMillis();
                        o8.a().e = System.currentTimeMillis();
                    } else if (o6.this.A == -1 || (System.currentTimeMillis() - o6.this.A > 40000 && o6.this.A != 0)) {
                        o6.this.a(false);
                        o6.this.A = 0L;
                    }
                    try {
                        long jCurrentTimeMillis3 = System.currentTimeMillis();
                        long j2 = jCurrentTimeMillis3 - (o6.this.w != 0 ? o6.this.w : o6.this.u);
                        long j3 = jCurrentTimeMillis3 - o6.this.v;
                        if (o6.this.o.get() > 10 && o6.this.o.get() < 100 && j2 > 60000 && j3 > 180000 && TencentLocationManagerOptions.isForeground) {
                            if (f8.d()) {
                                f8.b("TxGpsProvider", "Visible num:" + o6.this.o.get() + ",usedNum:" + o6.this.p.get());
                            }
                            if (f8.e()) {
                                f8.d("G", "restart gps, " + j2 + "," + j3);
                            }
                            o6.this.l();
                            o6.this.k();
                            o6.this.v = System.currentTimeMillis();
                            if (f8.d()) {
                                f8.c("TxGpsProvider", "gps is restart");
                            }
                            break;
                        }
                    } catch (Throwable th2) {
                        if (f8.d()) {
                            f8.a("TxGpsProvider", "", th2);
                            return;
                        }
                        return;
                    }
                    break;
                case 1103:
                    if (f8.d()) {
                        f8.c("TxGpsProvider", "onProviderEnabled: gps is enabled");
                    }
                    o6.this.f153c.set(4);
                    o6.this.j();
                    break;
                case 1104:
                    if (f8.d()) {
                        f8.c("TxGpsProvider", "onProviderDisabled: gps is disabled");
                    }
                    o6.this.o.set(0);
                    o6.this.p.set(0);
                    o6.this.f153c.set(0);
                    o6.this.m = false;
                    o6.this.j();
                    break;
                case 1107:
                    try {
                        o6.this.F = o6.this.new b();
                        if (Boolean.parseBoolean(TencentLocationManagerOptions.getExtraDataForKey("disableNmeaListener"))) {
                            f8.c("TxGpsProvider", "disable nmea listener");
                        }
                        if (Boolean.parseBoolean(TencentLocationManagerOptions.getExtraDataForKey("disableStatusListener"))) {
                            f8.c("TxGpsProvider", "disable status listener");
                            i2 = 8;
                        }
                        if (f8.e()) {
                            f8.d("G", "startUp gpsExtraInfo, " + i2);
                        }
                        o6.this.E.a(i2, o6.this.F, o6.this.H.getLooper());
                        n5.j().e();
                    } catch (Throwable th3) {
                        if (f8.d()) {
                            f8.b("TxGpsProvider", th3.toString());
                            return;
                        }
                        return;
                    }
                    break;
                case 1108:
                    if (f8.d()) {
                        f8.c("TxGpsProvider", "shutdown gpsExtraInfoProvider");
                    }
                    try {
                        o6.this.E.e();
                        o6.this.F = null;
                        n5.j().a((Location) null);
                        n5.j().c();
                    } catch (Exception e) {
                        if (f8.d()) {
                            f8.a("TxGpsProvider", "", e);
                            return;
                        }
                        return;
                    }
                    break;
            }
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            if (message == null) {
                return;
            }
            try {
                a(message);
            } catch (Throwable th) {
                if (f8.d()) {
                    f8.a("TxGpsProvider", "handleMessage error.", th);
                }
            }
        }
    }

    static {
        new LinkedList();
        M = null;
        N = null;
    }

    public o6(v5 v5Var, boolean z) {
        this.a = v5Var;
        this.b = v5Var.a();
        this.C = v5Var.e();
        if (z) {
            if (f8.d()) {
                f8.c("TxGpsProvider", "init TxRtkProvider");
            }
            this.G = new v6();
        } else if (f8.d()) {
            f8.c("TxGpsProvider", "didn't init TxRtkProvider");
        }
    }

    @Override // android.location.LocationListener
    public void onLocationChanged(Location location) {
        try {
            if (location == null) {
                if (f8.d()) {
                    f8.c("TxGpsProvider", "location is null.");
                    return;
                }
                return;
            }
            if (f8.d()) {
                StringBuilder sb = new StringBuilder("onLocationChanged: ");
                sb.append((Object) DateFormat.format("yyyy-MM-dd kk:mm:ss", location.getTime()));
                sb.append(",");
                sb.append(location.getElapsedRealtimeNanos());
                sb.append(",");
                sb.append(location.getLatitude());
                sb.append(",");
                sb.append(location.getLongitude());
                sb.append(",");
                sb.append(location.getBearing());
                sb.append(",");
                sb.append(location.getSpeed());
                sb.append(",");
                sb.append(location.getAltitude());
                sb.append(",");
                sb.append(location.getAccuracy());
                f8.c("TxGpsProvider", sb.toString());
            }
            a(location, TestUtil.PointTime.AC_TYPE_1_2);
        } catch (Throwable unused) {
        }
    }

    @Override // android.location.LocationListener
    public void onProviderDisabled(String str) {
        if ("gps".equals(str)) {
            a(1104);
        }
    }

    @Override // android.location.LocationListener
    public void onProviderEnabled(String str) {
        if ("gps".equals(str)) {
            a(1103);
        }
    }

    @Override // android.location.LocationListener
    public void onStatusChanged(String str, int i, Bundle bundle) {
    }

    @Override // com.tencent.tencentmap.lbssdk.officialservice.TxGposListener
    public void onTxGposLocation(int[] iArr, double[] dArr, String str) {
        String str2;
        char c2;
        int i;
        if (iArr.length < 1 || dArr.length < 7) {
            if (f8.d()) {
                f8.b("TxGpsProvider", "onTxGposLocation length error!");
                return;
            }
            return;
        }
        if (iArr[0] <= 0) {
            if (f8.d()) {
                f8.b("TxGpsProvider", "rtk SOLQ_NONE");
                return;
            }
            return;
        }
        Location location = new Location("gps");
        location.setLatitude(dArr[0]);
        location.setLongitude(dArr[1]);
        location.setAltitude(dArr[2]);
        location.setAccuracy((float) dArr[3]);
        location.setBearing((float) dArr[4]);
        location.setSpeed((float) dArr[5]);
        location.setTime((long) dArr[6]);
        int i2 = this.x;
        if (i2 == 21 || i2 == 22) {
            str2 = TencentLocation.BEIDOU_PROVIDER;
        } else {
            str2 = TencentLocation.SINGLE_PROVIDER;
            if (i2 == 31 && ((i = iArr[0]) == 2 || i == 4 || i == 5)) {
                str2 = TencentLocation.RTK_PROVIDER;
            }
        }
        Bundle extras = location.getExtras();
        if (extras == null) {
            extras = new Bundle();
        }
        extras.putString("gnss_source", str2);
        extras.putString("rtk_stat", String.valueOf(iArr[0]));
        extras.putString("gga", str);
        location.setExtras(extras);
        if (f8.e()) {
            c2 = 0;
            f8.d("RTK", String.format(Locale.ENGLISH, "callback:%d,%.7f,%.7f,%.2f,%.2f,%.2f,%.2f,%d,%s,%d", Long.valueOf(location.getTime()), Double.valueOf(location.getLongitude()), Double.valueOf(location.getLatitude()), Double.valueOf(location.getAltitude()), Float.valueOf(location.getAccuracy()), Float.valueOf(location.getBearing()), Float.valueOf(location.getSpeed()), Integer.valueOf(iArr[0]), str2, Integer.valueOf(this.x)));
        } else {
            c2 = 0;
        }
        t5.j().a(location, iArr[c2]);
        a(location, 1201);
    }

    /* JADX INFO: compiled from: TML */
    public class b extends v0.g {
        public b() {
        }

        @Override // c.t.m.g.v0.g
        public void a(long j, String str) {
            super.a(j, str);
            o6.this.a(j, str);
        }

        @Override // c.t.m.g.v0.g
        public void b() {
            super.b();
            o6.this.a(2, (Object) null);
            if (f8.d()) {
                f8.c("TxGpsProvider", "onGnssStatusStopped");
            }
        }

        @Override // c.t.m.g.v0.g
        public void c(int i) {
            super.c(i);
            o6.this.a(3, (Object) null);
            if (f8.d()) {
                f8.c("TxGpsProvider", "onGnssStatusFirstFix");
            }
        }

        @Override // c.t.m.g.v0.g
        public void d(int i) {
            if (Build.VERSION.SDK_INT >= 24) {
                if (f8.d()) {
                    f8.b("TxGpsProvider", "SDK Version >= 24, gpsStatus disabled, use gnssStatus instead");
                }
            } else {
                o6.this.a(i, (Object) null);
                if (f8.d()) {
                    f8.c("TxGpsProvider", "onGpsStatusChanged: " + i);
                }
            }
        }

        @Override // c.t.m.g.v0.g
        public void a() {
            super.a();
            o6.this.a(1, (Object) null);
            if (f8.d()) {
                f8.c("TxGpsProvider", "onGnssStatusStarted");
            }
        }

        @Override // c.t.m.g.v0.g
        public void b(Object obj) {
            super.b(obj);
        }

        @Override // c.t.m.g.v0.g
        public void c(Object obj) {
            super.c(obj);
            o6.this.a(4, obj);
            if (f8.d()) {
                f8.c("TxGpsProvider", "onGnssSatelliteStatusChanged");
            }
        }

        @Override // c.t.m.g.v0.g
        public void b(int i) {
            super.b(i);
        }

        @Override // c.t.m.g.v0.g
        public void a(Object obj) {
            v6 v6Var;
            if (f8.d()) {
                f8.c("TxGpsProvider", "onGnssMeasurementsReceived");
            }
            o6.this.h = System.currentTimeMillis();
            super.a(obj);
            if (Build.VERSION.SDK_INT >= 24) {
                GnssMeasurementsEvent gnssMeasurementsEventM = e8$$ExternalSyntheticApiModelOutline3.m(obj);
                if (gnssMeasurementsEventM != null && gnssMeasurementsEventM.getClock() != null && gnssMeasurementsEventM.getMeasurements() != null) {
                    n5.j().a(gnssMeasurementsEventM);
                } else {
                    if (f8.d()) {
                        f8.b("TxGpsProvider", "eventArgs is null");
                        return;
                    }
                    return;
                }
            }
            if (!o6.this.h() || o6.this.G == null || (v6Var = o6.this.G) == null) {
                return;
            }
            v6Var.a(6001, 0, 0, obj);
        }

        @Override // c.t.m.g.v0.g
        public void a(int i) {
            if (f8.d()) {
                f8.c("TxGpsProvider", "onGnssMeasurementsStatusChanged: " + i);
            }
            super.a(i);
        }
    }

    public boolean h() {
        return this.y;
    }

    public final boolean i() {
        int i = this.o.get();
        int i2 = this.p.get();
        if (i > 0) {
            this.n = true;
        }
        if (i2 > 0) {
            this.m = true;
        }
        if (this.n && i <= 2) {
            return false;
        }
        if (this.m) {
            if (i2 >= 3 || i2 == 0) {
                return true;
            }
        } else if (i2 == 0) {
            return true;
        }
        return false;
    }

    public final void j() {
        i2.a().a(new l2(12002, this.f153c.get() == 4 ? 1 : this.f153c.get() == 0 ? 0 : -1));
    }

    public final void k() {
        try {
            if (Build.VERSION.SDK_INT >= 24) {
                this.C.requestLocationUpdates("gps", this.l, 0.0f, this, Looper.getMainLooper());
                if (f8.e()) {
                    f8.d("G", "request in thread[" + Thread.currentThread().getName() + Operators.ARRAY_END_STR);
                    return;
                }
                return;
            }
            LocationManager locationManager = this.C;
            long j = this.l;
            a aVar = this.B;
            locationManager.requestLocationUpdates("gps", j, 0.0f, this, aVar == null ? Looper.getMainLooper() : aVar.getLooper());
            if (f8.e()) {
                f8.d("G", "request in thread[" + Thread.currentThread().getName() + Operators.ARRAY_END_STR);
            }
        } catch (Throwable th) {
            a8.a = true;
            if (f8.e()) {
                f8.d("G", "request failed.");
            }
            if (f8.d()) {
                f8.a("TxGpsProvider", "startup: can not add location listener", th);
            }
        }
    }

    public final void l() {
        try {
            this.a.e().removeUpdates(this.t);
            if (f8.e()) {
                f8.d("G", "removeUpdate");
            }
        } catch (Exception unused) {
            if (f8.e()) {
                f8.d("G", "removeUpdate err");
            }
        }
    }

    public final void m() {
        Throwable th;
        int i;
        int i2;
        boolean zD;
        this.q.clear();
        int i3 = 0;
        try {
            c.t.m.g.b bVarA = c.t.m.g.b.a();
            long jCurrentTimeMillis = System.currentTimeMillis();
            try {
                if (Build.VERSION.SDK_INT >= 24) {
                    GnssStatus gnssStatusM186m = ColorKt$$ExternalSyntheticApiModelOutline0.m186m(this.e);
                    if (gnssStatusM186m != null) {
                        i = 0;
                        i2 = 0;
                        while (i3 < gnssStatusM186m.getSatelliteCount()) {
                            try {
                                try {
                                    this.q.add(Float.valueOf(gnssStatusM186m.getCn0DbHz(i3)));
                                    i++;
                                    if (gnssStatusM186m.usedInFix(i3)) {
                                        i2++;
                                    }
                                } catch (Throwable unused) {
                                }
                                i3++;
                            } catch (Throwable th2) {
                                th = th2;
                                try {
                                    if (f8.d()) {
                                        f8.a("TxGpsProvider", "update sate error.", th);
                                    }
                                    if (zD) {
                                        return;
                                    } else {
                                        return;
                                    }
                                } finally {
                                    this.o.set(i);
                                    this.p.set(i2);
                                    p5.j().a(i, i2);
                                    if (f8.d()) {
                                        f8.c("TxGpsProvider", "viewSate: " + i + ", usedSate: " + i2);
                                    }
                                }
                            }
                        }
                        i3 = i;
                    } else {
                        i2 = 0;
                    }
                    if (bVarA != null) {
                        bVarA.a(2, jCurrentTimeMillis, gnssStatusM186m);
                    }
                    t5.j().a(2, jCurrentTimeMillis, gnssStatusM186m);
                } else {
                    GpsStatus gpsStatus = this.d;
                    Iterator<GpsSatellite> it = gpsStatus == null ? null : gpsStatus.getSatellites().iterator();
                    i2 = 0;
                    if (it != null) {
                        while (it.hasNext()) {
                            GpsSatellite next = it.next();
                            i3++;
                            this.q.add(Float.valueOf(next.getSnr()));
                            if (next.usedInFix()) {
                                i2++;
                            }
                        }
                    }
                    if (bVarA != null) {
                        bVarA.a(1, jCurrentTimeMillis, gpsStatus);
                    }
                    t5.j().a(1, jCurrentTimeMillis, gpsStatus);
                }
                this.o.set(i3);
                this.p.set(i2);
                p5.j().a(i3, i2);
                if (f8.d()) {
                    f8.c("TxGpsProvider", "viewSate: " + i3 + ", usedSate: " + i2);
                }
            } catch (Throwable th3) {
                i = 0;
                th = th3;
            }
        } catch (Throwable th4) {
            th = th4;
            i = 0;
            i2 = 0;
        }
    }

    public int e() {
        return this.o.get();
    }

    public boolean f() {
        return System.currentTimeMillis() - this.i < 20000;
    }

    public boolean g() {
        try {
            return this.a.e().isProviderEnabled("gps");
        } catch (Throwable unused) {
            return false;
        }
    }

    public final void d(boolean z) {
        v6 v6Var;
        if (this.r) {
            if (f8.e()) {
                f8.d("G", "shutdown");
            }
            a(1108);
            this.r = false;
            this.f153c.set(1024);
            this.m = false;
            this.n = false;
            this.o.set(0);
            this.p.set(0);
            this.q.clear();
            this.A = -1L;
            L = false;
            Arrays.fill(this.K, 0.0d);
            l();
            this.B = null;
            this.D = null;
            try {
                this.E.e();
                this.F = null;
                n5.j().a((Location) null);
                n5.j().c();
            } catch (Exception e) {
                if (f8.d()) {
                    f8.a("TxGpsProvider", "", e);
                }
            }
            if (z && h() && (v6Var = this.G) != null) {
                v6Var.e();
            }
            if (this.H != null) {
                l4.a("th_system_callback", 100L);
                this.H = null;
            }
            this.I.clear();
            if (f8.d()) {
                f8.c("TxGpsProvider", "shutdown: state=[shutdown]");
            }
        }
    }

    public final void b(Location location) {
        int i;
        if (this.p.get() < 0 || this.p.get() > 3) {
            i = (this.p.get() < 4 || this.p.get() > 6) ? 3 : 2;
        } else {
            i = 1;
        }
        int i2 = Boolean.parseBoolean(TencentLocationManagerOptions.getExtraDataForKey("isBaGun")) ? 3 : i;
        if (L && w3.a(location.getLatitude(), location.getLongitude())) {
            for (int i3 = 0; i3 <= 3; i3++) {
                double[] dArr = this.K;
                dArr[0] = 0.0d;
                dArr[1] = 0.0d;
                m8.a(location, dArr);
                if (f8.d()) {
                    f8.c("TxGpsProvider", "deflected, " + i3 + "," + this.K[0] + "," + this.K[1]);
                }
                double[] dArr2 = this.K;
                if (dArr2[0] != 0.0d && dArr2[1] != 0.0d) {
                    break;
                }
            }
            double[] dArr3 = this.K;
            a(location, dArr3[0], dArr3[1], i2);
            if (f8.d()) {
                f8.c("TxGpsProvider", "deflected, " + this.K[0] + "," + this.K[1]);
            }
            N = location;
            if (f8.d()) {
                f8.c("TxGpsProvider", "gpsCache_02:" + N);
            }
        } else {
            a(location, location.getLatitude(), location.getLongitude(), i2);
            M = location;
            if (f8.d()) {
                f8.c("TxGpsProvider", "gpsCache_84:" + M);
            }
        }
        this.i = System.currentTimeMillis();
        i2.a().a(new f7(location, c(), e(), d(), b(), f7.a.GPS));
    }

    public void c(boolean z) {
        L = z;
    }

    public long c() {
        return this.i;
    }

    public void a(long j) {
        if (j < 0) {
            return;
        }
        this.l = j;
    }

    public void a(Handler handler, Handler handler2, Handler handler3, boolean z) {
        o6 o6Var;
        w5 w5Var;
        int i;
        if (this.r) {
            return;
        }
        if (f8.e()) {
            f8.d("G", "startUp");
        }
        this.r = true;
        this.i = 0L;
        this.u = System.currentTimeMillis();
        Looper looper = handler == null ? null : handler.getLooper();
        a aVar = this.B;
        if (aVar == null || aVar.getLooper() != looper) {
            if (looper != null) {
                this.B = new a(looper);
            } else {
                this.B = new a(Looper.getMainLooper());
            }
        }
        if (!z) {
            k();
            if (h() && this.G != null && (w5Var = this.b) != null && w5Var.q() == p6.d.Normal && r0.b().b("enable_rtk") && System.currentTimeMillis() <= r0.b().d("enable_beidou_valid_time_ms") && ((i = this.x) == 31 || i == 21 || i == 22)) {
                this.G.a((TxGposListener) this);
                this.G.f();
            }
            if (f8.e()) {
                f8.d("RTK", "src:" + this.x + ",load:" + this.y + ",auto:false,cc:" + r0.b().b("enable_rtk") + ",validT:" + r0.b().d("enable_beidou_valid_time_ms"));
            }
            this.H = new Handler(l4.c("th_system_callback").getLooper());
            a(1107);
            o6Var = this;
        } else {
            try {
                o6Var = this;
                try {
                    this.C.requestLocationUpdates("passive", 2000L, 1.0f, o6Var);
                } catch (Throwable th) {
                    th = th;
                    Throwable th2 = th;
                    if (f8.d()) {
                        f8.b("TxGpsProvider", th2.toString());
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                o6Var = this;
            }
        }
        if (g()) {
            o6Var.f153c.set(4);
            j();
        }
        if (f8.d()) {
            f8.c("TxGpsProvider", "startup: state=[start]");
        }
    }

    public int d() {
        return this.p.get();
    }

    public static boolean b(v5 v5Var, Location location) {
        if (e6.b()) {
            return false;
        }
        try {
        } catch (Throwable th) {
            if (f8.d()) {
                f8.b("TxGpsProvider", th.toString());
            }
        }
        if (!v5Var.e().isProviderEnabled("gps")) {
            if (f8.d()) {
                f8.b("TxGpsProvider", "reason: isProviderEnabled false");
            }
            return true;
        }
        if (location.isFromMockProvider()) {
            if (f8.d()) {
                f8.b("TxGpsProvider", "reason: isFromMockProvider");
            }
            return true;
        }
        return false;
    }

    public final double a(String str) {
        double d = Double.parseDouble(str);
        double dFloor = (int) Math.floor(d / 100.0d);
        return dFloor + ((d - (100.0d * dFloor)) / 60.0d);
    }

    public final void a(boolean z) {
        i2.a().a(new l2(12002, z ? 3 : 4));
    }

    public final void a(long j, String str) {
        String[] strArrSplit;
        if (str == null || str.length() <= 5) {
            return;
        }
        System.currentTimeMillis();
        int iIndexOf = str.indexOf(",");
        String strTrim = iIndexOf <= 0 ? null : str.substring(0, iIndexOf).trim();
        if (strTrim == null || strTrim.length() <= 5 || strTrim.charAt(3) != 'R') {
            return;
        }
        if (("$GPRMC".equals(strTrim) || "$GNRMC".equals(strTrim) || "$BDRMC".equals(strTrim) || "$GLRMC".equals(strTrim)) && (strArrSplit = str.split(",")) != null && strArrSplit.length >= 6 && "A".equals(strArrSplit[2])) {
            try {
                this.g.setLatitude(a(strArrSplit[3]));
                this.g.setLongitude(a(strArrSplit[5]));
                this.g.setTime(System.currentTimeMillis());
                if (f8.d()) {
                    f8.b("TxGpsProvider", "GPRMC:Lat:" + a(strArrSplit[3]) + ",Lng" + a(strArrSplit[5]));
                }
            } catch (NumberFormatException e) {
                if (f8.d()) {
                    f8.a("TxGpsProvider", Operators.L + str + Operators.G, e);
                }
            }
        }
    }

    public int b() {
        return this.f153c.get();
    }

    public void b(int i) {
        this.x = i;
    }

    public void b(boolean z) {
        this.y = z;
    }

    public void a(Location location, int i) {
        char c2;
        if (f8.d()) {
            double[] dArr = new double[2];
            m8.a(location, dArr);
            c2 = 5;
            String str = String.format(Locale.getDefault(), ": %f,%f,%f,%f,%f,%f,%d", Double.valueOf(dArr[0]), Double.valueOf(dArr[1]), Double.valueOf(location.getAltitude()), Float.valueOf(location.getAccuracy()), Float.valueOf(location.getBearing()), Float.valueOf(location.getSpeed()), Long.valueOf(location.getTime()));
            f8.c("TxGpsProvider", Operators.DOLLAR_STR + (i == 1200 ? "gps" : TencentLocation.RTK_PROVIDER) + str);
        } else {
            c2 = 5;
        }
        if ("gps".equals(location.getProvider())) {
            if (location.getExtras() != null) {
                int i2 = location.getExtras().getInt("SourceType", 0);
                if ((i2 & 128) == 128) {
                    if (f8.e()) {
                        f8.d("G", "SourceType:" + i2);
                        return;
                    }
                }
            }
            if (i == 1200 && f8.e()) {
                Locale locale = Locale.ENGLISH;
                Double dValueOf = Double.valueOf(location.getLatitude());
                Double dValueOf2 = Double.valueOf(location.getLongitude());
                Double dValueOf3 = Double.valueOf(location.getAltitude());
                Float fValueOf = Float.valueOf(location.getAccuracy());
                Float fValueOf2 = Float.valueOf(location.getBearing());
                Float fValueOf3 = Float.valueOf(location.getSpeed());
                Object[] objArr = new Object[6];
                objArr[0] = dValueOf;
                objArr[1] = dValueOf2;
                objArr[2] = dValueOf3;
                objArr[3] = fValueOf;
                objArr[4] = fValueOf2;
                objArr[c2] = fValueOf3;
                f8.d("G", String.format(locale, "l,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f", objArr));
            }
            a(1101, location, i);
        }
    }

    public void a(int i, Object obj) {
        if (f8.e()) {
            f8.d("G", "e[" + i + Operators.ARRAY_END_STR);
        }
        boolean z = true;
        if (i == 1) {
            AtomicInteger atomicInteger = this.f153c;
            atomicInteger.set(atomicInteger.get() | 1);
            return;
        }
        if (i == 2) {
            this.f153c.set(0);
            return;
        }
        if (i == 3) {
            AtomicInteger atomicInteger2 = this.f153c;
            atomicInteger2.set(atomicInteger2.get() | 2);
            return;
        }
        if (i != 4) {
            return;
        }
        if (Build.VERSION.SDK_INT < 24) {
            try {
                this.d = this.a.e().getGpsStatus(this.d);
                if (f8.d()) {
                    StringBuilder sb = new StringBuilder("mGpsStatus: ");
                    if (this.d != null) {
                        z = false;
                    }
                    sb.append(z);
                    f8.c("TxGpsProvider", sb.toString());
                }
            } catch (Throwable unused) {
            }
        } else {
            this.e = obj;
            if (h()) {
                v6.a(obj);
            }
            n5.j().a(obj);
        }
        a(1102);
    }

    public final void a(int i) {
        a aVar = this.B;
        if (aVar != null) {
            a(i, aVar);
            aVar.obtainMessage(i).sendToTarget();
        }
    }

    public final void a(int i, Location location, int i2) {
        try {
            a aVar = this.B;
            if (aVar != null) {
                if (f8.d()) {
                    f8.c("TxGpsProvider", "innerthread isalive:" + aVar.getLooper().getThread().isAlive());
                }
                a(i, aVar);
                Message messageObtainMessage = aVar.obtainMessage(i);
                messageObtainMessage.obj = location;
                messageObtainMessage.arg1 = i2;
                aVar.sendMessage(messageObtainMessage);
            }
        } catch (Throwable th) {
            if (f8.e()) {
                f8.d("G", th.toString());
            }
        }
    }

    public final int a(Location location) {
        String string;
        Bundle extras = location.getExtras();
        if (extras == null || (string = extras.getString("rtk_stat")) == null || string.isEmpty()) {
            string = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        }
        try {
            return Integer.parseInt(string);
        } catch (Exception e) {
            if (!f8.d()) {
                return 0;
            }
            f8.a("TxGpsProvider", "rtkStatus format err", e);
            return 0;
        }
    }

    public final void a(int i, a aVar) {
        try {
            Integer num = this.I.get(Integer.valueOf(i));
            int iIntValue = 0;
            if (num != null && num.intValue() > 100) {
                aVar.removeMessages(i);
                num = 0;
            }
            ConcurrentHashMap<Integer, Integer> concurrentHashMap = this.I;
            Integer numValueOf = Integer.valueOf(i);
            if (num != null) {
                iIntValue = num.intValue();
            }
            concurrentHashMap.put(numValueOf, Integer.valueOf(iIntValue + 1));
        } catch (Throwable th) {
            if (f8.d()) {
                f8.a("TxGpsProvider", "countAndRemoveMsg error.", th);
            }
        }
    }

    public static void a(Location location, double d, double d2, int i) {
        Bundle extras = location.getExtras();
        if (extras == null) {
            extras = new Bundle();
        }
        extras.putDouble("lat", d);
        extras.putDouble("lng", d2);
        extras.putInt("rssi", i);
        location.setExtras(extras);
    }

    public final boolean a(Location location, Location location2) {
        if (location == null) {
            return true;
        }
        if (location2 == null || Boolean.parseBoolean(TencentLocationManagerOptions.getExtraDataForKey("isBaGun")) || this.p.get() >= 3 || location.getLongitude() != location2.getLongitude() || location.getLatitude() != location2.getLatitude() || location.getAccuracy() != location2.getAccuracy() || location.getSpeed() != 0.0f || location2.getSpeed() != 0.0f || location.getBearing() != 0.0f || location2.getBearing() != 0.0f || location.getAltitude() != 0.0d || location2.getAltitude() != 0.0d) {
            return false;
        }
        if (f8.d()) {
            f8.c("TxGpsProvider", "cur loc and last loc coordinate,speed,bearing,altitude is all same and =0,so filter current location");
        }
        return true;
    }

    public static void a(v5 v5Var) {
        try {
            Location lastKnownLocation = v5Var.e().getLastKnownLocation("gps");
            if (lastKnownLocation == null || System.currentTimeMillis() - lastKnownLocation.getTime() >= 20000) {
                return;
            }
            boolean zB = b(v5Var, lastKnownLocation);
            if (!m8.a(lastKnownLocation) || zB) {
                return;
            }
            if (L && w3.a(lastKnownLocation.getLatitude(), lastKnownLocation.getLongitude())) {
                double[] dArr = new double[2];
                m8.a(lastKnownLocation, dArr);
                a(lastKnownLocation, dArr[0], dArr[1], 0);
                N = lastKnownLocation;
                if (f8.d()) {
                    f8.c("TxGpsProvider", "getLastSystemGpsLocation, gpsCache_02:" + N);
                    return;
                }
                return;
            }
            a(lastKnownLocation, lastKnownLocation.getLatitude(), lastKnownLocation.getLongitude(), 0);
            M = lastKnownLocation;
            if (f8.d()) {
                f8.c("TxGpsProvider", "getLastSystemGpsLocation, gpsCache_84:" + M);
            }
        } catch (Throwable unused) {
            if (f8.d()) {
                f8.b("TxGpsProvider", "getLastSystemGpsLocation error");
            }
        }
    }
}
