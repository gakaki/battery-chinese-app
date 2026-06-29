package com.amap.api.col.p1093sl;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.amap.api.maps.AMapOptions;
import com.amap.api.maps.CameraUpdateFactory;
import com.amap.api.maps.UiSettings;
import com.amap.api.maps.model.CameraPosition;
import com.autonavi.amap.mapcore.interfaces.IAMap;
import com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ac */
/* JADX INFO: compiled from: MapFragmentDelegateImp.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0495ac implements IMapFragmentDelegate {

    /* JADX INFO: renamed from: a */
    public static volatile Context f174a;

    /* JADX INFO: renamed from: f */
    private static String f175f;

    /* JADX INFO: renamed from: b */
    public int f176b = 0;

    /* JADX INFO: renamed from: c */
    boolean f177c = true;

    /* JADX INFO: renamed from: d */
    private IAMap f178d;

    /* JADX INFO: renamed from: e */
    private int f179e;

    /* JADX INFO: renamed from: g */
    private AMapOptions f180g;

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final boolean isReady() throws RemoteException {
        return false;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void onCreate(Bundle bundle) throws RemoteException {
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void onDestroyView() throws RemoteException {
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void setOptions(AMapOptions aMapOptions) {
        this.f180g = aMapOptions;
    }

    public C0495ac(int i) {
        this.f179e = 0;
        this.f179e = i % 3;
        m817b();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void setContext(Context context) {
        m815a(context);
    }

    /* JADX INFO: renamed from: a */
    private static void m815a(Context context) {
        if (context != null) {
            f174a = context.getApplicationContext();
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final IAMap getMap() throws RemoteException {
        if (this.f178d == null) {
            if (f174a == null) {
                Log.w("MapFragmentDelegateImp", "Context 为 null 请在地图调用之前 使用 MapsInitializer.initialize(Context paramContext) 来设置Context");
                return null;
            }
            int i = f174a.getResources().getDisplayMetrics().densityDpi;
            if (i <= 120) {
                C0883x.f2754a = 0.5f;
            } else if (i <= 160) {
                C0883x.f2754a = 0.8f;
            } else if (i <= 240) {
                C0883x.f2754a = 0.87f;
            } else if (i <= 320) {
                C0883x.f2754a = 1.0f;
            } else if (i <= 480) {
                C0883x.f2754a = 1.5f;
            } else if (i <= 640) {
                C0883x.f2754a = 1.8f;
            } else {
                C0883x.f2754a = 0.9f;
            }
            int i2 = this.f179e;
            if (i2 == 0) {
                this.f178d = new C0870o(f174a, this.f177c).m3600a();
            } else if (i2 == 1) {
                this.f178d = new C0875p(f174a, this.f177c).m3641a();
            } else {
                this.f178d = new C0843n(f174a).m3458a();
            }
        }
        return this.f178d;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void onInflate(Activity activity, AMapOptions aMapOptions, Bundle bundle) throws RemoteException {
        setContext(activity.getApplicationContext());
        this.f180g = aMapOptions;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) throws RemoteException {
        byte[] byteArray;
        if (f174a == null && layoutInflater != null) {
            setContext(layoutInflater.getContext().getApplicationContext());
        }
        try {
            IAMap map = getMap();
            this.f178d = map;
            map.setVisibilityEx(this.f176b);
            if (this.f180g == null && bundle != null && (byteArray = bundle.getByteArray("MAP_OPTIONS")) != null) {
                Parcel parcelObtain = Parcel.obtain();
                parcelObtain.unmarshall(byteArray, 0, byteArray.length);
                parcelObtain.setDataPosition(0);
                this.f180g = AMapOptions.CREATOR.createFromParcel(parcelObtain);
            }
            m816a(this.f180g);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return this.f178d.getView();
    }

    /* JADX INFO: renamed from: a */
    private void m816a(AMapOptions aMapOptions) throws RemoteException {
        if (aMapOptions == null || this.f178d == null) {
            return;
        }
        CameraPosition camera = aMapOptions.getCamera();
        if (camera != null) {
            this.f178d.moveCamera(CameraUpdateFactory.newCameraPosition(camera));
        }
        UiSettings aMapUiSettings = this.f178d.getAMapUiSettings();
        aMapUiSettings.setRotateGesturesEnabled(aMapOptions.getRotateGesturesEnabled());
        aMapUiSettings.setScrollGesturesEnabled(aMapOptions.getScrollGesturesEnabled());
        aMapUiSettings.setTiltGesturesEnabled(aMapOptions.getTiltGesturesEnabled());
        aMapUiSettings.setZoomControlsEnabled(aMapOptions.getZoomControlsEnabled());
        aMapUiSettings.setZoomGesturesEnabled(aMapOptions.getZoomGesturesEnabled());
        aMapUiSettings.setCompassEnabled(aMapOptions.getCompassEnabled());
        aMapUiSettings.setScaleControlsEnabled(aMapOptions.getScaleControlsEnabled());
        aMapUiSettings.setLogoPosition(aMapOptions.getLogoPosition());
        this.f178d.setMapType(aMapOptions.getMapType());
        this.f178d.setZOrderOnTop(aMapOptions.getZOrderOnTop());
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void onResume() throws RemoteException {
        IAMap iAMap = this.f178d;
        if (iAMap != null) {
            iAMap.onActivityResume();
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void onPause() throws RemoteException {
        IAMap iAMap = this.f178d;
        if (iAMap != null) {
            iAMap.onActivityPause();
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void onDestroy() throws RemoteException {
        m814a();
        IAMap iAMap = this.f178d;
        if (iAMap != null) {
            iAMap.clear();
            this.f178d.destroy();
            this.f178d = null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void onLowMemory() throws RemoteException {
        Log.d("onLowMemory", "onLowMemory run");
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void onSaveInstanceState(Bundle bundle) throws RemoteException {
        if (this.f178d != null) {
            if (this.f180g == null) {
                this.f180g = new AMapOptions();
            }
            try {
                Parcel parcelObtain = Parcel.obtain();
                AMapOptions aMapOptionsCamera = this.f180g.camera(getMap().getCameraPosition());
                this.f180g = aMapOptionsCamera;
                aMapOptionsCamera.writeToParcel(parcelObtain, 0);
                bundle.putByteArray("MAP_OPTIONS", parcelObtain.marshall());
            } catch (Throwable unused) {
            }
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void setVisibility(int i) {
        this.f176b = i;
        IAMap iAMap = this.f178d;
        if (iAMap != null) {
            iAMap.setVisibilityEx(i);
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m814a() {
        try {
            StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
            boolean z = false;
            boolean z2 = false;
            boolean z3 = false;
            for (int i = 0; i < stackTrace.length; i++) {
                if (stackTrace[i].getClassName() != null && stackTrace[i].getClassName().endsWith("TextureMapView")) {
                    z2 = true;
                }
                if (stackTrace[i].getClassName() != null && stackTrace[i].getClassName().endsWith("Fragment")) {
                    z = true;
                }
                if ("OnDestroyView".equalsIgnoreCase(stackTrace[i].getMethodName())) {
                    z3 = true;
                }
            }
            if (z && z2 && !z3) {
                m818c();
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    private static void m817b() {
        try {
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < 80; i++) {
                sb.append("=");
            }
            f175f = sb.toString();
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: c */
    private static void m818c() {
        Log.i("errorLog", f175f);
        Log.i("errorLog", "OnDestroy 方法需要在OnDestroyView中调用");
        Log.i("errorLog", f175f);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IMapFragmentDelegate
    public final void loadWorldVectorMap(boolean z) {
        this.f177c = z;
        IAMap iAMap = this.f178d;
        if (iAMap != null) {
            iAMap.loadWorldVectorMap(z);
        }
    }
}
