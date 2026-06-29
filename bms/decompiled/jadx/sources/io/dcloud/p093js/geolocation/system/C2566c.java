package io.dcloud.p093js.geolocation.system;

import android.content.Context;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import io.dcloud.common.adapter.util.Logger;

/* JADX INFO: renamed from: io.dcloud.js.geolocation.system.c */
/* JADX INFO: loaded from: classes2.dex */
public class C2566c implements LocationListener {

    /* JADX INFO: renamed from: a */
    private Context f6862a;

    /* JADX INFO: renamed from: b */
    private LocationManager f6863b;

    /* JADX INFO: renamed from: c */
    private C2564a f6864c;

    /* JADX INFO: renamed from: d */
    private boolean f6865d = false;

    /* JADX INFO: renamed from: e */
    private Location f6866e;

    /* JADX INFO: renamed from: f */
    private boolean f6867f;

    public C2566c(Context context, C2564a c2564a) {
        this.f6867f = false;
        this.f6864c = c2564a;
        this.f6862a = context;
        this.f6863b = (LocationManager) context.getSystemService("location");
        this.f6867f = false;
    }

    @Override // android.location.LocationListener
    public void onLocationChanged(Location location) {
        Logger.m5243d("NetworkListener: The location has been updated!");
        this.f6865d = true;
        this.f6866e = location;
        this.f6864c.m7190a(location, C2564a.f6836e);
    }

    @Override // android.location.LocationListener
    public void onProviderEnabled(String str) {
        Logger.m5243d("NetworkListener: The provider " + str + " is enabled");
    }

    @Override // android.location.LocationListener
    public void onStatusChanged(String str, int i, Bundle bundle) {
        Logger.m5243d("NetworkListener: The status of the provider " + str + " has changed");
        if (i == 0) {
            Logger.m5243d("NetworkListener: " + str + " is OUT OF SERVICE");
            return;
        }
        if (i == 1) {
            Logger.m5243d("NetworkListener: " + str + " is TEMPORARILY_UNAVAILABLE");
            return;
        }
        Logger.m5243d("NetworkListener: " + str + " is Available");
    }

    @Override // android.location.LocationListener
    public void onProviderDisabled(String str) {
        C2565b c2565b;
        this.f6867f = false;
        if (!this.f6865d && ((c2565b = this.f6864c.f6843l) == null || !c2565b.m7196a())) {
            this.f6864c.m7189a(C2564a.f6832a, "The provider " + str + " is disabled", C2564a.f6836e);
        }
        Logger.m5243d("NetworkListener: The provider " + str + " is disabled");
    }

    /* JADX INFO: renamed from: a */
    public void m7199a(int i) {
        if (this.f6867f) {
            return;
        }
        this.f6867f = true;
        this.f6863b.requestLocationUpdates("network", i, 0.0f, this);
    }

    /* JADX INFO: renamed from: a */
    public void m7198a() {
        if (this.f6867f) {
            this.f6863b.removeUpdates(this);
        }
        this.f6867f = false;
    }
}
