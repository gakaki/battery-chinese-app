package c.t.m.g;

import android.location.Location;
import com.tencent.map.geolocation.TencentLocation;
import com.tencent.map.geolocation.TencentLocationListener;
import com.tencent.map.geolocation.TencentLocationManager;
import com.tencent.map.geolocation.TencentLocationRequest;
import java.util.Locale;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class s8 {
    public static volatile s8 g;
    public d6 a;
    public TencentLocationManager b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public v5 f180c;
    public t8 d;
    public t8 e;
    public final TencentLocationListener f;

    /* JADX INFO: compiled from: TML */
    public class a implements TencentLocationListener {
        public a() {
        }

        @Override // com.tencent.map.geolocation.TencentLocationListener
        public void onLocationChanged(TencentLocation tencentLocation, int i, String str) {
            if (f8.d()) {
                f8.c("SDK", String.format(Locale.ENGLISH, "callback,%d,%s,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f", Integer.valueOf(i), tencentLocation.getProvider(), Double.valueOf(tencentLocation.getLatitude()), Double.valueOf(tencentLocation.getLongitude()), Double.valueOf(tencentLocation.getAltitude()), Float.valueOf(tencentLocation.getAccuracy()), Float.valueOf(tencentLocation.getBearing()), Float.valueOf(tencentLocation.getSpeed())));
            }
            if (s8.this.d == t8.l) {
                s8.this.d = new t8(tencentLocation);
            } else {
                s8.this.d.a(tencentLocation);
            }
            s8.this.d.a(i);
        }

        @Override // com.tencent.map.geolocation.TencentLocationListener
        public void onStatusUpdate(String str, int i, String str2) {
        }
    }

    public s8(v5 v5Var) {
        t8 t8Var = t8.l;
        this.d = t8Var;
        this.e = t8Var;
        this.f = new a();
        this.f180c = v5Var;
        this.a = v5Var.f().a();
        this.b = TencentLocationManager.getInstance(v5Var.a);
    }

    public boolean b() {
        if (this.f180c.l()) {
            return this.a.isSupport();
        }
        return false;
    }

    public final void c() {
        TencentLocationRequest interval = TencentLocationRequest.create().setInterval(1000L);
        interval.setAllowGPS(true);
        int iRequestLocationUpdates = this.b.requestLocationUpdates(interval, this.f);
        if (f8.d()) {
            f8.c("SDK", "register " + iRequestLocationUpdates);
        }
    }

    public void d() {
        this.b.removeUpdates(this.f);
        this.a.terminateDrEngine();
    }

    public static s8 a(v5 v5Var) {
        if (g == null) {
            synchronized (s8.class) {
                if (g == null) {
                    g = new s8(v5Var);
                }
            }
        }
        return g;
    }

    public int a(int i) {
        if (!this.f180c.l()) {
            return -1;
        }
        int iStartDrEngine = this.a.startDrEngine(i);
        if (this.a.a()) {
            c();
        }
        return iStartDrEngine;
    }

    public TencentLocation a() {
        double[] position = this.a.getPosition();
        if (position != null && w3.a(position[1], position[2])) {
            Location location = new Location("gps");
            location.setLatitude(position[1]);
            location.setLongitude(position[2]);
            double[] dArr = new double[2];
            m8.a(location, dArr);
            position[1] = dArr[0];
            position[2] = dArr[1];
        }
        q8 q8Var = new q8(position);
        t8 t8Var = this.e;
        if (t8Var == t8.l) {
            this.e = new t8(q8Var);
        } else {
            t8Var.a(q8Var);
        }
        if (f8.d()) {
            f8.c("DR", String.format(Locale.ENGLISH, "update,%d,%s,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f", Integer.valueOf(this.e.a()), this.e.getProvider(), Double.valueOf(this.e.getLatitude()), Double.valueOf(this.e.getLongitude()), Double.valueOf(this.e.getAltitude()), Float.valueOf(this.e.getAccuracy()), Float.valueOf(this.e.getBearing()), Float.valueOf(this.e.getSpeed())));
        }
        if (this.e.a() == 0) {
            if (f8.d()) {
                f8.c("TxDR", "callback,DR");
            }
            t8 t8Var2 = new t8(this.d);
            t8Var2.a(q8Var);
            return t8Var2;
        }
        if (this.d.a() == 0) {
            if (f8.d()) {
                f8.c("TxDR", "callback,SDK");
            }
            return new t8(this.d);
        }
        if (f8.d()) {
            f8.c("TxDR", "callback,ERR");
        }
        return t8.l;
    }
}
