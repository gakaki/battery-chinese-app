package io.dcloud.p093js.geolocation.system;

import android.content.Context;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import com.amap.api.services.geocoder.GeocodeSearch;
import io.dcloud.common.adapter.util.Logger;

/* JADX INFO: renamed from: io.dcloud.js.geolocation.system.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2565b implements LocationListener {

    /* JADX INFO: renamed from: a */
    private Context f6855a;

    /* JADX INFO: renamed from: b */
    private LocationManager f6856b;

    /* JADX INFO: renamed from: c */
    private C2564a f6857c;

    /* JADX INFO: renamed from: e */
    private Location f6859e;

    /* JADX INFO: renamed from: f */
    private boolean f6860f;

    /* JADX INFO: renamed from: d */
    private boolean f6858d = false;

    /* JADX INFO: renamed from: g */
    long f6861g = System.currentTimeMillis();

    public C2565b(Context context, C2564a c2564a) {
        this.f6860f = false;
        this.f6857c = c2564a;
        this.f6855a = context;
        this.f6856b = (LocationManager) context.getSystemService("location");
        this.f6860f = false;
    }

    @Override // android.location.LocationListener
    public void onLocationChanged(Location location) {
        Logger.m5243d("GpsListener: The location has been updated!");
        m7194a(true);
        this.f6859e = location;
        this.f6857c.m7190a(location, C2564a.f6835d);
    }

    @Override // android.location.LocationListener
    public void onProviderEnabled(String str) {
        Logger.m5243d("GpsListener: The provider " + str + " is enabled");
    }

    @Override // android.location.LocationListener
    public void onStatusChanged(String str, int i, Bundle bundle) {
        Logger.m5243d("GpsListener: The status of the provider " + str + " has changed");
        if (i == 0) {
            Logger.m5243d("GpsListener: " + str + " is OUT OF SERVICE");
            this.f6857c.m7189a(C2564a.f6832a, "GPS out of service.", C2564a.f6835d);
            return;
        }
        if (i == 1) {
            Logger.m5243d("GpsListener: " + str + " is TEMPORARILY_UNAVAILABLE");
            return;
        }
        Logger.m5243d("GpsListener: " + str + " is Available");
    }

    /* JADX INFO: renamed from: b */
    public void m7197b() {
        if (this.f6860f) {
            this.f6856b.removeUpdates(this);
        }
        this.f6860f = false;
    }

    /* JADX INFO: renamed from: a */
    private void m7194a(boolean z) {
        this.f6858d = z;
        if (z) {
            this.f6861g = System.currentTimeMillis();
        }
    }

    /* JADX INFO: renamed from: a */
    public boolean m7196a() {
        if (System.currentTimeMillis() - this.f6861g >= 10000) {
            this.f6858d = false;
        }
        return this.f6858d;
    }

    @Override // android.location.LocationListener
    public void onProviderDisabled(String str) {
        this.f6860f = false;
        if (this.f6858d) {
            return;
        }
        this.f6857c.m7189a(C2564a.f6832a, "GPS provider disabled.", C2564a.f6835d);
    }

    /* JADX INFO: renamed from: a */
    public void m7195a(int i) {
        if (this.f6860f) {
            return;
        }
        this.f6860f = true;
        this.f6856b.requestLocationUpdates(GeocodeSearch.GPS, i, 0.0f, this);
    }
}
