package io.dcloud.js.geolocation.system;

import android.content.Context;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import io.dcloud.common.adapter.util.Logger;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class b implements LocationListener {
    private Context a;
    private LocationManager b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private a f729c;
    private Location e;
    private boolean f;
    private boolean d = false;
    long g = System.currentTimeMillis();

    public b(Context context, a aVar) {
        this.f = false;
        this.f729c = aVar;
        this.a = context;
        this.b = (LocationManager) context.getSystemService("location");
        this.f = false;
    }

    private void a(boolean z) {
        this.d = z;
        if (z) {
            this.g = System.currentTimeMillis();
        }
    }

    public void b() {
        if (this.f) {
            this.b.removeUpdates(this);
        }
        this.f = false;
    }

    @Override // android.location.LocationListener
    public void onLocationChanged(Location location) {
        Logger.d("GpsListener: The location has been updated!");
        a(true);
        this.e = location;
        this.f729c.a(location, a.s);
    }

    @Override // android.location.LocationListener
    public void onProviderDisabled(String str) {
        this.f = false;
        if (this.d) {
            return;
        }
        this.f729c.a(a.p, "GPS provider disabled.", a.s);
    }

    @Override // android.location.LocationListener
    public void onProviderEnabled(String str) {
        Logger.d("GpsListener: The provider " + str + " is enabled");
    }

    @Override // android.location.LocationListener
    public void onStatusChanged(String str, int i, Bundle bundle) {
        Logger.d("GpsListener: The status of the provider " + str + " has changed");
        if (i == 0) {
            Logger.d("GpsListener: " + str + " is OUT OF SERVICE");
            this.f729c.a(a.p, "GPS out of service.", a.s);
            return;
        }
        if (i == 1) {
            Logger.d("GpsListener: " + str + " is TEMPORARILY_UNAVAILABLE");
            return;
        }
        Logger.d("GpsListener: " + str + " is Available");
    }

    public boolean a() {
        if (System.currentTimeMillis() - this.g >= 10000) {
            this.d = false;
        }
        return this.d;
    }

    public void a(int i) {
        if (this.f) {
            return;
        }
        this.f = true;
        this.b.requestLocationUpdates("gps", i, 0.0f, this);
    }
}
