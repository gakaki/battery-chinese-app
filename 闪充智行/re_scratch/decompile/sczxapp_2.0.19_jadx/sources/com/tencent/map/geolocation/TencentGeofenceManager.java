package com.tencent.map.geolocation;

import android.app.PendingIntent;
import android.content.Context;
import c.t.m.g.b6;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes2.dex */
public class TencentGeofenceManager {
    public b6 a;

    public TencentGeofenceManager(Context context) {
        if (TencentLocationManager.getUserAgreePrivacy()) {
            this.a = new b6(context);
        }
    }

    public void addFence(TencentGeofence tencentGeofence, PendingIntent pendingIntent) {
        if (TencentLocationManager.getUserAgreePrivacy()) {
            this.a.a(tencentGeofence, pendingIntent);
        }
    }

    public void destroy() {
        if (TencentLocationManager.getUserAgreePrivacy()) {
            this.a.b();
        }
    }

    public List<TencentGeofence> getValidFences() {
        if (TencentLocationManager.getUserAgreePrivacy()) {
            return this.a.d();
        }
        return null;
    }

    public void removeAllFences() {
        if (TencentLocationManager.getUserAgreePrivacy()) {
            this.a.f();
        }
    }

    public void removeFence(TencentGeofence tencentGeofence) {
        if (TencentLocationManager.getUserAgreePrivacy()) {
            this.a.a(tencentGeofence);
        }
    }

    public void removeFence(String str) {
        if (TencentLocationManager.getUserAgreePrivacy()) {
            this.a.b(str);
        }
    }
}
