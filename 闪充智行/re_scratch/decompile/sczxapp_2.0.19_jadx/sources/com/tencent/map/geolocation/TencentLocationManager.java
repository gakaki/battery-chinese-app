package com.tencent.map.geolocation;

import android.app.Notification;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.Looper;
import c.t.m.g.b8;
import c.t.m.g.e6;
import c.t.m.g.f8;
import c.t.m.g.m7;
import c.t.m.g.x7;
import com.dcloud.android.widget.dialog.DCloudAlertDialog;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes2.dex */
public final class TencentLocationManager {
    public static final int COORDINATE_TYPE_GCJ02 = 1;
    public static final int COORDINATE_TYPE_WGS84 = 0;
    public static int DR_TYPE_BIKE = 3;
    public static int DR_TYPE_WALK = 2;
    public static final int NTRIP_REQUEST_MODE_OUTER = 1003;
    public static final int NTRIP_REQUEST_MODE_STANDARD = 1002;
    public static final int NTRIP_REQUEST_MODE_TENCENT = 1001;
    public static final int SIGN_IN_SCENE = 10;
    public static final int SPORT_SCENE = 11;
    public static final int TRANSPORT_SCENE = 12;
    public static boolean f = false;
    public static TencentLocationManager g;
    public Context d;
    public volatile boolean a = false;
    public final byte[] b = new byte[0];
    public ServiceConnection e = new ServiceConnection(this) { // from class: com.tencent.map.geolocation.TencentLocationManager.1
        @Override // android.content.ServiceConnection
        public void onNullBinding(ComponentName componentName) {
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            if (f8.e()) {
                f8.d("LOC", "s onServiceConnected");
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            if (f8.e()) {
                f8.d("LOC", "s onServiceDisconnected");
            }
        }
    };

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public TencentLocationBridge f544c = a();

    public TencentLocationManager(Context context) {
        this.d = context;
    }

    public static synchronized TencentLocationManager getInstance(Context context) throws IllegalArgumentException, NullPointerException {
        if (g == null) {
            if (context == null) {
                throw new NullPointerException("context is null");
            }
            if (context.getApplicationContext() == null) {
                throw new NullPointerException("application context is null");
            }
            g = new TencentLocationManager(context.getApplicationContext());
        }
        return g;
    }

    public static boolean getUserAgreePrivacy() {
        return f;
    }

    public static void setUserAgreePrivacy(boolean z) {
        f = z;
    }

    public final TencentLocationBridge a() {
        if (!f) {
            return null;
        }
        TencentLocationBridge tencentLocationBridge = this.f544c;
        return tencentLocationBridge != null ? tencentLocationBridge : new x7(this.d);
    }

    public void addLocationListener(TencentLocationListener tencentLocationListener) {
        if (f) {
            synchronized (this.b) {
                TencentLocationBridge tencentLocationBridgeA = a();
                this.f544c = tencentLocationBridgeA;
                tencentLocationBridgeA.addLocationListener(tencentLocationListener);
            }
        }
    }

    public void changeCallbackInterval(long j) {
        if (f) {
            if (j <= 0) {
                throw new IllegalArgumentException("callback interval should > 0");
            }
            synchronized (this.b) {
                TencentLocationBridge tencentLocationBridgeA = a();
                this.f544c = tencentLocationBridgeA;
                tencentLocationBridgeA.changeCallbackInterval(j);
            }
        }
    }

    public void disableForegroundLocation(boolean z) {
        if (f && this.a) {
            s.removeNotification = z;
            this.d.unbindService(this.e);
            this.a = false;
            if (f8.e()) {
                f8.d("LOC", "disableForegroundLocation");
            }
        }
    }

    public void enableForegroundLocation(int i, Notification notification) throws IllegalArgumentException {
        if (f) {
            if (i <= 0 || notification == null) {
                throw new IllegalArgumentException("enableForegroundLocation illegalArgument");
            }
            if (this.a) {
                return;
            }
            Intent intent = new Intent(this.d, (Class<?>) s.class);
            intent.putExtra("LocNotification", notification);
            intent.putExtra("LocNotificationId", i);
            this.d.bindService(intent, this.e, 1);
            this.a = true;
            if (f8.e()) {
                f8.d("LOC", "enableForegroundLocation");
            }
        }
    }

    public String getBuild() {
        if (!f) {
            return "";
        }
        TencentLocationBridge tencentLocationBridgeA = a();
        this.f544c = tencentLocationBridgeA;
        return tencentLocationBridgeA.getBuild();
    }

    public int getCoordinateType() {
        synchronized (this.b) {
            if (!f) {
                return -1;
            }
            TencentLocationBridge tencentLocationBridgeA = a();
            this.f544c = tencentLocationBridgeA;
            return tencentLocationBridgeA.getCoordinateType();
        }
    }

    public TencentLocation getDrPosition() {
        TencentLocation position;
        if (!f) {
            return null;
        }
        synchronized (this.b) {
            TencentLocationBridge tencentLocationBridgeA = a();
            this.f544c = tencentLocationBridgeA;
            position = tencentLocationBridgeA.getPosition();
        }
        return position;
    }

    public TencentLocation getLastKnownLocation() {
        TencentLocation lastKnownLocation;
        if (!f) {
            return null;
        }
        synchronized (this.b) {
            TencentLocationBridge tencentLocationBridgeA = a();
            this.f544c = tencentLocationBridgeA;
            lastKnownLocation = tencentLocationBridgeA.getLastKnownLocation();
        }
        return lastKnownLocation;
    }

    public String getOaid() {
        if (!f) {
            return "";
        }
        TencentLocationBridge tencentLocationBridgeA = a();
        this.f544c = tencentLocationBridgeA;
        return tencentLocationBridgeA.getOaid();
    }

    public String getVersion() {
        if (!f) {
            return "";
        }
        TencentLocationBridge tencentLocationBridgeA = a();
        this.f544c = tencentLocationBridgeA;
        return tencentLocationBridgeA.getVersion();
    }

    public boolean isDrSupport() {
        boolean zIsSupport;
        if (!f) {
            return false;
        }
        synchronized (this.b) {
            TencentLocationBridge tencentLocationBridgeA = a();
            this.f544c = tencentLocationBridgeA;
            zIsSupport = tencentLocationBridgeA.isSupport();
        }
        return zIsSupport;
    }

    public void removeLocationListener(TencentLocationListener tencentLocationListener) {
        if (f) {
            synchronized (this.b) {
                TencentLocationBridge tencentLocationBridgeA = a();
                this.f544c = tencentLocationBridgeA;
                tencentLocationBridgeA.removeLocationListener(tencentLocationListener);
            }
        }
    }

    public void removeUpdates(TencentLocationListener tencentLocationListener) {
        if (f) {
            synchronized (this.b) {
                TencentLocationBridge tencentLocationBridgeA = a();
                this.f544c = tencentLocationBridgeA;
                tencentLocationBridgeA.removeUpdates(tencentLocationListener);
            }
        }
    }

    public int requestLocationUpdates(TencentLocationRequest tencentLocationRequest, TencentLocationListener tencentLocationListener) {
        if (f) {
            return requestLocationUpdates(tencentLocationRequest, tencentLocationListener, Looper.myLooper());
        }
        return 4;
    }

    public int requestLocationWithScene(int i, TencentLocationListener tencentLocationListener) {
        int iRequestLocationWithScene;
        if (!f) {
            return 4;
        }
        synchronized (this.b) {
            if (i != 10 && i != 11 && i != 12) {
                throw new IllegalArgumentException("unknown scenario type: " + i);
            }
            synchronized (this.b) {
                TencentLocationBridge tencentLocationBridgeA = a();
                this.f544c = tencentLocationBridgeA;
                iRequestLocationWithScene = tencentLocationBridgeA.requestLocationWithScene(i, tencentLocationListener);
            }
        }
        return iRequestLocationWithScene;
    }

    public int requestSingleFreshLocation(TencentLocationRequest tencentLocationRequest, TencentLocationListener tencentLocationListener, Looper looper) {
        int iRequestSingleFreshLocation;
        if (!f) {
            return 4;
        }
        if (tencentLocationListener == null) {
            throw new NullPointerException("listener is null");
        }
        if (looper == null) {
            throw new NullPointerException("looper is null");
        }
        synchronized (this.b) {
            TencentLocationBridge tencentLocationBridgeA = a();
            this.f544c = tencentLocationBridgeA;
            iRequestSingleFreshLocation = tencentLocationBridgeA.requestSingleFreshLocation(tencentLocationRequest, tencentLocationListener, looper);
        }
        return iRequestSingleFreshLocation;
    }

    public void setCoordinateType(int i) {
        if (f) {
            synchronized (this.b) {
                if (i != 1 && i != 0) {
                    throw new IllegalArgumentException("unknown coordinate type: " + i);
                }
                synchronized (this.b) {
                    TencentLocationBridge tencentLocationBridgeA = a();
                    this.f544c = tencentLocationBridgeA;
                    tencentLocationBridgeA.setCoordinateType(i);
                }
            }
        }
    }

    public void setDebuggable(boolean z) {
    }

    public void setDeviceID(Context context, String str) {
        if (f) {
            if (str.isEmpty()) {
                throw new IllegalArgumentException("setDeviceID, deviceID length must more than 0");
            }
            if (str.length() > 63) {
                str = str.substring(0, 63);
            }
            if (!Pattern.compile("^[a-zA-Z0-9_]+$").matcher(str).matches()) {
                throw new IllegalArgumentException("setDeviceID, illegal id");
            }
            synchronized (this.b) {
                TencentLocationBridge tencentLocationBridgeA = a();
                this.f544c = tencentLocationBridgeA;
                tencentLocationBridgeA.setDeviceID(context, str);
            }
        }
    }

    public void setExtraData(String str, String str2) {
        if (f) {
            if (str.isEmpty() || str2.isEmpty()) {
                throw new IllegalArgumentException("key or value should not be empty");
            }
            synchronized (this.b) {
                TencentLocationBridge tencentLocationBridgeA = a();
                this.f544c = tencentLocationBridgeA;
                tencentLocationBridgeA.setExtraData(str, str2);
            }
        }
    }

    public void setMockEnable(boolean z) {
        if (f) {
            e6.b(z);
        }
    }

    public void setSDKLogListener(TencentLocationLogListener tencentLocationLogListener) {
        if (f) {
            b8.a(tencentLocationLogListener);
        }
    }

    public void setSystemCacheEnable(boolean z) {
        if (f) {
            m7.a(z);
        }
    }

    public int startDrEngine(int i) {
        int iStartDrEngine;
        if (!f) {
            return -6;
        }
        try {
            synchronized (this.b) {
                TencentLocationBridge tencentLocationBridgeA = a();
                this.f544c = tencentLocationBridgeA;
                iStartDrEngine = tencentLocationBridgeA.startDrEngine(i);
            }
            return iStartDrEngine;
        } catch (Exception unused) {
            return DCloudAlertDialog.DARK_THEME;
        }
    }

    @Deprecated
    public boolean startIndoorLocation() {
        boolean zStartIndoorLocation;
        if (!f) {
            return false;
        }
        synchronized (this.b) {
            TencentLocationBridge tencentLocationBridgeA = a();
            this.f544c = tencentLocationBridgeA;
            zStartIndoorLocation = tencentLocationBridgeA.startIndoorLocation();
        }
        return zStartIndoorLocation;
    }

    @Deprecated
    public boolean stopIndoorLocation() {
        boolean zStopIndoorLocation;
        if (!f) {
            return false;
        }
        synchronized (this.b) {
            TencentLocationBridge tencentLocationBridgeA = a();
            this.f544c = tencentLocationBridgeA;
            zStopIndoorLocation = tencentLocationBridgeA.stopIndoorLocation();
        }
        return zStopIndoorLocation;
    }

    public void stopLocationWithScene(int i, TencentLocationListener tencentLocationListener) {
        if (f) {
            synchronized (this.b) {
                if (i != 10 && i != 11 && i != 12) {
                    throw new IllegalArgumentException("unknown scenario type: " + i);
                }
                synchronized (this.b) {
                    TencentLocationBridge tencentLocationBridgeA = a();
                    this.f544c = tencentLocationBridgeA;
                    tencentLocationBridgeA.stopLocationWithScene(i, tencentLocationListener);
                }
            }
        }
    }

    public void terminateDrEngine() {
        if (f) {
            synchronized (this.b) {
                TencentLocationBridge tencentLocationBridgeA = a();
                this.f544c = tencentLocationBridgeA;
                tencentLocationBridgeA.terminateDrEngine();
            }
        }
    }

    public void triggerCodeGuarder(boolean z) {
        if (f) {
            synchronized (this.b) {
                TencentLocationBridge tencentLocationBridgeA = a();
                this.f544c = tencentLocationBridgeA;
                tencentLocationBridgeA.triggerCodeGuarder(z);
            }
        }
    }

    public int requestLocationUpdates(TencentLocationRequest tencentLocationRequest, TencentLocationListener tencentLocationListener, Looper looper) {
        int iRequestLocationUpdates;
        if (!f) {
            return 4;
        }
        if (tencentLocationRequest == null) {
            throw new NullPointerException("request is null");
        }
        if (tencentLocationListener == null) {
            throw new NullPointerException("listener is null");
        }
        if (looper != null) {
            synchronized (this.b) {
                TencentLocationBridge tencentLocationBridgeA = a();
                this.f544c = tencentLocationBridgeA;
                iRequestLocationUpdates = tencentLocationBridgeA.requestLocationUpdates(tencentLocationRequest, tencentLocationListener, looper);
            }
            return iRequestLocationUpdates;
        }
        throw new NullPointerException("looper is null");
    }
}
