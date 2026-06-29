package com.amap.api.col.p1093sl;

import android.content.Context;
import android.location.Location;
import android.os.Bundle;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.maps.LocationSource;
import com.amap.api.maps.model.MyLocationStyle;
import com.autonavi.base.p001ae.gmap.glyph.ReflectUtil;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ax */
/* JADX INFO: compiled from: AMapReflectionLocationSource.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0516ax implements LocationSource {

    /* JADX INFO: renamed from: A */
    private Method f319A;

    /* JADX INFO: renamed from: B */
    private Method f320B;

    /* JADX INFO: renamed from: C */
    private Method f321C;

    /* JADX INFO: renamed from: D */
    private Method f322D;

    /* JADX INFO: renamed from: E */
    private Method f323E;

    /* JADX INFO: renamed from: F */
    private Method f324F;

    /* JADX INFO: renamed from: G */
    private Method f325G;

    /* JADX INFO: renamed from: H */
    private Method f326H;

    /* JADX INFO: renamed from: I */
    private Method f327I;

    /* JADX INFO: renamed from: J */
    private boolean f328J = false;

    /* JADX INFO: renamed from: K */
    private long f329K = 2000;

    /* JADX INFO: renamed from: L */
    private InvocationHandler f330L = new InvocationHandler() { // from class: com.amap.api.col.3sl.ax.1
        @Override // java.lang.reflect.InvocationHandler
        public final Object invoke(Object obj, Method method, Object[] objArr) throws Throwable {
            if (!TextUtils.equals(method.getName(), "onLocationChanged") || C0516ax.this.f332b == null || objArr == null || objArr.length != 1) {
                return null;
            }
            Object obj2 = objArr[0];
            Location location = (Location) obj2;
            Bundle extras = location.getExtras();
            if (extras == null) {
                extras = new Bundle();
            }
            Object objInvokeMethod = ReflectUtil.invokeMethod(obj2, C0516ax.this.f346p, new Object[0]);
            if (objInvokeMethod instanceof Integer) {
                extras.putInt(MyLocationStyle.ERROR_CODE, ((Integer) objInvokeMethod).intValue());
            }
            Object objInvokeMethod2 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f347q, new Object[0]);
            if (objInvokeMethod2 instanceof String) {
                extras.putString(MyLocationStyle.ERROR_INFO, (String) objInvokeMethod2);
            }
            Object objInvokeMethod3 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f348r, new Object[0]);
            if (objInvokeMethod3 instanceof Integer) {
                extras.putInt(MyLocationStyle.LOCATION_TYPE, ((Integer) objInvokeMethod3).intValue());
            }
            Object objInvokeMethod4 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f349s, new Object[0]);
            if (objInvokeMethod4 instanceof Float) {
                extras.putFloat("Accuracy", ((Float) objInvokeMethod4).floatValue());
            }
            Object objInvokeMethod5 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f350t, new Object[0]);
            if (objInvokeMethod5 instanceof String) {
                extras.putString("AdCode", (String) objInvokeMethod5);
            }
            Object objInvokeMethod6 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f351u, new Object[0]);
            if (objInvokeMethod6 instanceof String) {
                extras.putString("Address", (String) objInvokeMethod6);
            }
            Object objInvokeMethod7 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f352v, new Object[0]);
            if (objInvokeMethod7 instanceof String) {
                extras.putString("AoiName", (String) objInvokeMethod7);
            }
            Object objInvokeMethod8 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f353w, new Object[0]);
            if (objInvokeMethod8 instanceof String) {
                extras.putString("City", (String) objInvokeMethod8);
            }
            Object objInvokeMethod9 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f354x, new Object[0]);
            if (objInvokeMethod9 instanceof String) {
                extras.putString("CityCode", (String) objInvokeMethod9);
            }
            Object objInvokeMethod10 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f355y, new Object[0]);
            if (objInvokeMethod10 instanceof String) {
                extras.putString("Country", (String) objInvokeMethod10);
            }
            Object objInvokeMethod11 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f356z, new Object[0]);
            if (objInvokeMethod11 instanceof String) {
                extras.putString("District", (String) objInvokeMethod11);
            }
            Object objInvokeMethod12 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f319A, new Object[0]);
            if (objInvokeMethod12 instanceof String) {
                extras.putString("Street", (String) objInvokeMethod12);
            }
            Object objInvokeMethod13 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f320B, new Object[0]);
            if (objInvokeMethod13 instanceof String) {
                extras.putString("StreetNum", (String) objInvokeMethod13);
            }
            Object objInvokeMethod14 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f321C, new Object[0]);
            if (objInvokeMethod14 instanceof String) {
                extras.putString("PoiName", (String) objInvokeMethod14);
            }
            Object objInvokeMethod15 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f322D, new Object[0]);
            if (objInvokeMethod15 instanceof String) {
                extras.putString("Province", (String) objInvokeMethod15);
            }
            Object objInvokeMethod16 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f323E, new Object[0]);
            if (objInvokeMethod16 instanceof Float) {
                extras.putFloat("Speed", ((Float) objInvokeMethod16).floatValue());
            }
            Object objInvokeMethod17 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f324F, new Object[0]);
            if (objInvokeMethod17 instanceof String) {
                extras.putString("Floor", (String) objInvokeMethod17);
            }
            Object objInvokeMethod18 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f325G, new Object[0]);
            if (objInvokeMethod18 instanceof Float) {
                extras.putFloat("Bearing", ((Float) objInvokeMethod18).floatValue());
            }
            Object objInvokeMethod19 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f326H, new Object[0]);
            if (objInvokeMethod19 instanceof String) {
                extras.putString("BuildingId", (String) objInvokeMethod19);
            }
            Object objInvokeMethod20 = ReflectUtil.invokeMethod(obj2, C0516ax.this.f327I, new Object[0]);
            if (objInvokeMethod20 instanceof Double) {
                extras.putDouble("Altitude", ((Double) objInvokeMethod20).doubleValue());
            }
            location.setExtras(extras);
            C0516ax.this.f332b.onLocationChanged(location);
            return null;
        }
    };

    /* JADX INFO: renamed from: a */
    private Context f331a;

    /* JADX INFO: renamed from: b */
    private LocationSource.OnLocationChangedListener f332b;

    /* JADX INFO: renamed from: c */
    private Object f333c;

    /* JADX INFO: renamed from: d */
    private Object f334d;

    /* JADX INFO: renamed from: e */
    private Object f335e;

    /* JADX INFO: renamed from: f */
    private Method f336f;

    /* JADX INFO: renamed from: g */
    private Method f337g;

    /* JADX INFO: renamed from: h */
    private Method f338h;

    /* JADX INFO: renamed from: i */
    private Method f339i;

    /* JADX INFO: renamed from: j */
    private Method f340j;

    /* JADX INFO: renamed from: k */
    private Method f341k;

    /* JADX INFO: renamed from: l */
    private Method f342l;

    /* JADX INFO: renamed from: m */
    private Method f343m;

    /* JADX INFO: renamed from: n */
    private Method f344n;

    /* JADX INFO: renamed from: o */
    private Method f345o;

    /* JADX INFO: renamed from: p */
    private Method f346p;

    /* JADX INFO: renamed from: q */
    private Method f347q;

    /* JADX INFO: renamed from: r */
    private Method f348r;

    /* JADX INFO: renamed from: s */
    private Method f349s;

    /* JADX INFO: renamed from: t */
    private Method f350t;

    /* JADX INFO: renamed from: u */
    private Method f351u;

    /* JADX INFO: renamed from: v */
    private Method f352v;

    /* JADX INFO: renamed from: w */
    private Method f353w;

    /* JADX INFO: renamed from: x */
    private Method f354x;

    /* JADX INFO: renamed from: y */
    private Method f355y;

    /* JADX INFO: renamed from: z */
    private Method f356z;

    public C0516ax(Context context) {
        this.f331a = context;
        m940a();
        m943b();
        m945c();
    }

    @Override // com.amap.api.maps.LocationSource
    public final void activate(LocationSource.OnLocationChangedListener onLocationChangedListener) {
        this.f332b = onLocationChangedListener;
        if (C0725iq.m2596a(this.f331a, C0598dy.m1529a()).f1681a == C0725iq.c.SuccessCode && this.f333c == null) {
            try {
                Object objNewInstance = ReflectUtil.newInstance("com.amap.api.location.AMapLocationClient", new Class[]{Context.class}, new Object[]{this.f331a});
                this.f333c = objNewInstance;
                if (objNewInstance == null) {
                    return;
                }
                this.f334d = ReflectUtil.newInstance("com.amap.api.location.AMapLocationClientOption", null, null);
                Object objNewProxyInstance = Proxy.newProxyInstance(getClass().getClassLoader(), new Class[]{Class.forName("com.amap.api.location.AMapLocationListener")}, this.f330L);
                this.f335e = objNewProxyInstance;
                ReflectUtil.invokeMethod(this.f333c, this.f336f, objNewProxyInstance);
                ReflectUtil.invokeMethod(this.f334d, this.f341k, Long.valueOf(this.f329K));
                ReflectUtil.invokeMethod(this.f334d, this.f342l, Boolean.valueOf(this.f328J));
                ReflectUtil.invokeMethod(this.f334d, this.f343m, ReflectUtil.getField("com.amap.api.location.AMapLocationClientOption$AMapLocationMode", null, "Hight_Accuracy"));
                ReflectUtil.invokeMethod(this.f334d, this.f344n, Boolean.FALSE);
                ReflectUtil.invokeMethod(this.f333c, this.f337g, this.f334d);
                ReflectUtil.invokeMethod(this.f333c, this.f338h, new Object[0]);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @Override // com.amap.api.maps.LocationSource
    public final void deactivate() {
        this.f332b = null;
        Object obj = this.f333c;
        if (obj != null) {
            ReflectUtil.invokeMethod(obj, this.f339i, new Object[0]);
            ReflectUtil.invokeMethod(this.f333c, this.f340j, new Object[0]);
        }
        this.f333c = null;
    }

    /* JADX INFO: renamed from: a */
    public final void m965a(long j) {
        Object obj = this.f334d;
        if (obj != null && this.f333c != null) {
            Object objInvokeMethod = ReflectUtil.invokeMethod(obj, this.f345o, new Object[0]);
            if ((objInvokeMethod instanceof Long) && ((Long) objInvokeMethod).longValue() != j) {
                ReflectUtil.invokeMethod(this.f334d, this.f341k, Long.valueOf(j));
                ReflectUtil.invokeMethod(this.f333c, this.f337g, this.f334d);
            }
        }
        this.f329K = j;
    }

    /* JADX INFO: renamed from: a */
    public final void m964a(int i) {
        if (i == 1 || i == 0) {
            m941a(true);
        } else {
            m941a(false);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m941a(boolean z) {
        Object obj;
        if (this.f334d != null && (obj = this.f333c) != null) {
            try {
                ReflectUtil.invokeMethod(obj, this.f340j, new Object[0]);
                this.f333c = ReflectUtil.newInstance("com.amap.api.location.AMapLocationClient", new Class[]{Context.class}, new Object[]{this.f331a});
                Object objNewProxyInstance = Proxy.newProxyInstance(getClass().getClassLoader(), new Class[]{Class.forName("com.amap.api.location.AMapLocationListener")}, this.f330L);
                this.f335e = objNewProxyInstance;
                ReflectUtil.invokeMethod(this.f333c, this.f336f, objNewProxyInstance);
                ReflectUtil.invokeMethod(this.f334d, this.f342l, Boolean.valueOf(z));
                ReflectUtil.invokeMethod(this.f334d, this.f344n, Boolean.FALSE);
                if (!z) {
                    ReflectUtil.invokeMethod(this.f334d, this.f341k, Long.valueOf(this.f329K));
                }
                ReflectUtil.invokeMethod(this.f333c, this.f337g, this.f334d);
                ReflectUtil.invokeMethod(this.f333c, this.f338h, new Object[0]);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        this.f328J = z;
    }

    /* JADX INFO: renamed from: a */
    private void m940a() {
        try {
            this.f336f = ReflectUtil.getMethod("com.amap.api.location.AMapLocationClient", "setLocationListener", Class.forName("com.amap.api.location.AMapLocationListener"));
            this.f337g = ReflectUtil.getMethod("com.amap.api.location.AMapLocationClient", "setLocationOption", Class.forName("com.amap.api.location.AMapLocationClientOption"));
            this.f338h = ReflectUtil.getMethod("com.amap.api.location.AMapLocationClient", "startLocation", new Class[0]);
            this.f339i = ReflectUtil.getMethod("com.amap.api.location.AMapLocationClient", "stopLocation", new Class[0]);
            this.f340j = ReflectUtil.getMethod("com.amap.api.location.AMapLocationClient", "onDestroy", new Class[0]);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    private void m943b() {
        try {
            this.f341k = ReflectUtil.getMethod("com.amap.api.location.AMapLocationClientOption", "setInterval", Long.TYPE);
            this.f342l = ReflectUtil.getMethod("com.amap.api.location.AMapLocationClientOption", "setOnceLocation", Boolean.TYPE);
            this.f343m = ReflectUtil.getMethod("com.amap.api.location.AMapLocationClientOption", "setLocationMode", Class.forName("com.amap.api.location.AMapLocationClientOption$AMapLocationMode"));
            this.f344n = ReflectUtil.getMethod("com.amap.api.location.AMapLocationClientOption", "setNeedAddress", Boolean.TYPE);
            this.f345o = ReflectUtil.getMethod("com.amap.api.location.AMapLocationClientOption", "getInterval", new Class[0]);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: c */
    private void m945c() {
        try {
            this.f346p = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getErrorCode", new Class[0]);
            this.f347q = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getErrorInfo", new Class[0]);
            this.f348r = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getLocationType", new Class[0]);
            this.f349s = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getAccuracy", new Class[0]);
            this.f350t = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getAdCode", new Class[0]);
            this.f351u = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getAddress", new Class[0]);
            this.f352v = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getAoiName", new Class[0]);
            this.f353w = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getCity", new Class[0]);
            this.f354x = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getCityCode", new Class[0]);
            this.f355y = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getCountry", new Class[0]);
            this.f356z = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getDistrict", new Class[0]);
            this.f319A = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getStreet", new Class[0]);
            this.f320B = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getStreetNum", new Class[0]);
            this.f321C = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getPoiName", new Class[0]);
            this.f322D = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getProvince", new Class[0]);
            this.f323E = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getSpeed", new Class[0]);
            this.f324F = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getFloor", new Class[0]);
            this.f325G = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getBearing", new Class[0]);
            this.f326H = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getBuildingId", new Class[0]);
            this.f327I = ReflectUtil.getMethod("com.amap.api.location.AMapLocation", "getAltitude", new Class[0]);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
