package c.t.m.g;

import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class e0 extends j3 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public LocationManager f100c;
    public Handler d;
    public volatile Location f;
    public volatile int g = 2;
    public LocationListener h = new b();
    public Runnable e = new a();

    /* JADX INFO: compiled from: TML */
    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            String str;
            try {
                if (e0.this.d == null || e0.this.g == 0) {
                    return;
                }
                if (e0.this.g == 1) {
                    str = "gps";
                } else {
                    int unused = e0.this.g;
                    str = "passive";
                }
                e0.this.f100c.requestLocationUpdates(str, 1000L, 0.0f, e0.this.h, e0.this.d.getLooper());
            } catch (Throwable th) {
                n0.a("ArGpsProvider", "No Permission,can not add location listener", th);
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b implements LocationListener {
        public long a = 0;

        public b() {
        }

        @Override // android.location.LocationListener
        public void onLocationChanged(Location location) {
            if (location != null) {
                try {
                    if ("gps".equals(location.getProvider())) {
                        if (m0.f143c || !location.isFromMockProvider()) {
                            long jCurrentTimeMillis = System.currentTimeMillis();
                            if (Math.abs(jCurrentTimeMillis - this.a) < 1000) {
                                return;
                            }
                            this.a = jCurrentTimeMillis;
                            e0.this.f = location;
                            float speed = location.hasSpeed() ? location.getSpeed() : -1.0f;
                            if (d0.c() != null) {
                                if (u4.a()) {
                                    u4.c("ArGpsProvider", location.getLatitude() + "," + location.getLongitude() + "," + location.getAltitude() + "," + location.getAccuracy() + "," + location.getBearing() + "," + location.getSpeed() + "," + location.getTime());
                                }
                                d0.c().a(jCurrentTimeMillis, speed);
                            }
                        }
                    }
                } catch (Throwable th) {
                    n0.a("ArGpsProvider", "onLocationChanged error.", th);
                }
            }
        }

        @Override // android.location.LocationListener
        public void onProviderDisabled(String str) {
        }

        @Override // android.location.LocationListener
        public void onProviderEnabled(String str) {
        }

        @Override // android.location.LocationListener
        public void onStatusChanged(String str, int i, Bundle bundle) {
        }
    }

    public e0() {
        this.f100c = null;
        this.f100c = (LocationManager) x3.a().getSystemService("location");
    }

    @Override // c.t.m.g.k3
    public String a() {
        return "ArGpsProvider";
    }

    @Override // c.t.m.g.k3
    public void d() {
        try {
            this.f100c.removeUpdates(this.h);
        } catch (Throwable th) {
            n0.a("ArGpsProvider", "remove updates error.", th);
        }
        Handler handler = this.d;
        if (handler != null) {
            handler.removeCallbacksAndMessages(null);
        }
        this.d = null;
        n0.a("ArGpsProvider", "status:[shutdown]");
    }

    @Override // c.t.m.g.j3
    public int b(Looper looper) {
        Handler handler = new Handler(looper);
        this.d = handler;
        handler.post(this.e);
        n0.a("ArGpsProvider", "status:[start]");
        return 0;
    }

    public void a(int i) {
        this.g = i;
    }
}
