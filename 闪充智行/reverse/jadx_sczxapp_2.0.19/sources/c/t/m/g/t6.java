package c.t.m.g;

import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import c.t.m.g.f7;
import com.tencent.map.geolocation.TencentLocation;
import com.tencent.map.geolocation.TencentLocationRequest;
import com.tencent.map.geolocation.util.SoUtils;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class t6 {
    public final v5 a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final LocationManager f183c;
    public final HandlerThread e;
    public b f;
    public Looper g;
    public TencentLocationRequest h;
    public int m;
    public String n;
    public int o;
    public int p;
    public c q;
    public int b = 0;
    public final byte[] i = new byte[0];
    public boolean j = false;
    public boolean k = false;
    public boolean l = false;
    public final a d = new a();

    /* JADX INFO: compiled from: TML */
    public class a implements LocationListener {
        public a() {
        }

        @Override // android.location.LocationListener
        public void onLocationChanged(Location location) {
            try {
                if (f8.d()) {
                    f8.c("TxNetworkProvider", "system nlp callback, isGetLastKownLoc:" + t6.this.k + ",location: " + location);
                }
                if (t6.this.k) {
                    return;
                }
                t6.this.j = true;
                Location locationA = t6.this.a(location);
                locationA.setAccuracy(1000.0f);
                t6.this.b(locationA);
            } catch (Exception e) {
                t6.this.j = false;
                if (f8.d()) {
                    f8.a("TxNetworkProvider", "", e);
                }
            }
        }

        @Override // android.location.LocationListener
        public void onProviderDisabled(String str) {
            if (f8.d()) {
                f8.c("TxNetworkProvider", "onProviderDisabled: " + str);
            }
        }

        @Override // android.location.LocationListener
        public void onProviderEnabled(String str) {
            if (f8.d()) {
                f8.c("TxNetworkProvider", "onProviderEnabled: " + str);
            }
        }

        @Override // android.location.LocationListener
        public void onStatusChanged(String str, int i, Bundle bundle) {
            if (f8.d()) {
                f8.c("TxNetworkProvider", "onStatusChanged: " + i);
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b extends Handler {
        public b(Looper looper) {
            super(looper);
        }

        public final void a(Message message) {
            Location locationA;
            boolean z = false;
            switch (message.what) {
                case 1001:
                    if (f8.d()) {
                        f8.c("TxNetworkProvider", "LocationManager MSG_ID_START 1");
                    }
                    t6.this.k = false;
                    t6.this.j = false;
                    try {
                        List<String> allProviders = t6.this.f183c.getAllProviders();
                        if (allProviders != null) {
                            for (String str : allProviders) {
                                if (f8.d()) {
                                    f8.c("TxNetworkProvider", "LocationManager provider:" + str);
                                }
                                if (TencentLocation.NETWORK_PROVIDER.equals(str)) {
                                    z = true;
                                }
                            }
                        }
                        if (f8.d()) {
                            f8.c("TxNetworkProvider", "LocationManager isSupportNetwork:" + z);
                        }
                        if (z) {
                            t6.this.f183c.requestLocationUpdates(TencentLocation.NETWORK_PROVIDER, 1000L, 0.0f, t6.this.d, t6.this.g);
                            if (f8.d()) {
                                f8.c("TxNetworkProvider", "permission ok");
                            }
                        }
                    } catch (Exception e) {
                        if (f8.d()) {
                            f8.a("TxNetworkProvider", "", e);
                        }
                    }
                    if (f8.d()) {
                        f8.c("TxNetworkProvider", "LocationManager MSG_ID_START 2");
                    }
                    t6.this.b = 1;
                    break;
                case 1002:
                    t6.this.k = false;
                    t6.this.j = false;
                    if (f8.d()) {
                        f8.c("TxNetworkProvider", "LocationManager MSG_ID_STOP 1 ");
                    }
                    removeCallbacksAndMessages(null);
                    t6.this.f183c.removeUpdates(t6.this.d);
                    t6.this.b = 0;
                    if (f8.d()) {
                        f8.c("TxNetworkProvider", "LocationManager MSG_ID_STOP 2 ");
                    }
                    break;
                case 1003:
                    if (f8.d()) {
                        f8.c("TxNetworkProvider", "MSG_ID_DELAY_GET_LASTLOC msg come, and isNLPcallback: " + t6.this.j);
                    }
                    if (!t6.this.j) {
                        try {
                            Location lastKnownLocation = t6.this.f183c.getLastKnownLocation(TencentLocation.NETWORK_PROVIDER);
                            if (lastKnownLocation != null) {
                                lastKnownLocation.setAccuracy(5000.0f);
                            }
                            if (f8.d()) {
                                f8.c("TxNetworkProvider", "getLastKownLocation, " + lastKnownLocation);
                            }
                            locationA = t6.this.a(lastKnownLocation);
                        } catch (Throwable th) {
                            if (f8.d()) {
                                f8.a("TxNetworkProvider", "", th);
                            }
                            locationA = m6.a;
                        }
                        t6.this.b(locationA);
                        t6.this.k = true;
                        break;
                    }
                    break;
            }
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            try {
                a(message);
            } catch (Throwable th) {
                if (f8.d()) {
                    f8.a("TxNetworkProvider", "", th);
                }
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public interface c {
        void a(v7 v7Var, int i);
    }

    public t6(v5 v5Var) {
        this.a = v5Var;
        this.f183c = v5Var.e();
        HandlerThread handlerThread = new HandlerThread("loc_nlp_thread");
        this.e = handlerThread;
        handlerThread.start();
        this.g = handlerThread.getLooper();
        this.f = new b(this.g);
    }

    public boolean c() {
        Location locationA;
        try {
            locationA = this.l ? p6.a(this.h, true) : p6.a(this.h, false);
        } catch (Throwable unused) {
            if (f8.d()) {
                f8.b("TxNetworkProvider", "nlp use gpsCache error");
            }
        }
        if (locationA != null && System.currentTimeMillis() - locationA.getTime() < 20000) {
            Location location = new Location(locationA);
            location.setAccuracy(20.0f);
            b(location);
            if (f8.d()) {
                f8.b("TxNetworkProvider", "nlp use gpsCache:" + location);
            }
            return true;
        }
        o6.a(this.a);
        Location locationA2 = this.l ? p6.a(this.h, true) : p6.a(this.h, false);
        if (locationA2 != null && System.currentTimeMillis() - locationA2.getTime() < 20000) {
            Location location2 = new Location(locationA2);
            location2.setAccuracy(20.0f);
            b(location2);
            if (f8.d()) {
                f8.b("TxNetworkProvider", "nlp use gpsCache:" + location2);
            }
            return true;
        }
        return false;
    }

    public void b(int i) {
        this.p = i;
    }

    public boolean b() {
        if (this.b == 1) {
            return false;
        }
        synchronized (this.i) {
            if (f8.d()) {
                f8.c("TxNetworkProvider", "send msg to MSG_ID_START ");
            }
            if (!c()) {
                n4.b(this.f, 1001, 0, 0, null);
                n4.a(this.f, 1003, com.alipay.sdk.m.y.b.a);
            }
        }
        return true;
    }

    public void a(c cVar) {
        this.q = cVar;
    }

    public void a(boolean z) {
        this.l = z;
    }

    public void a(String str) {
        this.n = str;
    }

    public void a(int i) {
        this.o = i;
    }

    public void a(TencentLocationRequest tencentLocationRequest) {
        this.h = tencentLocationRequest;
        this.m = tencentLocationRequest.getRequestLevel();
    }

    public boolean a() {
        if (this.b == 0) {
            return false;
        }
        synchronized (this.i) {
            if (f8.d()) {
                f8.c("TxNetworkProvider", "send msg to MSG_ID_Stop");
            }
            n4.b(this.f, 1002, 0, 0, null);
        }
        return true;
    }

    public final void b(Location location) {
        f7 f7Var = new f7(location, System.currentTimeMillis(), 0, 0, 0, f7.a.NONE);
        g7 g7Var = new g7(null, null, f7Var, null, null);
        String strA = g7Var.a(this.m, this.n, this.a, true, false, false);
        if (f8.d()) {
            f8.c("TxNetworkProvider", "nlp json = " + strA);
        }
        if (strA == null || !m8.a(strA)) {
            if (f8.d()) {
                f8.b("TxNetworkProvider", "handleMessage: bad json ");
            }
            c cVar = this.q;
            if (cVar != null) {
                cVar.a(v7.q, this.p);
                return;
            }
            return;
        }
        a(strA, g7Var, this.o, f7Var);
    }

    public Location a(Location location) {
        if (location == null) {
            return m6.a;
        }
        if (!m8.a(location)) {
            return m6.a;
        }
        if (this.l) {
            if (f8.d()) {
                f8.c("TxNetworkProvider", "notifyListeners: local deflect");
            }
            h2 h2Var = new h2(location.getLatitude(), location.getLongitude());
            a4.a(h2Var, location.getLatitude(), location.getLongitude());
            a(location, h2Var.a(), h2Var.b(), 0);
            return location;
        }
        a(location, location.getLatitude(), location.getLongitude(), 0);
        return location;
    }

    public final void a(Location location, double d, double d2, int i) {
        Bundle extras = location.getExtras();
        if (extras == null) {
            extras = new Bundle();
        }
        extras.putDouble("lat", d);
        extras.putDouble("lng", d2);
        extras.putInt("rssi", i);
        location.setExtras(extras);
    }

    /* JADX WARN: Removed duplicated region for block: B:69:0x01a1  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x01ac  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x01be  */
    /* JADX WARN: Removed duplicated region for block: B:78:0x0207  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x021c  */
    /* JADX WARN: Removed duplicated region for block: B:94:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void a(java.lang.String r20, c.t.m.g.g7 r21, int r22, c.t.m.g.f7 r23) {
        /*
            Method dump skipped, instruction units count: 546
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.t6.a(java.lang.String, c.t.m.g.g7, int, c.t.m.g.f7):void");
    }

    public final String a(byte[] bArr, int i) {
        boolean zF = o7.f();
        try {
            if (f8.d()) {
                f8.c("hh", "obfuscate fun_o");
            }
            if (!zF && bArr != null && SoUtils.fun_o(bArr, 1) >= 0) {
                return m6.a(1, i, 1);
            }
            return m6.a(1, i, 0);
        } catch (UnsatisfiedLinkError unused) {
            return null;
        }
    }
}
